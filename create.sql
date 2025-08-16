-- 商品
create table items
(
  syohin_cd VARCHAR(13) PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES categories(id),
  name VARCHAR(60) NOT NULL,
  description TEXT,
  price NUMERIC(10, 2) NOT NULL,
  status INTEGER NOT NULL,
  image_path TEXT,
  create_id VARCHAR(20) NOT NULL,
  create_dt TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  update_id VARCHAR(20) NOT NULL,
  update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- カテゴリー
create table categories
(
  id SERIAL PRIMARY KEY,
  name VARCHAR(60) NOT NULL,
  delete_fg INTEGER DEFAULT 0,
  create_id VARCHAR(20) NOT NULL,
  create_dt TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  update_id VARCHAR(20) NOT NULL,
  update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
