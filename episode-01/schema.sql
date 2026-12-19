-- Episode 1: one table of suppliers for Mai Tadi's stall.
-- Run with: sqlite3 tomatoes.db < schema.sql

CREATE TABLE suppliers (
  supplier_id    INTEGER PRIMARY KEY,  -- unique ID for every supplier
  name           TEXT    NOT NULL,
  phone          TEXT    NOT NULL,
  arrival_time   TEXT,                 -- expected arrival, HH:MM
  quality_rating INTEGER,              -- 1 (poor) to 5 (excellent), Mai Tadi's score
  can_deliver    INTEGER               -- SQLite has no boolean: 1 = yes, 0 = no
);
