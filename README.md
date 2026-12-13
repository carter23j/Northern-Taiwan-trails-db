# 登山騎車趣 — 北部登山步道與自行車路線資料庫

台灣北部（台北、新北、基隆、桃園、新竹、宜蘭）登山步道、自行車路線、親子挑戰、熱門串接路線、小百岳串接與附近停車場的結構化資料庫。資料來自「登山騎車趣」App，逐條查證官方來源（國家公園、台灣山林悠遊網、各縣市觀光旅遊網、風景區管理處等），查不到的欄位明寫「未查證」，不猜測、不編造座標。

- **資料查證日期**：2026-12-13
- **匯出日期**：2026-12-13
- **涵蓋範圍**：台北市、新北市、基隆市、桃園市、新竹市、新竹縣、宜蘭縣
- **格式**：JSON（主要格式）、CSV（UTF-8 BOM，Excel 可直接開啟）、SQLite schema（`schema.sql`）

## 資料表清單

| 資料表 | 檔案 | 筆數 | 說明 |
|---|---|---:|---|
| 登山步道 | `data/trails.json` / `.csv` | 48 | 台北 13、新北 10、基隆 5、桃園 8、新竹市 1、新竹縣 4、宜蘭 7 |
| 自行車路線 | `data/cycling-routes.json` / `.csv` | 24 | 台北 5、新北 4、基隆 2、桃園 8、新竹市 1、新竹縣 1、宜蘭 3；含中庄七張福德宮停車場出發路線 |
| 親子挑戰 | `data/parent-child-challenges.json` / `.csv` | 12 | 四級各 3 條：入門級（3–5 歲）、進階級（5–7 歲）、挑戰級（7–10 歲）、小勇士級（10 歲以上） |
| 熱門串接路線 | `data/connected-routes.json` / `.csv` | 12 | 親子短串 5 條、進階長串 7 條（如環騎台北、淡水河左右岸、大漢溪串三鶯大溪石門） |
| 小百岳串接 | `data/small-hundred-peaks.json` / `.csv` | 12 | 親子短串 3 條、進階縱走 9 條（如陽明山東西大縱走、五四縱走） |
| 停車場 | `data/parking-lots.json` / `.csv` | 101 | 與路線的關聯列（同一停車場服務多條路線時各列一筆，共 100 個不重複名稱）；免費 24、付費 60、收費未查證 17 |

SQLite 建表語句在 `schema.sql`，共六張表：`trails`、`cycling_routes`、`challenges`、`connected_routes`、`small_hundred_peaks`、`parking_lots`。欄位與 JSON 一一對應（camelCase 轉 snake_case），巢狀欄位以 `*_json` TEXT 欄位存 JSON 字串，布林以 INTEGER 0/1 表示。

## 共通欄位說明

- `id`：唯一識別碼（自行車路線以 `bike-` 開頭、親子挑戰以 `challenge-` 開頭、熱門串接以 `link-` 開頭、小百岳串接以 `xby-` 開頭、停車場為 `parking-001` 起編號）
- `level`：難易度 1–5（1–2 輕鬆、3 中等、4–5 挑戰；依距離、爬升／落差與路面陡度綜合分級）
- `family`：親子適合度 1–5（依適合年齡、推車可行性與陡度評估）
- `length` / `total` / `distance`：距離文字（官方口徑與估算並列時會註明，口徑衝突不合併成單一數字）
- `climb`：爬升或高度落差文字；查不到寫「未查證」
- `time`：往返或騎乘時間文字；`minutes` 為供排序的分鐘數估計
- `sourceLabel` / `sourceUrl`：該筆資料的主要查證來源名稱與官方連結
- `caution`：注意事項（封閉施工、混行路段、野生動物、開放時間等警示寫在此欄）
- `googleMapsUrl` / `googleNavUrl`：Google 地圖定位／導航連結，以登山口或停車場名稱＋行政區查詢（`query` / `mapQuery` / `startQuery` / `endQuery` 為查詢字串）；除 `gpxWaypoints` / `waypoints` 外不含座標，因為座標未逐條查證、不編造

## 各表主要欄位

### trails（登山步道）
`name` 名稱、`city`/`district` 縣市行政區、`surface` 路面、`parking`/`toilet`/`water` 停車／廁所／水源說明、`age` 適合年齡、`stroller` 推車可行性、`shade` 遮蔭、`rest` 休息點、`feature` 特色、`trailhead` 登山口、`transport` 大眾運輸；`hasParking`/`hasToilet`/`hasWater`/`strollerOk` 為「已查證有」的布林旗標（未查證一律 `false`，不假設）；`parkingLots` 為登山口附近停車場陣列；`gpxWaypoints` 為已查證座標的定位點（15 條步道有，其餘為空陣列）。

### cycling-routes（自行車路線）
`start`/`end` 起訖點、`surface` 路面型態、`rental` 租車、`age` 適合年齡、`seat` 兒童座椅／拖車適合度、`shortRoute` 短程／全程版騎法、`hasRental` 租車旗標；`youbike` 含 `hasYouBike`（起點或終點約 1 km 內有站，共 18 條）、`note` 說明、`stations` 起訖點最近站（站名、約略距離、Google 地圖連結）與官方站點查詢連結（即時可借車輛數變動快，不寫死）；`cyclingNavUrl` 為 Google 地圖自行車導航連結。騎乘時間以 12–15 km/h 休閒速度估算（官方註明者除外）。

### parent-child-challenges（親子挑戰）
`levelKey`/`levelName`/`age`/`levelDesc` 等級資訊、`title` 挑戰名稱、`routeId` 對應的自行車路線 id、`startEnd` 起訖點、`distance` 規劃距離、`time` 含休息預估時間（規劃估算）、`turnaround` 折返點、`rest` 休息／廁所／補給；另附對應路線名稱、YouBike 與停車場資訊，方便單獨使用。

### connected-routes（熱門串接路線）
`kind` 親子短串／進階長串、`audience` 適合對象、`segments` A→B→C 分段陣列（`label` 路段、`dist` 分段距離，標官方或估算）、`transit` 捷運／台鐵／YouBike 接駁與撤退點、`supply` 補給與廁所、`parkingRouteIds` 停車場沿用的自行車路線 id。

### small-hundred-peaks（小百岳串接）
`kind` 親子短串／進階縱走、`peaks` 串接的小百岳編號與海拔（非小百岳的山峰誠實標示）、`trailheads` 登山口與下山口、`transit` 接駁撤退點、`supply` 廁所水源補給、`waypoints` 已查證座標的定位點（登山口／地標，非完整軌跡）、`parkingTrailIds` 停車場沿用的登山步道 id。

### parking-lots（停車場）
`name` 名稱、`fee` 收費分類（`free` 免費／`paid` 付費／`unknown` 收費未查證）、`feeLabel` 中文標籤、`note` 位置與費率說明（付費者附費率，費率來源衝突時並列說明）、`query` Google 地圖查詢字串、`googleMapsUrl` 📍 Google 定位連結、`googleNavUrl` 停車場導航連結、`category` 所屬分類（登山步道／騎腳踏車）、`relatedRouteId`/`relatedRouteName` 對應路線。

## 使用方式

JSON 為陣列格式，可直接讀取：

```bash
# 篩出免費停車場
jq '[.[] | select(.fee == "free")] | length' data/parking-lots.json

# 篩出親子適合度 5 的步道
jq -r '.[] | select(.family == 5) | .name' data/trails.json
```

建立 SQLite 資料庫：

```bash
sqlite3 northern-taiwan-trails.db < schema.sql
```

（匯入 JSON 資料可用 SQLite 的 `json_each` 或任一程式語言讀取 `data/*.json` 後寫入；巢狀欄位請存入對應的 `*_json` 欄位。）

CSV 與 JSON 欄位相同，巢狀欄位攤平為文字（停車場以「名稱（免費／付費）」列出、分段以「路段：距離」列出）。

## 資料來源

每筆資料的 `sourceUrl` 為查證來源，優先官方網站：台灣山林悠遊網（recreation.forest.gov.tw）、臺灣國家公園主題網與各國家公園管理處、各縣市觀光旅遊網（臺北旅遊網、新北市觀光旅遊網、基隆旅遊網、桃園觀光導覽網、新竹市／縣旅遊網、宜蘭勁好玩）、各國家風景區管理處、運動部 i運動資訊平台（小百岳編號與海拔）、YouBike 官方站點資料（apis.youbike.com.tw 站點 feed，2026-12-13 更新；最近站距離為直線約略值）、水利署與各停車場管理機關公告（停車費率）。

## 免責聲明

本資料為 2026-12-13 查證快照，步道開放狀態、施工封閉、停車費率、YouBike 站點與開放時間都可能變動。出發前請再確認管理機關最新公告，停車費率以現場公告為準；標示「未查證」的欄位代表查證當下找不到可靠來源，不代表該設施不存在。登山與騎車活動有固有風險，請依自身與同行孩童體力評估路線、攜帶足量飲水與裝備，山區請搭配離線地圖使用。本資料庫僅供個人規劃參考，不保證即時正確性。
