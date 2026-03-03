INSERT INTO tbl_types (type_name) VALUES 
('Grass'),
('Fire'),
('Water'),
('Lightning'),
('Psychic'),
('Fighting'),
('Darkness'),
('Metal'),
('Colorless'),
('Fairy'),
('Dragon');

INSERT INTO tbl_stages (stage_name) VALUES 
('Basic'),
('Stage 1'),
('Stage 2'),
('MEGA'),
('V'),
('VMAX'),
('VSTAR'),
('ex'),
('Tera');

INSERT INTO tbl_collections (collection_set_name, release_date, total_cards_in_collection) VALUES 
('Base Set', '1999-01-09', 102),
('Jungle', '1999-06-16', 64),
('Fossil', '1999-10-08', 62);

INSERT INTO tbl_cards (
    name, 
    hp, 
    info, 
    attack, 
    damage, 
    weakness, 
    resistance, 
    retreat, 
    card_number_in_collection, 
    type_id, 
    stage_id, 
    collection_id
) VALUES (
    'Pikachu', 
    40, 
    'When several of these Pokémon gather, their electricity could build and cause lightning storms.', 
    'Gnaw', 
    '10', 
    'Fighting', 
    NULL, 
    1, 
    '58/102', 
    (SELECT id FROM tbl_types WHERE type_name = 'Lightning'), 
    (SELECT id FROM tbl_stages WHERE stage_name = 'Basic'), 
    (SELECT id FROM tbl_collections WHERE collection_set_name = 'Base Set')
);