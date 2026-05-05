SELECT 
	-- FVS.VALUE_SET_CODE AS "Value Set Code",
    gsvh.tree_code                                                                                     AS "Tree Code",
    ftvl.tree_version_name                                                                             AS "Tree Version Name",
    to_char(fdtv.effective_start_date, 'YYYY/MM/DD')                                                   AS "Tree Version Start Date",
    to_char(fdtv.effective_end_date, 'YYYY/MM/DD')                                                     AS "Tree Version End Date",
	--DEP0_PK1_VALUE AS "Parent30",
    decode(dep0_pk1_value, dep1_pk1_value, '', dep1_pk1_value)                                         AS "Parent30",
    decode(dep1_pk1_value, dep2_pk1_value, '', dep1_pk1_value)                                         AS "Parent29",
    decode(dep2_pk1_value, dep3_pk1_value, '', dep2_pk1_value)                                         AS "Parent28",
    decode(dep3_pk1_value, dep4_pk1_value, '', dep3_pk1_value)                                         AS "Parent27",
    decode(dep4_pk1_value, dep5_pk1_value, '', dep4_pk1_value)                                         AS "Parent26",
    decode(dep5_pk1_value, dep6_pk1_value, '', dep5_pk1_value)                                         AS "Parent25",
    decode(dep6_pk1_value, dep7_pk1_value, '', dep6_pk1_value)                                         AS "Parent24",
    decode(dep7_pk1_value, dep8_pk1_value, '', dep7_pk1_value)                                         AS "Parent23",
    decode(dep8_pk1_value, dep9_pk1_value, '', dep8_pk1_value)                                         AS "Parent22",
    decode(dep9_pk1_value, dep10_pk1_value, '', dep9_pk1_value)                                        AS "Parent21",
    decode(dep10_pk1_value, dep11_pk1_value, '', dep10_pk1_value)                                      AS "Parent20",
    decode(dep11_pk1_value, dep12_pk1_value, '', dep11_pk1_value)                                      AS "Parent19",
    decode(dep12_pk1_value, dep13_pk1_value, '', dep12_pk1_value)                                      AS "Parent18",
    decode(dep13_pk1_value, dep14_pk1_value, '', dep13_pk1_value)                                      AS "Parent17",
    decode(dep14_pk1_value, dep15_pk1_value, '', dep14_pk1_value)                                      AS "Parent16",
    decode(dep15_pk1_value, dep16_pk1_value, '', dep15_pk1_value)                                      AS "Parent15",
    decode(dep16_pk1_value, dep17_pk1_value, '', dep16_pk1_value)                                      AS "Parent14",
    decode(dep17_pk1_value, dep18_pk1_value, '', dep17_pk1_value)                                      AS "Parent13",
    decode(dep18_pk1_value, dep19_pk1_value, '', dep18_pk1_value)                                      AS "Parent12",
    decode(dep19_pk1_value, dep20_pk1_value, '', dep19_pk1_value)                                      AS "Parent11",
    decode(dep20_pk1_value, dep21_pk1_value, '', dep20_pk1_value)                                      AS "Parent10",
    decode(dep21_pk1_value, dep22_pk1_value, '', dep21_pk1_value)                                      AS "Parent9",
    decode(dep22_pk1_value, dep23_pk1_value, '', dep22_pk1_value)                                      AS "Parent8",
    decode(dep23_pk1_value, dep24_pk1_value, '', dep23_pk1_value)                                      AS "Parent7",
    decode(dep24_pk1_value, dep25_pk1_value, '', dep24_pk1_value)                                      AS "Parent6",
    decode(dep25_pk1_value, dep26_pk1_value, '', dep25_pk1_value)                                      AS "Parent5",
    decode(dep26_pk1_value, dep27_pk1_value, '', dep26_pk1_value)                                      AS "Parent4",
    decode(dep27_pk1_value, dep28_pk1_value, '', dep27_pk1_value)                                      AS "Parent3",
    decode(dep28_pk1_value, dep29_pk1_value, '', dep28_pk1_value)                                      AS "Parent2",
    decode(dep29_pk1_value, dep30_pk1_value, '', dep29_pk1_value)                                      AS "Parent1",
    dep30_pk1_value                                                                                    AS "Value",
    ''                                                                                                 AS "Label Short Name",
    trunc(from_tz(TO_TIMESTAMP(gsvh.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    gsvh.last_updated_by
FROM
         gl_seg_val_hier_cf gsvh
    INNER JOIN fnd_tree_version    fdtv ON gsvh.tree_structure_code = fdtv.tree_structure_code
                                        AND gsvh.tree_code = fdtv.tree_code
                                        AND gsvh.tree_version_id = fdtv.tree_version_id
    INNER JOIN fnd_tree_version_tl ftvl ON gsvh.tree_structure_code = ftvl.tree_structure_code
                                           AND gsvh.tree_code = ftvl.tree_code
                                           AND gsvh.tree_version_id = ftvl.tree_version_id
	-- LEFT OUTER JOIN FND_VS_VALUES_B FVB ON DEP0_PK1_VALUE = FVB.VALUE AND DEP0_PK2_VALUE = FVB.ATTRIBUTE_CATEGORY
	-- LEFT OUTER JOIN FND_VS_VALUE_SETS FVS ON FVB.VALUE_SET_ID = FVS.VALUE_SET_ID
-- WHERE TRUNC(FROM_TZ(to_timestamp(GSVH.LAST_UPDATE_DATE), DBTIMEZONE) at time zone 'America/Los_Angeles') 
-- = nvl(:p_upddate,TRUNC(FROM_TZ(to_timestamp(GSVH.LAST_UPDATE_DATE), DBTIMEZONE) at time zone 'America/Los_Angeles'))
-- and       GSVH.last_updated_by = nvl(:p_updby, GSVH.last_updated_by)