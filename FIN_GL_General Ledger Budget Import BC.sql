SELECT
    bdh.source_application                                                                            AS "Source Budget Type",
    bdh.source_budget                                                                                 AS "Source Budget Name",
    bdh.data_set                                                                                      AS "Budget Entry Name",
    bdl.line_number                                                                                   AS "Line Number",
    bda.amount                                                                                        AS "Amount",
    bdl.currency_code                                                                                 AS "Currency Code",
    bda.period_name                                                                                   AS "Period Name",
    bdl.uom_code                                                                                      AS "UOM Code",
    bdl.segment1                                                                                      AS "Segment1",
    bdl.segment2                                                                                      AS "Segment2",
    bdl.segment3                                                                                      AS "Segment3",
    bdl.segment4                                                                                      AS "Segment4",
    bdl.segment5                                                                                      AS "Segment5",
    bdl.segment6                                                                                      AS "Segment6",
    bdl.segment7                                                                                      AS "Segment7",
    bdl.segment8                                                                                      AS "Segment8",
    bdl.segment9                                                                                      AS "Segment9",
    bdl.segment10                                                                                     AS "Segment10",
    bdl.segment11                                                                                     AS "Segment11",
    bdl.segment12                                                                                     AS "Segment12",
    bdl.segment13                                                                                     AS "Segment13",
    bdl.segment14                                                                                     AS "Segment14",
    bdl.segment15                                                                                     AS "Segment15",
    bdl.segment16                                                                                     AS "Segment16",
    bdl.segment17                                                                                     AS "Segment17",
    bdl.segment18                                                                                     AS "Segment18",
    bdl.segment19                                                                                     AS "Segment19",
    bdl.segment20                                                                                     AS "Segment20",
    bdl.segment21                                                                                     AS "Segment21",
    bdl.segment22                                                                                     AS "Segment22",
    bdl.segment23                                                                                     AS "Segment23",
    bdl.segment24                                                                                     AS "Segment24",
    bdl.segment25                                                                                     AS "Segment25",
    bdl.segment26                                                                                     AS "Segment26",
    bdl.segment27                                                                                     AS "Segment27",
    bdl.segment28                                                                                     AS "Segment28",
    bdl.segment29                                                                                     AS "Segment29",
    bdl.segment30                                                                                     AS "Segment30",
    bdl.annotation_txt                                                                                AS "Comment",
    bdl.attribute_category                                                                            AS "Attribute Category",
    bdl.attribute_char1                                                                               AS "Attribute Char1",
    bdl.attribute_char2                                                                               AS "Attribute Char2",
    bdl.attribute_char3                                                                               AS "Attribute Char3",
    bdl.attribute_char4                                                                               AS "Attribute Char4",
    bdl.attribute_char5                                                                               AS "Attribute Char5",
    bdl.attribute_char6                                                                               AS "Attribute Char6",
    bdl.attribute_char7                                                                               AS "Attribute Char7",
    bdl.attribute_char8                                                                               AS "Attribute Char8",
    bdl.attribute_char9                                                                               AS "Attribute Char9",
    bdl.attribute_char10                                                                              AS "Attribute Char10",
    bdl.attribute_number1                                                                             AS "Attribute Number1",
    bdl.attribute_number2                                                                             AS "Attribute Number2",
    bdl.attribute_number3                                                                             AS "Attribute Number3",
    bdl.attribute_number4                                                                             AS "Attribute Number4",
    bdl.attribute_number5                                                                             AS "Attribute Number5",
    bdl.attribute_date1                                                                               AS "Attribute Date1",
    bdl.attribute_date2                                                                               AS "Attribute Date2",
    bdl.attribute_date3                                                                               AS "Attribute Date3",
    bdl.attribute_date4                                                                               AS "Attribute Date4",
    bdl.attribute_date5                                                                               AS "Attribute Date5",
    cb.control_level_code,
    ppab.segment1                                                                                     "Project Number",
    pptt.project_type,
    trunc(from_tz(TO_TIMESTAMP(bdh.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    bdh.last_updated_by
FROM
    xcc_budget_dist_headers bdh,
    xcc_budget_dist_lines   bdl,
    xcc_budget_dist_accts   bda,
    xcc_control_budgets     cb,
    pjf_projects_all_b      ppab,
    pjf_project_types_tl    pptt
WHERE
        bdh.header_id = bdl.header_id
    AND bdh.header_id = bda.header_id (+)
    AND bdl.line_number = bda.line_number (+)
    AND bda.control_budget_id = cb.control_budget_id (+)
    AND bdl.pjc_project_id = ppab.project_id (+)
    AND ppab.project_type_id = pptt.project_type_id (+)
    AND trunc(from_tz(TO_TIMESTAMP(bdh.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (bdh.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND bdh.last_updated_by = nvl(:p_updby, bdh.last_updated_by)
    AND ( pptt.project_type IN ( :p_proj_type )
          OR coalesce(:p_proj_type, 'ALL') = 'ALL' )
    AND ( cb.control_level_code IN ( :p_ctl_lvl )
          OR coalesce(:p_ctl_lvl, 'ALL') = 'ALL' )