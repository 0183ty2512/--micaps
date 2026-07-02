"""Convert the case-study ERA5 GRIB files to MICAPS Diamond 4/11 grids.

Default output times are 00/12 UTC, corresponding to 08/20 Beijing time.
Scalar grids use MICAPS Diamond 4 and vector winds use Diamond 11.
"""

from __future__ import annotations

import argparse
import json
from datetime import datetime, timedelta
from pathlib import Path
from typing import Iterable

import cfgrib
import numpy as np


G0 = 9.80665
EARTH_RADIUS_M = 6_371_000.0

SCALAR_STYLES = {
    "height_500": (40, 4800, 6200, 5600),
    "height_700": (30, 2400, 3600, 3000),
    "height_850": (20, 1000, 2000, 1500),
    "temperature": (4, -60, 40, 0),
    "relative_humidity": (10, 0, 100, 50),
    "vorticity": (2, -30, 30, 0),
    "mslp": (4, 960, 1040, 1000),
    "t2m": (2, -30, 45, 0),
    "tp_1h": (2, 0, 100, 20),
    "tcwv": (5, 0, 80, 40),
}


def parse_args() -> argparse.Namespace:
    project_root = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project-root", type=Path, default=project_root)
    parser.add_argument("--hours", default="00,12", help="UTC hours; default: 00,12")
    parser.add_argument("--overwrite", action="store_true")
    return parser.parse_args()


def utc_datetime(value: np.datetime64) -> datetime:
    return datetime.fromisoformat(np.datetime_as_string(value, unit="s"))


def ascending_grid(values, latitudes, longitudes):
    data = np.asarray(values, dtype=np.float64)
    lats = np.asarray(latitudes, dtype=np.float64)
    lons = np.asarray(longitudes, dtype=np.float64)
    if lats[0] > lats[-1]:
        lats, data = lats[::-1], data[::-1, :]
    if lons[0] > lons[-1]:
        lons, data = lons[::-1], data[:, ::-1]
    if data.shape != (len(lats), len(lons)) or not np.isfinite(data).all():
        raise ValueError("Invalid or incomplete output grid")
    return data, lats, lons


def grid_metadata(lats, lons):
    dlat, dlon = float(np.mean(np.diff(lats))), float(np.mean(np.diff(lons)))
    if not np.allclose(np.diff(lats), dlat) or not np.allclose(np.diff(lons), dlon):
        raise ValueError("MICAPS export requires a regular grid")
    return dlon, dlat, float(lons[0]), float(lons[-1]), float(lats[0]), float(lats[-1])


def rows(values: np.ndarray, per_line: int = 10) -> Iterable[str]:
    flat = np.asarray(values).ravel(order="C")
    for start in range(0, len(flat), per_line):
        yield " ".join(f"{value:.3f}" for value in flat[start : start + per_line])


def micaps_name(description: str) -> str:
    """MICAPS 2016 expects exactly one whitespace-free name after `diamond N`."""
    return "_".join(description.split())


def write_diamond4(path, description, valid_bjt, level, values, lats, lons, style, overwrite):
    if path.exists() and not overwrite:
        return False
    data, lats, lons = ascending_grid(values, lats, lons)
    dlon, dlat, slon, elon, slat, elat = grid_metadata(lats, lons)
    interval, start, end, bold = style
    header = (
        f"{valid_bjt:%y %m %d %H} 0 {level} {dlon:g} {dlat:g} "
        f"{slon:g} {elon:g} {slat:g} {elat:g} {len(lons)} {len(lats)} "
        f"{interval:g} {start:g} {end:g} 1 {bold:g}"
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join([f"diamond 4 {micaps_name(description)}", header, *rows(data)]) + "\n", encoding="gbk")
    return True


def write_diamond11(path, description, valid_bjt, level, u_values, v_values, lats, lons, overwrite):
    if path.exists() and not overwrite:
        return False
    source_lats = np.asarray(lats)
    source_lons = np.asarray(lons)
    u, output_lats, output_lons = ascending_grid(u_values, source_lats, source_lons)
    v, v_lats, v_lons = ascending_grid(v_values, source_lats, source_lons)
    if not np.array_equal(output_lats, v_lats) or not np.array_equal(output_lons, v_lons):
        raise ValueError("U/V grids do not share coordinates")
    lats, lons = output_lats, output_lons
    dlon, dlat, slon, elon, slat, elat = grid_metadata(lats, lons)
    header = (
        f"{valid_bjt:%y %m %d %H} 0 {level} {dlon:g} {dlat:g} "
        f"{slon:g} {elon:g} {slat:g} {elat:g} {len(lons)} {len(lats)}"
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join([f"diamond 11 {micaps_name(description)}", header, *rows(u), *rows(v)]) + "\n", encoding="gbk")
    return True


def relative_vorticity(u, v, lats, lons):
    u, lats, lons = ascending_grid(u, lats, lons)
    v, _, _ = ascending_grid(v, lats, lons)
    lat_rad, lon_rad = np.deg2rad(lats), np.deg2rad(lons)
    cos_lat = np.cos(lat_rad)[:, None]
    dv_dlon = np.gradient(v, lon_rad, axis=1, edge_order=2)
    d_ucos_dlat = np.gradient(u * cos_lat, lat_rad, axis=0, edge_order=2)
    return (dv_dlon - d_ucos_dlat) / (EARTH_RADIUS_M * cos_lat)


def find_tp_at_valid_time(tp_dataset, target):
    for time_index, step_index in np.argwhere(tp_dataset.valid_time.values == target):
        values = tp_dataset.tp.isel(time=int(time_index), step=int(step_index)).values
        if np.isfinite(values).all():
            return values
    raise KeyError(f"No total-precipitation field for {target}")


def main() -> None:
    args = parse_args()
    hours = {int(part.strip()) for part in args.hours.split(",") if part.strip()}
    if not hours or any(hour < 0 or hour > 23 for hour in hours):
        raise ValueError(f"Invalid UTC hours: {sorted(hours)}")
    project_root = args.project_root.resolve()
    raw_root = project_root / "raw_data" / "by_source" / "cds_era5"
    output_root = project_root / "processed_data" / "micaps_era5"
    pressure_path = next((raw_root / "pressure_levels").glob("*.grib"))
    single_path = next((raw_root / "single_levels").glob("*.grib"))

    pressure = cfgrib.open_dataset(pressure_path, backend_kwargs={"indexpath": ""})
    single_datasets = cfgrib.open_datasets(single_path, backend_kwargs={"indexpath": ""})
    instant = next(ds for ds in single_datasets if "msl" in ds.data_vars)
    precipitation = next(ds for ds in single_datasets if "tp" in ds.data_vars)
    selected_times = [time for time in pressure.time.values if utc_datetime(time).hour in hours]
    if not selected_times:
        raise RuntimeError("No ERA5 times matched the requested UTC hours")

    lats, lons = pressure.latitude.values, pressure.longitude.values
    created, skipped = [], []

    def record(path, was_created):
        relative = str(path.relative_to(project_root)).replace("\\", "/")
        (created if was_created else skipped).append(relative)

    for time_value in selected_times:
        valid_bjt = utc_datetime(time_value) + timedelta(hours=8)
        stamp = f"{valid_bjt:%Y%m%d_%H}_BJT"
        for level in (500, 700, 850):
            fields = pressure.sel(time=time_value, isobaricInhPa=level)
            u, v = fields.u.values, fields.v.values
            scalars = {
                "height": (fields.z.values / G0, SCALAR_STYLES[f"height_{level}"], "height_m"),
                "temperature": (fields.t.values - 273.15, SCALAR_STYLES["temperature"], "temperature_degC"),
                "relative_humidity": (fields.r.values, SCALAR_STYLES["relative_humidity"], "RH_percent"),
                "vorticity": (relative_vorticity(u, v, lats, lons) * 1e5, SCALAR_STYLES["vorticity"], "vorticity_1e-5s-1"),
            }
            for name, (values, style, label) in scalars.items():
                path = output_root / "pressure" / name / str(level) / f"{stamp}.004"
                record(path, write_diamond4(path, f"ERA5 {stamp} {level}hPa {label}", valid_bjt, level, values, lats, lons, style, args.overwrite))
            path = output_root / "pressure" / "wind" / str(level) / f"{stamp}.011"
            record(path, write_diamond11(path, f"ERA5 {stamp} {level}hPa wind_ms-1", valid_bjt, level, u, v, lats, lons, args.overwrite))

        surface = instant.sel(time=time_value)
        surface_scalars = {
            "mslp": (surface.msl.values / 100, SCALAR_STYLES["mslp"], "MSLP_hPa"),
            "t2m": (surface.t2m.values - 273.15, SCALAR_STYLES["t2m"], "T2m_degC"),
            "tcwv": (surface.tcwv.values, SCALAR_STYLES["tcwv"], "TCWV_kgm-2"),
            "tp_1h": (find_tp_at_valid_time(precipitation, time_value) * 1000, SCALAR_STYLES["tp_1h"], "TP_1h_mm"),
        }
        for name, (values, style, label) in surface_scalars.items():
            path = output_root / "single" / name / f"{stamp}.004"
            record(path, write_diamond4(path, f"ERA5 {stamp} {label}", valid_bjt, 0, values, instant.latitude.values, instant.longitude.values, style, args.overwrite))
        path = output_root / "single" / "wind10m" / f"{stamp}.011"
        record(path, write_diamond11(path, f"ERA5 {stamp} wind10m_ms-1", valid_bjt, 0, surface.u10.values, surface.v10.values, instant.latitude.values, instant.longitude.values, args.overwrite))

    manifest = {
        "source_pressure": str(pressure_path), "source_single": str(single_path),
        "utc_hours": sorted(hours), "time_count": len(selected_times),
        "grid": {"west": 105, "east": 135, "south": 35, "north": 55, "resolution_deg": 0.25},
        "created_count": len(created), "skipped_count": len(skipped), "files": created + skipped,
    }
    output_root.mkdir(parents=True, exist_ok=True)
    (output_root / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Selected times: {len(selected_times)}")
    print(f"Created: {len(created)}; skipped existing: {len(skipped)}")
    print(f"Output: {output_root}")


if __name__ == "__main__":
    main()
