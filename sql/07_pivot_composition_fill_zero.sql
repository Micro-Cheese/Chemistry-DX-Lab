SELECT
    material_id,

    COALESCE(
        MAX(CASE WHEN polymer = 'PE' THEN content END),
        0
    ) AS PE,

    COALESCE(
        MAX(CASE WHEN polymer = 'PP' THEN content END),
        0
    ) AS PP,

    COALESCE(
        MAX(CASE WHEN polymer = 'PA' THEN content END),
        0
    ) AS PA,

    COALESCE(
        MAX(CASE WHEN polymer = 'EVA' THEN content END),
        0
    ) AS EVA,

    MAX(compounding_temperature) AS compounding_temperature

FROM polymer_compound_basic
GROUP BY material_id
ORDER BY material_id;