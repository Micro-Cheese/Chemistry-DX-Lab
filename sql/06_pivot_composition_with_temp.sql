SELECT
    material_id,

    MAX(CASE WHEN polymer = 'PE'  THEN content END) AS "PE",
    MAX(CASE WHEN polymer = 'PP'  THEN content END) AS "PP",
    MAX(CASE WHEN polymer = 'PA'  THEN content END) AS "PA",
    MAX(CASE WHEN polymer = 'EVA' THEN content END) AS "EVA",
    
    MAX(compounding_temperature) AS "comp._temp."

FROM polymer_compound_basic
GROUP BY material_id
ORDER BY material_id;