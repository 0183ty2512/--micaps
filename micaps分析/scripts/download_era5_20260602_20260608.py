"""Download the ERA5 fields required for the 2026-06-02--08 case study.

CDS time coordinates are UTC. The requested files contain every UTC hour on
2026-06-02 through 2026-06-08 over 105--135 E, 35--55 N.
"""

from pathlib import Path

import cdsapi


ROOT = Path(__file__).resolve().parents[1]
OUTPUT_ROOT = ROOT / "raw_data" / "by_source" / "cds_era5"
YEAR = "2026"
MONTH = "06"
DAYS = [f"{day:02d}" for day in range(2, 9)]
TIMES = [f"{hour:02d}:00" for hour in range(24)]
# CDS area order: north, west, south, east.
AREA = [55, 105, 35, 135]


REQUESTS = [
    (
        "reanalysis-era5-pressure-levels",
        {
            "product_type": ["reanalysis"],
            "variable": [
                "geopotential",
                "temperature",
                "u_component_of_wind",
                "v_component_of_wind",
                "relative_humidity",
            ],
            "pressure_level": ["500", "700", "850"],
            "year": [YEAR],
            "month": [MONTH],
            "day": DAYS,
            "time": TIMES,
            "data_format": "grib",
            "download_format": "unarchived",
            "area": AREA,
        },
        OUTPUT_ROOT
        / "pressure_levels"
        / "era5_pressure_500-700-850hPa_20260602-20260608_105-135E_35-55N.grib",
    ),
    (
        "reanalysis-era5-single-levels",
        {
            "product_type": ["reanalysis"],
            "variable": [
                "mean_sea_level_pressure",
                "2m_temperature",
                "10m_u_component_of_wind",
                "10m_v_component_of_wind",
                "total_precipitation",
                "total_column_water_vapour",
            ],
            "year": [YEAR],
            "month": [MONTH],
            "day": DAYS,
            "time": TIMES,
            "data_format": "grib",
            "download_format": "unarchived",
            "area": AREA,
        },
        OUTPUT_ROOT
        / "single_levels"
        / "era5_single_levels_20260602-20260608_105-135E_35-55N.grib",
    ),
]


def valid_existing_file(path: Path) -> bool:
    return path.is_file() and path.stat().st_size > 0


def main() -> None:
    client = cdsapi.Client()
    for dataset, request, target in REQUESTS:
        target.parent.mkdir(parents=True, exist_ok=True)
        if valid_existing_file(target):
            print(f"SKIP: {target} already exists ({target.stat().st_size} bytes)")
            continue
        partial = target.with_suffix(target.suffix + ".part")
        partial.unlink(missing_ok=True)
        print(f"DOWNLOAD: {dataset} -> {target}")
        try:
            client.retrieve(dataset, request, str(partial))
            if not valid_existing_file(partial):
                raise RuntimeError(f"CDS returned an empty file: {partial}")
            partial.replace(target)
        except Exception:
            partial.unlink(missing_ok=True)
            raise
        print(f"DONE: {target} ({target.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
