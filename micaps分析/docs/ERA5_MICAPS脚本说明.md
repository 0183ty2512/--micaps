# ERA5 → MICAPS 处理脚本

## 已生成内容

- 时段：2026-06-02 至 2026-06-08，每日 08/20 时（北京时间）
- 区域：105–135°E，35–55°N，0.25° 网格
- 高空：500/700/850 hPa 位势高度、温度、相对湿度、风场、相对涡度
- 地面：海平面气压、2 m 温度、10 m 风、1小时降水、整层水汽
- 格式：标量为 MICAPS 第4类（`.004`），风场为第11类（`.011`）

输出目录：`processed_data/micaps_era5/`

## 一键运行

在项目根目录执行：

```powershell
& "micaps分析/scripts/run_micaps_pipeline.ps1"
```

首次在新环境中运行：

```powershell
& "micaps分析/scripts/run_micaps_pipeline.ps1" -InstallDependencies
```

覆盖已有输出并启动 MICAPS：

```powershell
& "micaps分析/scripts/run_micaps_pipeline.ps1" -Overwrite -LaunchMicaps
```

脚本只修改当前进程的 `PATH`、`GDAL_DATA` 和 `PROJ_LIB`，不会永久修改系统环境变量。

## MICAPS 中打开

1. 使用 `MICAPS4.0/start_micaps_local.cmd` 启动。
2. 选择“文件 → 打开”。
3. 示例高度场：
   `micaps分析/processed_data/micaps_era5/pressure/height/500/20260604_08_BJT.004`
4. 示例风场：
   `micaps分析/processed_data/micaps_era5/pressure/wind/500/20260604_08_BJT.011`

旧版 MICAPS 的 `datasources.ini` 继续保留原始网络盘映射；本地资料通过“文件 → 打开”读取，避免旧 GISMap 模块把含中文的相对路径错误解析为 URI。
