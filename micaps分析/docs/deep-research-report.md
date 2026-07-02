2026年6月上旬东北冷涡南下过程MICAPS分析研究方案与报告草稿

建议直接将以下内容保存为  
D:\Obsidian Vault\草稿\micaps分析\micaps_analysis.md

执行摘要

本草稿面向你定义的“2026年6月上旬第25号东北冷涡南下过程”课程分析作业，研究时段按北京时间 2026-06-02 00:00 至 2026-06-08 23:59，重点范围为内蒙古东部、东北三省、华北北部与京津冀。完成该作业时，最稳妥的数据组织思路是：以中央气象台业务实况图完成地面与高空形势识别，以ERA5完成位势高度、温度、风场与涡度等格点诊断，以雷达拼图、FY4B卫星云图、探空资料、逐小时站点资料重建中尺度天气演变，再以GFS/CMA模式预报做预报检验与可预报性补充。中央气象台网页可稳定提供地面/925/850/700/500/200/100 hPa天气图，FY4B卫星业务图，华北/东北/全国雷达拼图，以及全国逐时气温、逐时风、1小时降水与强对流产品；ERA5则提供全球 0.25°、逐小时的压层与单层再分析资料；NOMADS 提供 GFS 0.25° 与相关 GRIB 产品；怀俄明探空站提供文本、CSV 与 Skew-T 图。[[1]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)

就当前时间点而言，ERA5 已日更、通常约有 5 天时滞，但官方也明确说明：这类近实时 ERA5T 早期版本在 2–3 个月后可能与最终版存在差异。因此，本次 6 月上旬过程在 2026-07-01 已可开展再分析诊断，但如果你后续需要做“最终版复核”或提交更严格的成图结果，建议在 2026 年 8–9 月再对关键结论复核一次。与此同时，中央气象台网页明确写有“未经授权禁止下载使用”，因此本作业更适合人工检索、人工截图、规范命名、有限量保存，不建议批量抓取。[[2]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)

如果官方逐小时站点数据获取受限，可以补充使用免费替代：你上传的《GTS观测数据网站结构分析》已经整理了一个很有用的免费资料入口结构，包含 CMA_OBS 的逐小时雷达/降水/气温/能见度/风 JPG、GTS_OBS 的 .sfc/.upr 文件、以及 Wyoming-Ogimet 的探空和地面资料目录命名规则，适合作为授权受限时的备份路径。fileciteturn0file0

研究范围与默认假设

本报告采用以下默认设定，并据此组织目录、文件名和工作流程：

研究范围：北京时间 2026-06-02 00:00 至 2026-06-08 23:59。

默认站点：北京、哈尔滨、石家庄。

作图区范围建议：主图建议裁剪到 105–135°E, 35–55°N；若需要展示冷涡母体与上游波列演变，可扩大到 90–150°E, 25–65°N。

时次组织原则：

高空形势主分析：以 08时/20时 为主，必要时插入 02/14 或 6小时 中间时次；

地面天气图：按中央气象台常见 3小时 节奏跟踪；

雷达与卫星：在强对流或锋面过境关键时段细化到 15分钟 或 6分钟；

站点表：每站单独围绕“锋前—过境—锋后”制作连续 36 小时序列。[[3]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)

如果你希望把 4–6 月资料都真正用起来，而不仅仅聚焦 6.2–6.8，那么建议把 4–5 月 作为背景场和前期环流准备期：用月平均和距平检查东北冷涡活跃背景、中高纬波列位置、华北—东北冷暖空气配置和低层热力条件；再把 6 月上旬 作为个例主诊断时段；最后在报告里用一个短小章节回看 6 月中下旬是否出现型式延续或明显结束信号。ERA5 的压层与单层逐小时数据都支持这样做。[[4]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)

|   |
|---|
|![](file:///C:\Users\25125\AppData\Local\Temp\ksohtml19448\wps1.jpg)|

数据清单与下载路径

业务观测与实况图清单

下表按照你的作业要求，把最需要的观测/分析产品按“能直接用于作业截图”与“需要后处理后再进 MICAPS”两类合并整理。凡是网页产品，建议优先用于人工判读与截图；凡是格点或原始观测文件，建议用于再制图、算涡度、做时间序列。

|   |   |   |   |   |   |   |
|---|---|---|---|---|---|---|
|数据类型|主要用途|时间分辨率|空间分辨率|常用格式|优先数据源|下载/检索路径|
|地面三线图 / 地面天气图|判地面高低压、锋线、冷锋推进、地面风场与天气区|约 3 小时一幅，页面可见 08/05/02/23… 节奏|站点分析图，无固定格点|网页图片|中央气象台天气图，支持中国/亚欧/北半球、地面至 100 hPa 多层次，并带“基本天气分析/叠加卫星云图”两类产品。[[5]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)|https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm|
|高空天气图 500/700/850 hPa|判槽线、脊区、高低压中心、冷涡闭合情况|与天气图同源，建议主抓 08/20 时；关键阶段可加密|站点分析图，无固定格点|网页图片|中央气象台天气图页面同上，可切换 850/700/500 hPa。[[5]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)|同上，在页面切换层次|
|500/700/850 hPa 位势高度、温度、风场|诊断冷涡深厚度、冷平流、急流配置与低层切变|ERA5 为逐小时；GFS 起报 6 小时一报，预报时效 3 小时步进至至少 48 小时|ERA5：0.25°；GFS：0.25°|GRIB / GRIB2；可转 NetCDF|ERA5 压层数据提供 1000–1 hPa 共 37 层、逐小时、GRIB；NOMADS 提供 GFS 0.25° 和 GFS 0.25° Hourly。[[6]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)|https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels；https://nomads.ncep.noaa.gov/|
|500/700/850 hPa 涡度|作业最关键的“冷涡强度/短波槽/切变线”客观量化|建议逐小时或 3 小时|继承 ERA5/GFS 网格|由 GRIB/NetCDF 计算得到|ERA5/GFS 原始格点 + 自行计算相对涡度；网页业务图通常不直接给教学可用的观测涡度场。[[6]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)|ERA5 / NOMADS 下载后在 MICAPS、GrADS、Python 中计算|
|地面逐时气温|制作站点 36 小时温度变化表；看锋前暖升、锋后骤降|逐小时|站点分布图|网页图片；授权数据时可用表格/文本|中央气象台“全国逐时气温”页面。[[7]](https://www.nmc.cn/publish/observations/hourly-temperature.html)|https://www.nmc.cn/publish/observations/hourly-temperature.html|
|地面逐时风|制作站点风向风速变化表；看锋前偏南风、过境偏北风和大风增强|逐小时|站点分布图|网页图片|中央气象台“全国逐时风”页面。[[8]](https://www.nmc.cn/publish/observations/hourly-winds.html)|https://www.nmc.cn/publish/observations/hourly-winds.html|
|地面逐时降水|判断冷涡下短波触发、锋面抬升及对流降水时段|1 小时、6 小时、24 小时|站点分布图|网页图片|中央气象台“1小时降水量/6小时降水量/24小时降水量”页面。[[9]](https://www.nmc.cn/publish/observations/hourly-precipitation.html)|https://www.nmc.cn/publish/observations/hourly-precipitation.html|
|地面气压 / 海平面气压|站点逐小时表、地面高低压中心、冷高压后部加强|逐小时或 3 小时|站点|原始站点表、GTS、METAR|优先中国气象数据网站点产品；免费替代可用 GTS/OGIMET/怀俄明镜像结构。你上传文件整理了 .sfc/.000 等命名规则。fileciteturn0file0|官方入口建议：https://data.cma.cn/；免费替代参考下文|
|卫星云图|看云系组织、冷涡云盾、干侵入、槽前对流云团与涡旋云系|FY4B 页面显示约 15 分钟一幅|业务网页图像，原始分辨率依通道而异|网页图片|中央气象台 FY4B 卫星云图页面。[[10]](https://www.nmc.cn/publish/satellite/fy4b-visible.htm)|https://www.nmc.cn/publish/satellite/fy4b-visible.htm|
|雷达拼图|看华北、东北、京津冀强对流回波组织、飑线、训练回波、后侧下击暴流信号|约 6 分钟一幅|业务网页图像|网页图片|中央气象台雷达拼图提供全国、华北、东北等区域。[[11]](https://www.nmc.cn/publish/radar/chinaall.html)|https://www.nmc.cn/publish/radar/chinaall.html|
|强对流观测|查雷电、短时强降水、雷暴大风、冰雹发生区|逐小时页面更新|站点/落区图|网页图片|中央气象台强对流页面有雷电（地闪）、短时强降水、雷暴大风、冰雹。[[12]](https://www.nmc.cn/publish/observations/lighting.html)|https://www.nmc.cn/publish/observations/lighting.html|
|探空资料|验证中层冷平流、低层切变、对流有效位能、风廓线、逆温和干湿层结构|UWyo 页面可选 00/03/06/09/12/15/18/21Z|站点|Text / CSV / PNG|怀俄明探空站支持文本、CSV、Skew-T / Stuve 图。[[13]](https://weather.uwyo.edu/upperair/sounding.shtml)|https://weather.uwyo.edu/upperair/sounding.shtml|
|再分析单层资料|地面气压、2 m 温度、10 m 风、总降水、水汽通量等|逐小时|0.25°|GRIB|ERA5 单层资料，逐小时、0.25°、GRIB。[[14]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels?tab=overview)|https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels|
|格点预报|做“预报 vs 观测”核对，评估冷涡南下的可预报性|CMA 全球模式：起报 00/06/12/18，北京时页面展示 000–048 等时效；GFS 6 小时起报|CMA 页面为业务图；GFS 0.25°|网页图片 / GRIB2|中央气象台 CMA 全球天气模式、CMA 区域模式；NOAA NOMADS GFS。[[15]](https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm)|https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm；https://www.nmc.cn/publish/area/china/hws.html；https://nomads.ncep.noaa.gov/|

官方入口与免费资料替代

如果你需要“原始站点数据、可导出表格、能用于后处理”的资料，建议采取下面这个优先顺序：

|   |   |   |   |
|---|---|---|---|
|优先级|数据源|适合内容|说明|
|高|https://data.cma.cn/|中国境内台站逐小时、逐日、高空观测、站点元数据|官方入口；若涉及权限、审批或费用，以站内说明为准|
|高|https://www.nmc.cn/|天气图、卫星、雷达、逐时要素、强对流、业务模式图|最适合作业截图与人工判读；网页注明未经授权禁止下载使用。[[16]](https://www.nmc.cn/publish/observations/hourly-winds.html)|
|高|https://cds.climate.copernicus.eu/|ERA5 压层/单层逐小时再分析|最适合计算涡度、做剖面和时序。[[4]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)|
|中|https://nomads.ncep.noaa.gov/|GFS/GDAS 等 GRIB 产品|做预报检验和模式对照。[[17]](https://nomads.ncep.noaa.gov/)|
|中|https://weather.uwyo.edu/upperair/sounding.shtml|探空文本、CSV、Skew-T|做稳定度和风廓线分析。[[13]](https://weather.uwyo.edu/upperair/sounding.shtml)|
|中|https://satellite.nsmc.org.cn/portalsite/default.aspx|卫星原始业务门户|作为卫星源站入口，可与 NMC FY4B 页面配合使用|
|备选|OUC GTS / Wyoming-Ogimet 免费镜像|.sfc/.upr、逐小时 JPG、探空目录式资料|适合作为免费备份；目录结构与命名规则见你上传文件。fileciteturn0file0|

工作流程与MICAPS操作规范

推荐工作流程

你这次作业最容易失分的地方，通常不是“缺资料”，而是“资料太多但没有固定流程”。建议严格按下面的生产线推进：

|   |
|---|
|![](file:///C:\Users\25125\AppData\Local\Temp\ksohtml19448\wps2.jpg)|

实际操作上，建议按下面的节奏执行：

先建立目录和日志文件。每下载一类资料，就在 download_log.md 里记录“来源—时段—是否完整—是否已截图—是否已转存”。这样到写报告时不会出现“图在，但不知道是哪一天哪一时次”的问题。

然后抓住关键时次而不是机械存全时段。对于 6.2–6.8 这个窗口，地面和高空形势建议先通扫一遍，再正式筛选 5 个“代表时次”：建立、加强、南压、最强、减弱/移出。地面图按 3 小时抽样，高空主图按 12 小时抽样；一旦发现强对流爆发时段，再用 15 分钟卫星和 6 分钟雷达加密。中央气象台页面显示：天气图有连续的 3 小时时次，FY4B 页面按 15 分钟更新，雷达拼图按 6 分钟更新，逐时气温/风/降水/雷电页面都是按 1 小时组织。[[3]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)

随后进入 ERA5 和 GFS 阶段。ERA5 压层和单层数据应分别下载：  
一类用于 500/700/850 hPa 的高度、温度、u/v 风、相对湿度、涡度或可计算涡度；  
一类用于海平面气压、2 m 温度、10 m 风、总降水和可降水量。  
ERA5 本身给的是 GRIB，可在 Python、MeteoInfo、GrADS 或 CDO 中转为 NetCDF；如果你希望尽量把制图留在 MICAPS 中，可以先在第三方工具中生成等值线或导出栅格，然后再进 MICAPS 做标注。[[4]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)

接着做 MICAPS 图面产出。顺序建议固定为：  
地面图 → 500 hPa → 700 hPa → 850 hPa → 卫星/雷达/探空补充图。  
地面图完成高低压中心和锋线；500/700/850 完成槽线、高低压中心与必要的等高线/等温线辅助判读。由于作业要求“不画脊线”，所以高空图要识别脊区，但不在图面上实际勾画脊线。脊的位置可以通过文字说明和图注指出，例如“槽后西北气流南压、脊区位于贝加尔湖—蒙古一线”。这能同时满足“分析脊”与“不画脊线”两个要求。

最后把三类中尺度证据穿起来：  
卫星负责说明“云系组织和尺度”；  
雷达负责说明“对流触发和回波演变”；  
探空负责说明“为什么会对流/为什么会大风/为什么会降温”；  
站点逐时表则把“天气过境在地面上究竟怎么体现”定量化。

在 MICAPS 中要完成的分析要素

这部分建议直接写进作业正文的方法章节，也能当你作图时的核对清单。

|   |   |   |   |
|---|---|---|---|
|层次|必做要素|是否成线|标注建议|
|500 hPa|槽线、高压中心、低压中心、闭合冷涡位置、脊区位置|槽线要画；脊线不画|标出槽线经过的大致经纬和冷涡中心；在说明文字里写脊区位置|
|700 hPa|槽线、高低压中心、温度平流、湿区、切变|槽线要画；脊线不画|重点看中层冷空气南压与湿区叠置|
|850 hPa|槽线、高低压中心、低空急流、风向切变、暖湿输送|槽线要画；脊线不画|重点标低层切变和冷暖平流交汇区|
|地面|地面高压中心、低压中心、冷锋/暖锋/锢囚锋/静止锋|锋线要画|锋型必须与天气现象、温压风突变一致，不能只按教材模板机械套画|

对这次作业来说，锋线优先只画在地面分析图上。如果老师没有额外要求，850 hPa 不建议另外人造一条“假锋线”，否则容易和低层切变或温度梯度带混淆。500/700/850 hPa 以槽线和中心位置为主，脊只作识别不成线表现。

标注规范与截图要求

建议统一采用下面这套规范。这样最后整篇报告观感会很整齐。

|   |   |
|---|---|
|项目|建议规范|
|时间标注|一律写全：YYYY-MM-DD HH:00 BJT，不要只写“08时”|
|图名格式|“层次 + 类型 + 时次 + 研究区”|
|文件名|20260604_08_BJT_500hPa_basic_analysis.png|
|分辨率|推荐 2560×1440；最低不低于 1920×1080；若用于打印，建议 300 dpi|
|文件格式|等值线图、标注图优先 PNG；照片类/网页原图备份可用 JPG|
|图注|写清“资料源、时次、层次、研究区、图面含义”|
|图面角标|左上可放时次；右下可放“资料源 + 制图者”|
|字体|全文统一中文字体；数值、单位、字高统一|
|颜色|采用 MICAPS 默认业务风格或任课老师要求色板；不要自定义过多颜色|
|截图范围|尽量覆盖内蒙古东部—东北—华北北部—京津冀，同时留出上游波列空间|

建议在报告中预留这些图位：

[图1占位] 2026-06-03 08:00 BJT 500 hPa 基本天气分析（槽线、高低压中心）

[图2占位] 2026-06-04 08:00 BJT 700 hPa 基本天气分析（槽线、高低压中心）

[图3占位] 2026-06-04 20:00 BJT 850 hPa 基本天气分析（槽线、高低压中心）

[图4占位] 2026-06-04 20:00 BJT 地面天气分析（高低压中心、锋线）

[图5占位] FY4B 卫星云图关键时次拼图

[图6占位] 华北/东北雷达拼图关键时次拼图

[图7占位] 北京、哈尔滨、石家庄探空曲线对比

[图8占位] 三站 36 小时时间序列图

卫星、雷达、探空的综合分析方法

这一部分建议写成“证据链”而不是“资料堆砌”。

第一步，先用 500/700/850 hPa 和地面图给出大尺度背景：冷涡位于哪里，槽轴如何摆动，低层有无暖湿输送，地面冷锋怎么南压。

第二步，用卫星图回答“云系在大尺度背景下如何组织”。FY4B 15 分钟图适合看：  
冷涡云盾是否闭合、槽前是否有逗点云、是否有干冷空气卷入、华北或东北是否出现条带状对流云团。中央气象台 FY4B 页面显示可连贯检索同一小时内多幅业务图。[[10]](https://www.nmc.cn/publish/satellite/fy4b-visible.htm)

第三步，用雷达回答“危险天气是怎样出现并移动的”。全国/华北/东北雷达拼图非常适合识别：  
线状对流、飑线前沿、回波合并、训练回波、后侧入流缺口、系统移速。中央气象台雷达拼图页同时给全国、华北、东北区域入口，并按约 6 分钟滚动更新。[[11]](https://www.nmc.cn/publish/radar/chinaall.html)

第四步，用探空回答“为什么会出现强对流、降温、大风或相态变化”。怀俄明探空可直接导出文本、CSV、Skew-T 和 Stuve 图。你在北京、哈尔滨、石家庄周边选相近探空站后，应重点查：  
低层逆温是否消失、850–700 hPa 是否有显著冷平流、中层是否存在干层、0–6 km 风切变是否明显、冻结层高度是否偏低。[[13]](https://weather.uwyo.edu/upperair/sounding.shtml)

第五步，用三站逐时表把综合诊断落到“地面响应”上。一个合格的结论应该能连成一句完整的话，例如：  
“500 hPa 冷涡东南侧短波下摆 → 700/850 hPa 冷暖空气交汇与低层切变增强 → FY4B 显示对流云团快速发展 → 雷达拼图显示飑线东移南压 → 北京/哈尔滨/石家庄站在锋过境前后表现出气温骤降、气压升高、风向突转和天气现象突变。”

天气分析报告的推荐结构

你的最终天气分析报告建议按这个框架写：

执行摘要：100–200 字，概括过程性质、影响区、主要天气与核心环流特征。

资料与方法：写清 data source、时段、站点、MICAPS 标注要素、ERA5/GFS 用途。

环流背景：用 4–5 月背景与 6 月上旬前期形势做铺垫。

高空形势分析：500/700/850 hPa 逐层写冷涡、槽、冷暖平流、急流和切变。

地面形势分析：高低压中心、锋线、冷高压扩展和天气区。

中尺度与灾害天气分析：卫星、雷达、探空、地闪、冰雹、雷暴大风。

典型站点演变：北京、哈尔滨、石家庄 36 小时逐时变化。

成因归纳：把冷涡、短波、低层切变、热力不稳定、锋生和地形作用串起来。

结论：3–5 条即可，要求简洁、可检验、与图表一一对应。

图件与表格模板

可视化建议

|   |   |   |   |   |
|---|---|---|---|---|
|图像类型|用途|推荐格式|推荐分辨率|说明|
|等值线天气图|500/700/850 hPa 槽线、中心与地面锋线判读|PNG|2560×1440|线条最清晰，适合论文式截图|
|风场箭头/风羽图|850 hPa 风向切变、低空急流、地面大风带|PNG|2400 px 宽以上|尽量避免缩得太小|
|探空廓线|稳定度、逆温、干湿层、风廓线|PNG|1800×2400|竖图更适合写报告|
|卫星/雷达拼图|对流云团、飑线、回波演变|PNG 或原始 JPG|1920×1080 以上|雷达适合多时次拼版|
|时间序列图|三站气温、气压、风速随时间变化|PNG / SVG|2200×1200|建议统一横轴|
|对比图板|“天气图 + 卫星 + 雷达 + 站点” 同时展示|PNG|300 dpi|适合最终结论页|

如果你最后还想让报告更“像专业作业”，建议增做两类图：

一类是时间序列图：北京、哈尔滨、石家庄的气温、气压、风速、天气现象同步排列，最能直观体现锋前锋后变化；  
另一类是ERA5 剖面或小区域 Hovmöller 图：例如沿 115–130°E 或沿京津冀—东北方向做温度和风的时间—高度图，用来说明冷空气南压的深厚度。ERA5 的逐小时压层资料足够支撑这类图。[[18]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)

三站 36 小时逐时要素表格样例

下面给出一个可直接复制使用的示例表。  
为保证三站对比方便，示例统一采用 2026-06-04 08:00 至 2026-06-05 19:00 的 36 小时窗口；正式作业时，建议把每站窗口调整为“当地天气突变前 12 小时至突变后 24 小时”。

|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
|时间(BJT)|北京 气温|北京 海平面气压|北京 风向风速/风级|北京 云量|北京 天气现象|哈尔滨 气温|哈尔滨 海平面气压|哈尔滨 风向风速/风级|哈尔滨 云量|哈尔滨 天气现象|石家庄 气温|石家庄 海平面气压|石家庄 风向风速/风级|石家庄 云量|石家庄 天气现象|
|2026-06-04 08:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 09:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 10:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 11:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 12:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 13:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 14:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 15:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 16:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 17:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 18:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 19:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 20:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 21:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 22:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-04 23:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 00:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 01:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 02:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 03:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 04:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 05:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 06:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 07:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 08:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 09:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 10:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 11:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 12:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 13:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 14:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 15:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 16:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 17:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 18:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|
|2026-06-05 19:00|—|—|—|—|—|—|—|—|—|—|—|—|—|—|—|

填写时建议统一采用下面的记法：

气温：℃

海平面气压：hPa

风向风速/风级：写成 NW 8 m/s 5级 或 ENE 12 m/s 6级

云量：可用 0–10成 或 okta，但全文必须统一

天气现象：写中文现象名即可，如 雷阵雨、冰雹、浮尘、沙尘、阵风、大风、阴、晴

缺测：统一写 NA，不要留空

如果后续你想把这张表变成图，最适合的三条曲线是：  
气温—气压—风速；天气现象可另做带状标记或事件注释。

目录结构与参考来源

可直接保存的目录结构与文件名建议

下面这个目录树兼顾了“原始数据、处理数据、图像、报告”四大类，也尽量贴近 Obsidian 的使用习惯。

D:\Obsidian Vault\草稿\micaps分析\  
├── micaps_analysis.md  
├── download_log.md  
├── todo_checklist.md  
├── raw_data\  
│   ├── official\  
│   │   ├── nmc_weatherchart\  
│   │   ├── nmc_satellite_fy4b\  
│   │   ├── nmc_radar\  
│   │   ├── nmc_hourly_temp\  
│   │   ├── nmc_hourly_wind\  
│   │   ├── nmc_hourly_precip\  
│   │   ├── nmc_strong_convection\  
│   │   ├── era5_pressure_levels\  
│   │   ├── era5_single_levels\  
│   │   ├── gfs_nomads\  
│   │   ├── uwyo_soundings\  
│   │   └── cma_station_data\  
│   └── free_alternative\  
│       ├── ouc_gts_obs\  
│       ├── wyoming_ogimet\  
│       └── backup_notes\  
├── processed_data\  
│   ├── era5_subset\  
│   ├── era5_vorticity\  
│   ├── station_hourly_tables\  
│   ├── sounding_exports\  
│   └── figure_ready_csv\  
├── figures\  
│   ├── micaps_surface\  
│   ├── micaps_500hpa\  
│   ├── micaps_700hpa\  
│   ├── micaps_850hpa\  
│   ├── satellite\  
│   ├── radar\  
│   ├── sounding\  
│   ├── station_timeseries\  
│   └── composite_panels\  
└── notes\  
    ├── event_timeline.md  
    ├── station_metadata.md  
    ├── synoptic_keypoints.md  
    └── references.md

建议文件命名统一成下面这套：

20260603_08_BJT_surface_basic_analysis.png  
20260604_08_BJT_500hPa_basic_analysis.png  
20260604_20_BJT_700hPa_basic_analysis.png  
20260604_20_BJT_850hPa_basic_analysis.png  
20260604_1215_BJT_FY4B_satellite.png  
20260604_1248_BJT_radar_northeast.png  
20260604_20_BJT_Beijing_soundingskewt.png  
20260604_08_to_20260605_19_BJT_station_hourly_Beijing.csv  
20260604_08_to_20260605_19_BJT_station_hourly_Harbin.csv  
20260604_08_to_20260605_19_BJT_station_hourly_Shijiazhuang.csv

数据下载网站的文件夹结构示例

如果你想把“网站来源”和“作业用途”同时保留下来，建议原始数据再加一层来源结构：

raw_data\  
├── by_source\  
│   ├── nmc\  
│   │   ├── observations\  
│   │   │   ├── weatherchart\  
│   │   │   ├── satellite\  
│   │   │   ├── radar\  
│   │   │   ├── hourly_temperature\  
│   │   │   ├── hourly_winds\  
│   │   │   ├── hourly_precipitation\  
│   │   │   └── strong_convection\  
│   │   └── forecast\  
│   │       ├── cma_global\  
│   │       └── cma_regional  
│   ├── cds_era5\  
│   │   ├── pressure_levels\  
│   │   └── single_levels\  
│   ├── nomads_gfs\  
│   ├── uwyo_soundings\  
│   ├── cma_data\  
│   └── ouc_gts_backup\  
└── by_case\  
    └── 20260602_20260608_NE_cold_vortex\

优先参考与引用来源

下面列的是最适合放进你报告“资料来源”或“参考网站”的条目。为了便于你直接复制，我把 URL 以代码形式列出。

|   |   |   |   |
|---|---|---|---|
|来源|主要用途|推荐检索路径 / URL|备注|
|中央气象台天气图|地面与高空基本天气分析|https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm|可切换地面、925、850、700、500、200、100 hPa，并有“叠加卫星云图”。[[5]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)|
|中央气象台 FY4B 卫星云图|冷涡云系、对流云团、干侵入|https://www.nmc.cn/publish/satellite/fy4b-visible.htm|页面按约 15 分钟列出产品制作时间。[[10]](https://www.nmc.cn/publish/satellite/fy4b-visible.htm)|
|中央气象台雷达拼图|全国、华北、东北区域雷达|https://www.nmc.cn/publish/radar/chinaall.html|页面按约 6 分钟列时次，适合挑选关键回波演变。[[11]](https://www.nmc.cn/publish/radar/chinaall.html)|
|中央气象台逐时气温|站点逐时气温空间分布|https://www.nmc.cn/publish/observations/hourly-temperature.html|逐小时。[[7]](https://www.nmc.cn/publish/observations/hourly-temperature.html)|
|中央气象台逐时风|站点逐时风场|https://www.nmc.cn/publish/observations/hourly-winds.html|逐小时。[[8]](https://www.nmc.cn/publish/observations/hourly-winds.html)|
|中央气象台逐时降水|1h/6h/24h 降水|https://www.nmc.cn/publish/observations/hourly-precipitation.html|1 小时降水最适合本作业。[[9]](https://www.nmc.cn/publish/observations/hourly-precipitation.html)|
|中央气象台强对流实况|雷电、短强、雷暴大风、冰雹|https://www.nmc.cn/publish/observations/lighting.html|强对流证据链必须看。[[12]](https://www.nmc.cn/publish/observations/lighting.html)|
|中央气象台 CMA 全球模式|500 hPa 高度、850 hPa 温度、海平面气压等|https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm|北京时 00/06/12/18 起报，页面展示 000–048 等时效。[[19]](https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm)|
|中央气象台 CMA 区域模式|全国区域模式形势场|https://www.nmc.cn/publish/area/china/hws.html|可做强对流期补充。[[20]](https://www.nmc.cn/publish/area/china/hws.html)|
|ERA5 压层再分析|500/700/850 hPa 高度、温度、风场、涡度诊断|https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels|0.25°、逐小时、GRIB。[[18]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)|
|ERA5 单层再分析|MSLP、2mT、10m 风、降水、水汽|https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels|0.25°、逐小时、GRIB。[[14]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels?tab=overview)|
|NOAA NOMADS|GFS / GDAS GRIB 下载|https://nomads.ncep.noaa.gov/|GFS 0.25° 和 GFS 0.25° Hourly 可直接用。[[17]](https://nomads.ncep.noaa.gov/)|
|怀俄明探空|探空文本、CSV、Skew-T|https://weather.uwyo.edu/upperair/sounding.shtml|支持 00/03/06/09/12/15/18/21Z。[[13]](https://weather.uwyo.edu/upperair/sounding.shtml)|
|中国气象数据网|中国境内官方台站/高空原始资料入口|https://data.cma.cn/|作为官方入口优先保留|
|国家卫星气象中心门户|风云卫星原始业务门户入口|https://satellite.nsmc.org.cn/portalsite/default.aspx|建议和 NMC FY4B 页面配合使用|
|OUC GTS / Wyoming-Ogimet 备份结构|免费替代、命名规则参考|见你上传文件整理|适合在官方获取受限时补位。fileciteturn0file0|

对 MICAPS 资源的处理建议

MICAPS 软件本体、模板文件、符号库和字体资源，最好优先使用你所在课程、实验室或院系统一安装包。公开网络上的第三方下载链接来源复杂、版本混杂，不建议把未经核实的第三方下载地址直接写入正式作业。对这次任务来说，比“找更多 MICAPS 资源”更重要的是：把时次统一、命名统一、截图规范统一。真正决定作业质量的，是图面逻辑和证据链，不是软件来源。

---

[[1]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm) [[3]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm) [[5]](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm) 天气实况_天气图_中国_地面_基本天气分析

[https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm](https://www.nmc.cn/publish/observations/china/dm/weatherchart-h000.htm)

[[2]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels) [[4]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels) [[6]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels) [[18]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels) ERA5 hourly data on pressure levels from 1940 to present

[https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels)

[[7]](https://www.nmc.cn/publish/observations/hourly-temperature.html) 天气实况_气温_全国逐时气温

[https://www.nmc.cn/publish/observations/hourly-temperature.html](https://www.nmc.cn/publish/observations/hourly-temperature.html)

[[8]](https://www.nmc.cn/publish/observations/hourly-winds.html) [[16]](https://www.nmc.cn/publish/observations/hourly-winds.html) 天气实况_风_全国逐时风

[https://www.nmc.cn/publish/observations/hourly-winds.html](https://www.nmc.cn/publish/observations/hourly-winds.html)

[[9]](https://www.nmc.cn/publish/observations/hourly-precipitation.html) 天气实况_降水量_1小时降水量

[https://www.nmc.cn/publish/observations/hourly-precipitation.html](https://www.nmc.cn/publish/observations/hourly-precipitation.html)

[[10]](https://www.nmc.cn/publish/satellite/fy4b-visible.htm) 天气实况_卫星云图_FY4B

[https://www.nmc.cn/publish/satellite/fy4b-visible.htm](https://www.nmc.cn/publish/satellite/fy4b-visible.htm)

[[11]](https://www.nmc.cn/publish/radar/chinaall.html) 天气实况_雷达图_雷达拼图_全国

[https://www.nmc.cn/publish/radar/chinaall.html](https://www.nmc.cn/publish/radar/chinaall.html)

[[12]](https://www.nmc.cn/publish/observations/lighting.html) 天气实况_强对流_雷电（地闪）

[https://www.nmc.cn/publish/observations/lighting.html](https://www.nmc.cn/publish/observations/lighting.html)

[[13]](https://weather.uwyo.edu/upperair/sounding.shtml) University of Wyoming Atmospheric Science Radiosonde Archive

[https://weather.uwyo.edu/upperair/sounding.shtml](https://weather.uwyo.edu/upperair/sounding.shtml)

[[14]](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels?tab=overview) ERA5 hourly data on single levels from 1940 to present

[https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels?tab=overview](https://cds.climate.copernicus.eu/datasets/reanalysis-era5-single-levels?tab=overview)

[[15]](https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm) [[19]](https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm) 数值预报_CMA全球天气模式_北半球_500hPa高度

[https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm](https://www.nmc.cn/publish/nwpc/grapes_gfs/nh/500hPa-hgt.htm)

[[17]](https://nomads.ncep.noaa.gov/) NOMADS at ncep.noaa.gov

[https://nomads.ncep.noaa.gov/](https://nomads.ncep.noaa.gov/)

[[20]](https://www.nmc.cn/publish/area/china/hws.html) 数值预报_CMA区域模式_全国_500hPa高度+850风场+850大风速（大于等于12）

[https://www.nmc.cn/publish/area/china/hws.html](https://www.nmc.cn/publish/area/china/hws.html)