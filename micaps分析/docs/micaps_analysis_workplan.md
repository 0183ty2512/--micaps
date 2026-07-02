# 2026年6月上旬东北冷涡南下过程 — MICAPS分析工作流程与数据清单

> **研究编号**：第25号东北冷涡  
> **研究时段**：2026-06-02 00:00 BJT 至 2026-06-08 23:59 BJT  
> **背景时段**：2026年4月-5月（环流背景）+ 6月中下旬（过程结束确认）  
> **研究范围**：内蒙古东部、东北三省、华北北部、京津冀地区  
> **数据来源**：中央气象台(NMC)、ERA5、怀俄明探空、OUC GTS免费镜像  
> **创建日期**：2026-07-01  

---

## 目录结构

```
D:\Obsidian Vault\草稿\micaps分析\
├── micaps_analysis_workplan.md    ← 本文件
├── deep-research-report.md        ← 深度研究报告
├── 存放.md                         ← OUC GTS网站结构分析
├── download_log.md                ← 下载日志
├── todo_checklist.md              ← 任务清单
├── raw_data\                      ← 原始数据
│   ├── by_source\                 ← 按数据来源组织
│   │   ├── nmc\                   ← 中央气象台
│   │   ├── cds_era5\              ← ERA5再分析
│   │   ├── nomads_gfs\            ← GFS模式数据
│   │   ├── uwyo_soundings\        ← 怀俄明探空
│   │   ├── cma_data\              ← 中国气象数据网
│   │   └── ouc_gts_backup\        ← OUC GTS免费备份
│   │       ├── cma_obs\2026\      ← CMA观测JPG图片
│   │       ├── wyoming_soundings\2026\ ← 探空数据
│   │       └── wyoming_surface\2026\   ← 地面METAR
│   └── by_case\                   ← 按个例组织
├── processed_data\                ← 处理后的数据
├── figures\                       ← 输出图片
│   ├── micaps_surface\            ← 地面天气图
│   ├── micaps_500hpa\             ← 500hPa分析图
│   ├── micaps_700hpa\             ← 700hPa分析图
│   ├── micaps_850hpa\             ← 850hPa分析图
│   ├── satellite\                 ← 卫星云图
│   ├── radar\                     ← 雷达拼图
│   ├── sounding\                  ← 探空图
│   ├── station_timeseries\        ← 站点时间序列
│   └── composite_panels\          ← 综合图板
└── notes\                         ← 分析笔记
```

---

## 一、数据需求清单

### 1.1 已下载数据 ✅

#### OUC GTS 免费镜像 — CMA_OBS（逐时JPG图片）

| 数据类型 | 文件格式 | 时间分辨率 | 时段 | 状态 |
|----------|----------|------------|------|------|
| 雷达拼图 | `sfc_YYYYMMDDHH_radar.jpg` | 1小时 | 2026-06-01 ~ 06-09 | ✅ 已下载 |
| 降水量 | `sfc_YYYYMMDDHH_rain.jpg` | 1小时 | 2026-06-01 ~ 06-09 | ✅ 已下载 |
| 温度 | `sfc_YYYYMMDDHH_temp.jpg` | 1小时 | 2026-06-01 ~ 06-09 | ✅ 已下载 |
| 能见度 | `sfc_YYYYMMDDHH_visi.jpg` | 1小时 | 2026-06-01 ~ 06-09 | ✅ 已下载 |
| 风场 | `sfc_YYYYMMDDHH_wind.jpg` | 1小时 | 2026-06-01 ~ 06-09 | ✅ 已下载 |

#### OUC GTS 免费镜像 — CMA_OBS 背景月

| 月份 | 内容 | 状态 |
|------|------|------|
| 2026年4月 | 202604_OBS/ | 🔄 下载中 |
| 2026年5月 | 202605_OBS/ | 🔄 下载中 |

#### OUC GTS 免费镜像 — Wyoming-Ogimet 探空

| 月份 | 目录 | 时次 | 状态 |
|------|------|------|------|
| 2026年4月 | Wyo_202604/ | 00Z, 12Z | 🔄 下载中 |
| 2026年5月 | Wyo_202605/ | 00Z, 12Z | 🔄 下载中 |
| 2026年6月 | Wyo_202606/ | 00Z, 12Z | 🔄 下载中 |

#### OUC GTS 免费镜像 — Wyoming-Ogimet 地面METAR

| 月份 | 目录 | 时次 | 状态 |
|------|------|------|------|
| 2026年4月 | 202604/ | 3小时(02,05,08,11,14,17,20,23 BJT) | 🔄 下载中 |
| 2026年5月 | 202605/ | 3小时 | 🔄 下载中 |
| 2026年6月 | 202606/ | 3小时 | 🔄 下载中 |

### 1.2 待获取数据 📋

#### 中央气象台(NMC) — 业务天气图（人工截图）

用于直接在MICAPS中分析标注：

| 层次 | 网址 | 用途 | 时次建议 |
|------|------|------|----------|
| 地面 | https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm | 判地面高低压、锋线 | 6.2-6.8 每3小时 |
| 500 hPa | 同上，切换层次 | 槽线、冷涡中心、脊区 | 主抓08/20时 |
| 700 hPa | 同上，切换层次 | 槽线、冷暖平流、湿区 | 主抓08/20时 |
| 850 hPa | 同上，切换层次 | 槽线、低空急流、切变 | 主抓08/20时 |

#### 中央气象台 — 卫星云图

| 产品 | 网址 | 用途 |
|------|------|------|
| FY4B可见光 | https://www.nmc.cn/publish/satellite/fy4b-visible.htm | 冷涡云系、对流云团、干侵入 |

#### 中央气象台 — 雷达拼图

| 区域 | 网址 | 用途 |
|------|------|------|
| 全国 | https://www.nmc.cn/publish/radar/chinaall.html | 飑线、回波组织 |
| 华北 | 同上页切换 | 京津冀强对流 |
| 东北 | 同上页切换 | 东北地区对流 |

#### 中央气象台 — 逐时要素

| 产品 | 网址 | 用途 |
|------|------|------|
| 逐时气温 | https://www.nmc.cn/publish/observations/hourly-temperature.html | 站点温度变化 |
| 逐时风 | https://www.nmc.cn/publish/observations/hourly-winds.html | 站点风向风速 |
| 逐时降水 | https://www.nmc.cn/publish/observations/hourly-precipitation.html | 降水时段 |
| 强对流 | https://www.nmc.cn/publish/observations/lighting.html | 雷电/冰雹/大风 |

#### ERA5 再分析数据

| 类型 | 数据集 | 变量 | 格式 | 网址 |
|------|--------|------|------|------|
| 压层 | ERA5 pressure levels | 500/700/850 hPa 位势高度、温度、u/v风、相对湿度 | GRIB | https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels |
| 单层 | ERA5 single levels | 海平面气压、2m温度、10m风、总降水 | GRIB | https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels |

> ERA5数据需通过CDS API下载。截至2026-07-01，6月上旬ERA5T可获取，但为早期版本，2-3个月后可能更新。

#### 怀俄明探空（补充）

| 站点 | WMO ID | 选择理由 | 网址 |
|------|--------|----------|------|
| 北京 | 54511 | 京津冀代表站 | https://weather.uwyo.edu/upperair/sounding.shtml |
| 哈尔滨 | 50953 | 东北北部代表站 | 同上 |
| 邢台/石家庄 | 53798 | 华北南部代表站 | 同上 |

---

## 二、数据下载来源汇总

| 优先级 | 数据源 | 适合内容 | URL |
|--------|--------|----------|-----|
| 🔴 高 | NMC天气图 | 地面/高空基本分析 | https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm |
| 🔴 高 | ERA5 CDS | 位势高度/温度/风/涡度格点 | https://cds.climate.copernicus.eu/ |
| 🔴 高 | NMC FY4B | 卫星云图 | https://www.nmc.cn/publish/satellite/fy4b-visible.htm |
| 🔴 高 | NMC雷达 | 全国/华北/东北雷达 | https://www.nmc.cn/publish/radar/chinaall.html |
| 🟡 中 | NMC逐时要素 | 气温/风/降水/强对流 | https://www.nmc.cn/publish/observations/ |
| 🟡 中 | 怀俄明探空 | 探空文本/CSV/Skew-T | https://weather.uwyo.edu/upperair/sounding.shtml |
| 🟡 中 | NOMADS GFS | GFS 0.25°格点 | https://nomads.ncep.noaa.gov/ |
| 🟢 备 | OUC GTS | .sfc/.upr/JPG/探空备份 | http://222.195.136.24/gts_obs/gts_data/ ← 已下载 |
| 🟢 备 | CMA数据网 | 官方站点数据 | https://data.cma.cn/ |
| 🟢 备 | 卫星中心 | FY原始数据门户 | https://satellite.nsmc.org.cn/portalsite/default.aspx |

---

## 三、工作流程

### 阶段一：数据收集（当前阶段）
1. ✅ 创建目录结构
2. 🔄 下载OUC GTS CMA_OBS数据（4-6月）
3. 🔄 下载Wyoming-Ogimet探空和地面数据（4-6月）
4. 📋 从NMC人工截图天气图（6.2-6.8）
5. 📋 从NMC人工截图卫星云图和雷达拼图
6. 📋 下载ERA5压层和单层数据
7. 📋 获取北京/哈尔滨/石家庄探空数据

### 阶段二：关键时次筛选
1. 通扫6.2-6.8所有时次天气图
2. 筛选5个代表时次：建立 → 加强 → 南压 → 最强 → 减弱/移出
3. 地面图按3小时抽样，高空图按12小时抽样
4. 强对流爆发时段用15分钟卫星和6分钟雷达加密

### 阶段三：MICAPS分析与制图
**操作顺序**（固定）：
1. 地面图 → 完成高低压中心和锋线
2. 500 hPa → 完成槽线、高低压中心、脊区识别（不画脊线）
3. 700 hPa → 完成槽线、高低压中心
4. 850 hPa → 完成槽线、低空急流
5. 卫星/雷达/探空补充

**MICAPS必做要素**：

| 层次 | 必做要素 | 是否成线 | 标注建议 |
|------|----------|----------|----------|
| 500 hPa | 槽线、高压中心、低压中心、闭合冷涡、脊区 | 槽线画，脊线不画 | 标注槽线经纬和冷涡中心 |
| 700 hPa | 槽线、高低压中心 | 槽线画，脊线不画 | 关注中层冷空气南压与湿区叠置 |
| 850 hPa | 槽线、高低压中心、低空急流、切变 | 槽线画，脊线不画 | 标低层切变和冷暖平流交汇区 |
| 地面 | 高压中心、低压中心、冷锋/暖锋/锢囚锋/静止锋 | 锋线要画 | 锋型须与天气现象一致 |

> **注意**：500/700/850 hPa 不画脊线，但在文字说明中指出脊区位置

### 阶段四：多证据综合
1. **卫星** → 云系组织和尺度
2. **雷达** → 对流触发和回波演变
3. **探空** → 热力/动力垂直结构
4. **站点逐时表** → 地面响应定量化

### 阶段五：天气分析报告撰写

---

## 四、站点36小时分析模板

### 选定站点
| 站点 | WMO ID | 代表区域 |
|------|--------|----------|
| 北京 | 54511 | 京津冀 |
| 哈尔滨 | 50953 | 东北北部 |
| 石家庄 | 53698 | 华北南部 |

### 分析窗口
每站取"当地天气突变前12小时至突变后24小时"的36小时窗口。示例：2026-06-04 08:00 至 2026-06-05 19:00 BJT

### 记录要素
- **气温**（℃）
- **海平面气压**（hPa）
- **风向风速/风级**（如 NW 8 m/s 5级）
- **云量**（0-10成，全文统一）
- **天气现象**（雷阵雨、冰雹、沙尘、大风、阴、晴等）
- **缺测统一写 NA**

### 可视化建议
- 气温—气压—风速三条曲线同步排列
- 天气现象做带状标记或事件注释

---

## 五、文件命名规范

### 截图命名格式
```
YYYYMMDD_HH_BJT_层次_类型.png
```

### 示例
```
20260603_08_BJT_surface_basic_analysis.png
20260604_08_BJT_500hPa_basic_analysis.png
20260604_20_BJT_700hPa_basic_analysis.png
20260604_20_BJT_850hPa_basic_analysis.png
20260604_1215_BJT_FY4B_satellite.png
20260604_1248_BJT_radar_northeast.png
20260604_20_BJT_Beijing_soundingskewt.png
20260604_08_to_20260605_19_BJT_station_hourly_Beijing.csv
```

### 标注规范
| 项目 | 规范 |
|------|------|
| 时间标注 | 一律写全：YYYY-MM-DD HH:00 BJT |
| 图名格式 | "层次 + 类型 + 时次 + 研究区" |
| 分辨率 | 推荐 2560×1440；最低 1920×1080 |
| 文件格式 | 等值线图用PNG，照片类可用JPG |
| 图注 | 写清"资料源、时次、层次、研究区、图面含义" |
| 图面角标 | 左上放时次，右下放"资料源 + 制图者" |

---

## 六、报告推荐结构

```
1. 执行摘要（100-200字）
2. 资料与方法
3. 环流背景（4-5月背景 + 6月上旬前期形势）
4. 高空形势分析（500/700/850 hPa逐层）
5. 地面形势分析（高低压中心、锋线、冷高压、天气区）
6. 中尺度与灾害天气分析（卫星、雷达、探空、地闪）
7. 典型站点演变（北京、哈尔滨、石家庄36小时）
8. 成因归纳（冷涡、短波、切变、不稳定、锋生、地形）
9. 结论（3-5条）
10. 参考文献
```

---

## 七、关键网址速查

| 用途 | URL |
|------|-----|
| NMC天气图 | https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm |
| NMC FY4B卫星 | https://www.nmc.cn/publish/satellite/fy4b-visible.htm |
| NMC雷达拼图 | https://www.nmc.cn/publish/radar/chinaall.html |
| NMC逐时气温 | https://www.nmc.cn/publish/observations/hourly-temperature.html |
| NMC逐时风 | https://www.nmc.cn/publish/observations/hourly-winds.html |
| NMC逐时降水 | https://www.nmc.cn/publish/observations/hourly-precipitation.html |
| NMC强对流 | https://www.nmc.cn/publish/observations/lighting.html |
| CMA全球模式 | https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm |
| ERA5压层 | https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels |
| ERA5单层 | https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels |
| NOMADS GFS | https://nomads.ncep.noaa.gov/ |
| 怀俄明探空 | https://weather.uwyo.edu/upperair/sounding.shtml |
| 中国气象数据网 | https://data.cma.cn/ |
| 国家卫星气象中心 | https://satellite.nsmc.org.cn/portalsite/default.aspx |
| **OUC GTS镜像** | **http://222.195.136.24/gts_obs/gts_data/** |

---

## 八、下载日志

| 时间 | 数据 | 内容 | 文件数 | 状态 |
|------|------|------|--------|------|
| 2026-07-01 | CMA_OBS 20260601-0609 | 雷达/降水/温度/能见度/风 | ~1,118 | ✅ |
| 2026-07-01 | CMA_OBS 202604 | 4月背景 | 下载中 | 🔄 |
| 2026-07-01 | CMA_OBS 202605 | 5月背景 | 下载中 | 🔄 |
| 2026-07-01 | Wyoming Soundings 4-6月 | 探空文本+SkewT图 | 下载中 | 🔄 |
| 2026-07-01 | Wyoming Surface 4-6月 | METAR地面报 | 下载中 | 🔄 |
