-- 登山騎車趣 Northern Taiwan Trails DB — SQLite schema
-- 資料查證日期：2026-12-13；欄位與 data/*.json 一一對應（camelCase 轉 snake_case）。
-- 巢狀欄位（segments / parkingLots / waypoints / youbike 等）以 *_json TEXT 欄位存 JSON 字串。
-- 布林欄位以 INTEGER 0/1 表示。

PRAGMA foreign_keys = ON;

-- 登山步道 48 條（來源：data/trails.json）
CREATE TABLE IF NOT EXISTS trails (
  id TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  district TEXT,
  level INTEGER,
  family INTEGER,
  length TEXT,
  climb TEXT,
  time TEXT,
  minutes INTEGER,
  surface TEXT,
  parking TEXT,
  toilet TEXT,
  water TEXT,
  age TEXT,
  stroller TEXT,
  shade TEXT,
  rest TEXT,
  feature TEXT,
  trailhead TEXT,
  transport TEXT,
  caution TEXT,
  source_label TEXT,
  source_url TEXT,
  has_parking INTEGER,
  has_toilet INTEGER,
  has_water INTEGER,
  stroller_ok INTEGER,
  map_query TEXT,
  google_maps_url TEXT,
  google_nav_url TEXT,
  parking_lots_json TEXT,
  gpx_waypoints_json TEXT
);

-- 自行車路線 24 條（來源：data/cycling-routes.json）
CREATE TABLE IF NOT EXISTS cycling_routes (
  id TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  district TEXT,
  level INTEGER,
  family INTEGER,
  start TEXT,
  end TEXT,
  start_query TEXT,
  end_query TEXT,
  length TEXT,
  climb TEXT,
  time TEXT,
  minutes INTEGER,
  surface TEXT,
  parking TEXT,
  toilet TEXT,
  water TEXT,
  rental TEXT,
  age TEXT,
  seat TEXT,
  shade TEXT,
  feature TEXT,
  caution TEXT,
  short_route TEXT,
  source_label TEXT,
  source_url TEXT,
  has_parking INTEGER,
  has_toilet INTEGER,
  has_water INTEGER,
  has_rental INTEGER,
  start_google_maps_url TEXT,
  end_google_maps_url TEXT,
  cycling_nav_url TEXT,
  youbike_json TEXT,
  parking_lots_json TEXT
);

-- 親子挑戰 12 條（來源：data/parent-child-challenges.json）
CREATE TABLE IF NOT EXISTS challenges (
  id TEXT PRIMARY KEY,
  route_id TEXT,
  title TEXT,
  start_end TEXT,
  distance TEXT,
  time TEXT,
  turnaround TEXT,
  rest TEXT,
  caution TEXT,
  level_key TEXT,
  level_name TEXT,
  level_icon TEXT,
  age TEXT,
  level_desc TEXT,
  route_name TEXT,
  route_city TEXT,
  route_district TEXT,
  route_level INTEGER,
  route_family INTEGER,
  start_google_maps_url TEXT,
  end_google_maps_url TEXT,
  youbike_json TEXT,
  parking_lots_json TEXT,
  source_label TEXT,
  source_url TEXT
);

-- 熱門串接路線 12 條（來源：data/connected-routes.json）
CREATE TABLE IF NOT EXISTS connected_routes (
  id TEXT PRIMARY KEY,
  name TEXT,
  area TEXT,
  level INTEGER,
  kind TEXT,
  audience TEXT,
  segments_json TEXT,
  total TEXT,
  climb TEXT,
  time TEXT,
  transit TEXT,
  supply TEXT,
  caution TEXT,
  start_query TEXT,
  end_query TEXT,
  parking_route_ids_json TEXT,
  source_label TEXT,
  source_url TEXT,
  start_google_maps_url TEXT,
  end_google_maps_url TEXT,
  cycling_nav_url TEXT,
  parking_lots_json TEXT
);

-- 小百岳串接 12 條（來源：data/small-hundred-peaks.json）
CREATE TABLE IF NOT EXISTS small_hundred_peaks (
  id TEXT PRIMARY KEY,
  name TEXT,
  area TEXT,
  level INTEGER,
  kind TEXT,
  peaks TEXT,
  audience TEXT,
  segments_json TEXT,
  total TEXT,
  climb TEXT,
  time TEXT,
  trailheads TEXT,
  transit TEXT,
  supply TEXT,
  caution TEXT,
  start_query TEXT,
  end_query TEXT,
  parking_trail_ids_json TEXT,
  waypoints_json TEXT,
  source_label TEXT,
  source_url TEXT,
  start_google_maps_url TEXT,
  end_google_maps_url TEXT,
  google_nav_url TEXT,
  parking_lots_json TEXT
);

-- 停車場 101 筆（與路線的關聯列）（來源：data/parking-lots.json）
CREATE TABLE IF NOT EXISTS parking_lots (
  id TEXT PRIMARY KEY,
  name TEXT,
  fee TEXT,
  fee_label TEXT,
  note TEXT,
  query TEXT,
  google_maps_url TEXT,
  google_nav_url TEXT,
  category TEXT,
  related_route_id TEXT,
  related_route_name TEXT
);

CREATE INDEX IF NOT EXISTS idx_trails_city_level ON trails(city, level);
CREATE INDEX IF NOT EXISTS idx_cycling_city_level ON cycling_routes(city, level);
CREATE INDEX IF NOT EXISTS idx_challenges_level ON challenges(level_key);
CREATE INDEX IF NOT EXISTS idx_connected_kind ON connected_routes(kind);
CREATE INDEX IF NOT EXISTS idx_peaks_kind ON small_hundred_peaks(kind);
CREATE INDEX IF NOT EXISTS idx_parking_fee ON parking_lots(fee);
CREATE INDEX IF NOT EXISTS idx_parking_route ON parking_lots(related_route_id);
