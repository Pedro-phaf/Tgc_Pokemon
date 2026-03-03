CREATE VIEW vw_cards_detalhes AS
SELECT 
    c.id,
    c.name,
    c.hp,
    c.info,
    c.attack,
    c.damage,
    c.weakness,
    c.resistance,
    c.retreat,
    c.card_number_in_collection,
    t.type_name AS type,
    s.stage_name AS stage,
    col.collection_set_name AS collection
FROM tbl_cards c
LEFT JOIN tbl_types t ON c.type_id = t.id
LEFT JOIN tbl_stages s ON c.stage_id = s.id
LEFT JOIN tbl_collections col ON c.collection_id = col.id;