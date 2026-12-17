# TF2 Competitive Maps — 6v6 & Highlander (Asia / Europe / North America / Australia)

[English](#english) | [简体中文](#简体中文)

---

## English

A curated archive of competitive Team Fortress 2 maps (`.bsp`) used across **6v6 (6s)** and **Highlander (HL)** leagues in **Asia, Europe, North America, and Australia**, complete with version metadata, SHA-256 checksums, and per-league seasonal map pools.

Built as a companion map archive for **[tf2-demo-player-native](https://github.com/elo6371/tf2-demo-player-native)**: extract the `.bsp` files into your TF2 `tf/download/maps/` folder (or `tf/maps/`, `tf/custom/<any>/maps/`). The player's `MapCatalog` indexes them automatically and resolves version-family fallbacks (e.g. `cp_process_f7` ↔ `cp_process_f12`).

### One-Click Download Packs (Recommended)

Instead of cloning the full ~1.1 GB repository, grab only the pack you need from **[Releases (v2026.12)](https://github.com/elo6371/tf2-comp-maps/releases/tag/v2026.12)** and extract the `.bsp` files directly into `Team Fortress 2/tf/download/maps/`:

| Pack | Maps | Size | Direct Download |
|---|---:|---:|---|
| **6v6 Current Pool** (`tf2-comp-maps-6s.zip`) | 17 | ~433 MB | [Download 6s Pack](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-6s.zip) |
| **Highlander Current Pool** (`tf2-comp-maps-hl.zip`) | 16 | ~367 MB | [Download HL Pack](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-hl.zip) |
| **Legacy / Older Seasons** (`tf2-comp-maps-legacy.zip`) | 8 | ~150 MB | [Download Legacy Pack](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-legacy.zip) |

### Repository Layout

```
maps/                 # 32 current competitive maps (active / recent league seasons)
legacy/               # 8 older map versions (AsiaFortress Cup 18 & older seasons, kept for old demos)
pools/                # Text map pool lists organized by region and format
manifest.json         # Version, gamemode, byte size, SHA-256, notes, and seasonal pools
download-maps.ps1     # Windows downloader / verifier (pulls from dl.serveme.tf / fastdl.serveme.tf)
verify-maps.ps1       # Verifies local BSP byte sizes and SHA-256 against manifest.json
```

### League Coverage & Stats

- **40 BSP maps total** (32 current in `maps/` + 8 legacy in `legacy/`), **1,122.1 MB** total (897.3 MB current + 224.7 MB legacy).
- **Europe (ETF2L)**: 6v6 Seasons 52–53 & AFS 2025, Highlander Season 37.
- **North America (RGL)**: NA Sixes Seasons 19–21, NA Highlander Seasons 23–25.
- **Australia (ozfortress)**: Sixes Seasons 46–47, Highlander Seasons 13–14.
- **Asia (AsiaFortress / APAC)**: AsiaFortress Cup 18 legacy versions + current ozfortress/RGL versions widely played across APAC.

### Download & Integrity Verification (Windows)

Source FastDL: `https://dl.serveme.tf/maps/<name>.bsp` (fallback: `https://fastdl.serveme.tf/maps/<name>.bsp`).

```powershell
# Verify all local BSP files (byte size + SHA-256 against manifest.json)
powershell -ExecutionPolicy Bypass -File .\verify-maps.ps1

# Re-download any missing or corrupted maps into maps/ and legacy/
powershell -ExecutionPolicy Bypass -File .\download-maps.ps1
```

### License

All `.bsp` files are community-created TF2 maps whose copyrights belong to their respective authors. This repository serves solely as an archive and convenient mirror for competitive demo review.

---

## 简体中文

本仓库收集了近年 TF2 竞技社区（6v6 与 Highlander）在**亚洲、欧洲、北美、澳洲**各大赛区常用的比赛地图（`.bsp` 原始地图文件），并附带每张地图的版本、来源、SHA-256 校验与各赛区/赛季的地图池清单。

配合 [tf2-demo-player-native](https://github.com/elo6371/tf2-demo-player-native) 使用：把 `maps/*.bsp` 复制到 TF2 的 `tf/download/maps/`（或 `tf/maps/`、`tf/custom/<任意名>/maps/`），`MapCatalog` 会自动索引；同一地图的多个版本（如 `cp_process_f7` 与 `cp_process_f12`）会按版本族匹配并回退。

### 一键打包下载（推荐）

无需克隆整个仓库，直接前往 [Releases (v2026.12)](https://github.com/elo6371/tf2-comp-maps/releases/tag/v2026.12) 按需下载压缩包，将里面的 `.bsp` 文件解压到 `Team Fortress 2/tf/download/maps/` 即可：

| 压缩包 | 数量 | 大小 | 直链 |
|---|---:|---:|---|
| **6v6 现行地图包**（`tf2-comp-maps-6s.zip`） | 17 | ~433 MB | [下载 6s 地图包](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-6s.zip) |
| **Highlander 现行地图包**（`tf2-comp-maps-hl.zip`） | 16 | ~367 MB | [下载 HL 地图包](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-hl.zip) |
| **旧赛季兼容包**（`tf2-comp-maps-legacy.zip`） | 8 | ~150 MB | [下载旧版地图包](https://github.com/elo6371/tf2-comp-maps/releases/download/v2026.12/tf2-comp-maps-legacy.zip) |

### 目录结构

```
maps/                 # 32 张现行版本地图（各赛区当前 / 近年赛季使用）
legacy/               # 8 张旧版本地图（AsiaFortress Cup 18 与较早赛季使用，保留以兼容旧 demo）
pools/                # 按赛区 / 赛制整理的地图池文本清单
manifest.json         # 每张地图的版本、模式、字节数、SHA-256、备注，以及各赛季地图池
download-maps.ps1     # Windows 下载 / 校验脚本（从 dl.serveme.tf / fastdl.serveme.tf 拉取）
verify-maps.ps1       # 按 manifest.json 校验本地 BSP 的字节数与 SHA-256
```

### 现行版本地图（`maps/`）

| 地图 | 模式 | 大小 | 常见赛区 / 说明 |
|---|---|---|---|
| `cp_granary_pro_rc17a3` | 5CP | 22.6 MB | ETF2L 6v6 / RGL 6s / ozfortress 常用 5CP |
| `cp_gullywash_f9` | 5CP | 12.6 MB | ETF2L 6v6 / RGL 6s / ozfortress 常驻 5CP |
| `cp_metalworks_f7` | 5CP | 18.7 MB | ETF2L 6v6 / RGL 6s / ozfortress 常用 5CP |
| `cp_nidal_b7` | 5CP | 19.0 MB | RGL NA HL 地图池 5CP |
| `cp_passage_b1a` | 5CP | 22.5 MB | RGL NA 6s 地图池 5CP |
| `cp_process_f12` | 5CP | 17.7 MB | ETF2L 6v6 / RGL 6s / ozfortress / AFC 18 常驻 5CP |
| `cp_reckoner` | 5CP | 43.6 MB | ETF2L 6v6 / RGL 6s / ozfortress 常用 5CP |
| `cp_snakewater_final1` | 5CP | 56.8 MB | ETF2L 6v6 / RGL 6s / ozfortress / AFC 18 常驻 5CP |
| `cp_steel_f12` | 5CP | 22.8 MB | ETF2L HL / RGL HL / ozfortress HL 地图池 5CP |
| `cp_subbase_b3a` | 5CP | 86.1 MB | RGL NA 6s 地图池 5CP |
| `cp_sultry_b8a` | 5CP | 36.6 MB | ETF2L 6v6 / RGL 6s / ozfortress 常用 5CP |
| `cp_sunshine` | 5CP | 28.9 MB | ETF2L 6v6 / RGL 6s / ozfortress / AFC 18 常驻 5CP |
| `cp_villa_b19` | 5CP | 44.6 MB | ETF2L 6v6 地图池 5CP |
| `koth_ashville_final1` | KOTH | 38.1 MB | RGL HL / ozfortress HL 地图池 KOTH |
| `koth_ashville_final2` | KOTH | 32.9 MB | ETF2L HL S37 / RGL HL 地图池 KOTH |
| `koth_bagel_rc10` | KOTH | 25.1 MB | RGL 6s S17 / ETF2L 6v6 S49 KOTH |
| `koth_bagel_rc11` | KOTH | 25.1 MB | ETF2L AFS 2025 / RGL 6s KOTH |
| `koth_bagel_rc12` | KOTH | 25.3 MB | ozfortress S47 / ETF2L 6v6 S52 KOTH |
| `koth_bagel_rc13` | KOTH | 25.3 MB | ETF2L 6v6 S53 / RGL 6s 常驻 KOTH |
| `koth_cascade_rc1a` | KOTH | 19.9 MB | RGL HL / ozfortress HL 地图池 KOTH |
| `koth_clearcut_b18` | KOTH | 35.1 MB | ozfortress / RGL 6s 常用 KOTH |
| `koth_lakeside_f5` | KOTH | 15.6 MB | RGL HL 地图池 KOTH |
| `koth_product_final` | KOTH | 17.3 MB | ETF2L / RGL / ozfortress 常驻 KOTH |
| `koth_proot_b5b` | KOTH | 21.3 MB | RGL HL 地图池 KOTH |
| `koth_proot_b6c-alt2` | KOTH | 23.3 MB | RGL HL / ozfortress HL 地图池 KOTH |
| `koth_warmtic_f10` | KOTH | 17.7 MB | ozfortress HL S13 地图池 KOTH |
| `pl_badwater_pro_v12` | PAYLOAD | 7.2 MB | RGL HL 地图池 Payload |
| `pl_borneo_f2` | PAYLOAD | 24.4 MB | ozfortress HL S13 地图池 Payload |
| `pl_eruption_b16c` | PAYLOAD | 34.3 MB | RGL HL 地图池 Payload |
| `pl_swiftwater_final1` | PAYLOAD | 23.7 MB | RGL HL / ozfortress HL 常驻 Payload |
| `pl_upward_f12` | PAYLOAD | 24.1 MB | ETF2L HL / RGL HL / ozfortress HL 常驻 Payload |
| `pl_vigil_rc10` | PAYLOAD | 29.2 MB | ETF2L HL / RGL HL / ozfortress HL 常驻 Payload |

### 旧版本地图（`legacy/`）

| 地图 | 模式 | 大小 | 说明 |
|---|---|---|---|
| `cp_granary_pro_rc8` | 5CP | 46.4 MB | RGL 6s 较早赛季使用的旧版本 5CP（现用 rc17a3） |
| `cp_gullywash_f3` | 5CP | 37.1 MB | AsiaFortress Cup 18 使用的旧版本 5CP（ETF2L/RGL 已用 cp_gullywash_f9） |
| `cp_metalworks_f5` | 5CP | 18.8 MB | ETF2L 6v6 / RGL 6s 较早赛季使用的旧版本 5CP（现用 f7） |
| `cp_process_f7` | 5CP | 17.5 MB | AsiaFortress Cup 18 使用的旧版本 5CP（ETF2L/RGL 已用 cp_process_f12） |
| `cp_reckoner_rc6` | 5CP | 31.0 MB | AsiaFortress Cup 18 / RGL 6s 较早赛季使用的旧版本 5CP（现用 cp_reckoner） |
| `koth_clearcut_b15d` | KOTH | 18.4 MB | AsiaFortress Cup 18 使用的旧版本 KOTH（现用 koth_clearcut_b18） |
| `koth_lakeside_final` | KOTH | 39.2 MB | RGL HL 较早赛季使用的旧版本 KOTH（现用 f5） |
| `koth_product_rcx` | KOTH | 16.4 MB | AsiaFortress Cup 18 使用的旧版本 KOTH（现用 koth_product_final） |

### 各赛区地图池（来源与时间）

#### 欧洲 — ETF2L

- **6v6 Season 53 (Autumn 2026)** — <https://etf2l.org/6v6-season-53-home-page/>：`cp_sunshine`, `cp_process_f12`, `cp_gullywash_f9`, `cp_metalworks_f7`, `cp_granary_pro_rc17a3`, `koth_product_final`, `koth_bagel_rc13`
- **6v6 Season 52 (Summer 2026)** — <https://etf2l.org/etf2l/archives/1019>：`cp_process_f12`, `cp_sunshine`, `cp_gullywash_f9`, `cp_metalworks_f7`, `koth_bagel_rc12`, `koth_product_final`
- **6v6 AFS 2025** — <https://etf2l.org/6v6/>：`cp_process_f12`, `cp_snakewater_final1`, `cp_sunshine`, `cp_gullywash_f9`, `cp_sultry_b8a`, `cp_granary_pro_rc17a3`, `koth_product_final`, `koth_bagel_rc11`, `cp_metalworks_f5`, `cp_villa_b19`, `cp_reckoner`
- **Highlander Season 37 (Winter 2027)** — <https://etf2l.org/highlander-season-37-home-page/>：`pl_vigil_rc10`, `cp_steel_f12`, `pl_upward_f12`, `koth_ashville_final2`（另有 3 张 TBD）

#### 北美 — RGL

- **NA Sixes Season 21 (2026)** — <https://rglgg-api.fly.dev/v0/seasons/199>：`cp_granary_pro_rc17a3`, `cp_gullywash_f9`, `cp_metalworks_f7`, `cp_passage_b1a`, `cp_process_f12`, `cp_snakewater_final1`, `cp_subbase_b3a`, `cp_sultry_b8a`, `cp_sunshine`, `koth_bagel_rc13`, `koth_product_final`
- **NA Sixes Season 20 (2026)** — <https://rglgg-api.fly.dev/v0/seasons/192>：`cp_granary_pro_rc17a3`, `cp_gullywash_f9`, `cp_metalworks_f7`, `cp_passage_a14b`, `cp_process_f12`, `cp_snakewater_final1`, `cp_sultry_b8a`, `cp_sunshine`, `koth_bagel_rc12`, `koth_product_final`
- **NA Sixes Season 19 (2025)** — <https://rglgg-api.fly.dev/v0/seasons/165>：`cp_granary_pro_rc17a3`, `cp_gullywash_f9`, `cp_metalworks_f7`, `cp_process_f12`, `cp_reckoner`, `cp_sunshine`, `koth_bagel_rc11`, `koth_clearcut_b18`, `koth_product_final`
- **NA Highlander Season 25 (2026)** — <https://rglgg-api.fly.dev/v0/seasons/198>：`cp_steel_f12`, `koth_ashville_final2`, `koth_product_final`, `koth_proot_b5b`, `pl_eruption_b16c`, `pl_swiftwater_final1`, `pl_upward_f12`, `pl_vigil_rc10`
- **NA Highlander Season 24 (2026)** — <https://rglgg-api.fly.dev/v0/seasons/193>：`cp_steel_f12`, `koth_ashville_final2`, `koth_cascade_rc1a`, `koth_lakeside_f5`, `koth_product_final`, `koth_proot_b5b`, `pl_badwater_pro_v12`, `pl_swiftwater_final1`, `pl_upward_f12`, `pl_vigil_rc10`
- **NA Highlander Season 23 (2026)** — <https://rglgg-api.fly.dev/v0/seasons/183>：`cp_steel_f12`, `koth_ashville_final1`, `koth_product_final`, `koth_proot_b5b`, `pl_swiftwater_final1`, `pl_upward_f12`, `pl_vigil_rc10`

#### 澳洲 — ozfortress

- **Sixes Season 47 (2026)** — <https://ozfortress.com/leagues/95>：`koth_bagel_rc12`, `koth_clearcut_b18`, `koth_product_final`, `cp_granary_pro_rc17a3`, `cp_gullywash_f9`, `cp_metalworks_f7`, `cp_process_f12`, `cp_snakewater_final1`, `cp_sunshine`
- **Sixes Season 46 (2026)** — <https://ozfortress.com/leagues/93>：`cp_process_f12`, `cp_snakewater_final1`, `cp_sunshine`, `cp_gullywash_f9`, `cp_sultry_b8a`, `cp_reckoner`, `koth_product_final`, `koth_bagel_rc12`, `koth_clearcut_b18`
- **Highlander Season 14 (2026)** — <https://ozfortress.com/leagues/94>：`pl_swiftwater_final1`, `koth_ashville_final1`, `pl_vigil_rc10`, `koth_product_final`, `pl_upward_f12`, `koth_proot_b6c-alt2`, `koth_cascade_rc1a`, `cp_steel_f12`
- **Highlander Season 13 (2026)** — <https://ozfortress.com/leagues/92>：`pl_vigil_rc10`, `pl_upward_f12`, `pl_swiftwater_final1`, `pl_borneo_f2`, `cp_steel_f12`, `koth_product_final`, `koth_ashville_final1`, `koth_proot_b6c-alt2`, `koth_warmtic_f10`
- 历史地图池：<https://docs.ozfortress.com/info/map_history>

#### 亚洲 — AsiaFortress

- **AsiaFortress Cup 18 (2021，最近一届)** — <https://asiafortress.com/index.php?/forums/topic/5903-asiafortress-cup-18-key-dates-and-map-pool/>：`cp_process_f7`, `cp_gullywash_f3`, `cp_snakewater_final1`, `cp_sunshine`, `cp_reckoner_rc6`, `koth_product_rcx`, `koth_clearcut_b15d`
- AsiaFortress 官网近年无新赛季（新闻停留在 2021 年 Cup 18）。亚洲 / 亚太社区目前普遍沿用 ozfortress 与 RGL 的现行版本（如 `cp_process_f12`, `cp_gullywash_f9`, `koth_product_final`, `koth_clearcut_b18`），因此这些现行地图也在 `maps/` 中一并提供。

### 下载与校验

地图下载源：`https://dl.serveme.tf/maps/<name>.bsp`（备用 `https://fastdl.serveme.tf/maps/<name>.bsp`），与各联赛服务器 FastDL 一致。

```powershell
# 校验仓库内全部 BSP（字节数 + SHA-256，对比 manifest.json）
powershell -ExecutionPolicy Bypass -File .\verify-maps.ps1

# 重新下载缺失 / 损坏的地图到 maps/ 与 legacy/
powershell -ExecutionPolicy Bypass -File .\download-maps.ps1
```

### 统计

- 地图文件：40 个（现行 32 + 旧版 8）
- 总大小：1122.1 MB（现行 897.3 MB + 旧版 224.7 MB）
- 地图池覆盖：ETF2L 6v6 S52/S53 & AFS 2025、ETF2L HL S37、RGL NA 6s S19–S21、RGL NA HL S23–S25、ozfortress 6s S46/S47、ozfortress HL S13/S14、AsiaFortress Cup 18
- 生成日期：2026-12-16

### 许可

地图为各自作者 / 社区创作的 TF2 社区地图（`.bsp`），版权归原作者所有；本仓库仅作地图归档与下载便利之用。
