CREATE TABLE tbl_types (
    id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE tbl_stages (
    id SERIAL PRIMARY KEY,
    stage_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE tbl_collections (
    id SERIAL PRIMARY KEY,
    collection_set_name VARCHAR(100) NOT NULL,
    release_date DATE,
    total_cards_in_collection INTEGER
);

CREATE TABLE tbl_cards (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    hp INTEGER,
    info TEXT,
    attack VARCHAR(100),
    damage VARCHAR(50),
    weakness VARCHAR(50),
    resistance VARCHAR(50),
    retreat INTEGER,
    card_number_in_collection VARCHAR(20),
    type_id INTEGER REFERENCES tbl_types(id),
    stage_id INTEGER REFERENCES tbl_stages(id),
    collection_id INTEGER REFERENCES tbl_collections(id) ON DELETE CASCADE
);