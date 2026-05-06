DROP TABLE IF EXISTS polymer_compound_basic;

CREATE TABLE polymer_compound_basic (
    material_id TEXT NOT NULL,
    polymer TEXT NOT NULL,
    content NUMERIC NOT NULL
);