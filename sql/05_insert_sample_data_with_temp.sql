UPDATE polymer_compound_basic
SET compounding_temperature =
    CASE
        WHEN material_id = 'M001' THEN 200
        WHEN material_id = 'M002' THEN 240
        WHEN material_id = 'M003' THEN 250
        WHEN material_id = 'M004' THEN 240
    END
WHERE material_id IN ('M001', 'M002', 'M003', 'M004');