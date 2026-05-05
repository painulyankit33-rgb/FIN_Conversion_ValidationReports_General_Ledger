select
null "Run Name",
'NEW' "Status",
TO_CHAR(GBB.LEDGER_ID) "Ledger Id",
GBB.BUDGET_NAME "Budget Name",
GBB.PERIOD_NAME "Period",
GBB.CURRENCY_CODE "Currency",
GBB.SEGMENT1 "Segment1",
GBB.SEGMENT2 "Segment2",
GBB.SEGMENT3 "Segment3",
GBB.SEGMENT4 "Segment4",
GBB.SEGMENT5 "Segment5",
GBB.SEGMENT6 "Segment6",
GBB.SEGMENT7 "Segment7",
GBB.SEGMENT8 "Segment8",
GBB.SEGMENT9 "Segment9",
GBB.SEGMENT10 "Segment10",
GBB.SEGMENT11 "Segment11",
GBB.SEGMENT12 "Segment12",
GBB.SEGMENT13 "Segment13",
GBB.SEGMENT14 "Segment14",
GBB.SEGMENT15 "Segment15",
GBB.SEGMENT16 "Segment16",
GBB.SEGMENT17 "Segment17",
GBB.SEGMENT18 "Segment18",
GBB.SEGMENT19 "Segment19",
GBB.SEGMENT20 "Segment20",
GBB.SEGMENT21 "Segment21",
GBB.SEGMENT22 "Segment22",
GBB.SEGMENT23 "Segment23",
GBB.SEGMENT24 "Segment24",
GBB.SEGMENT25 "Segment25",
GBB.SEGMENT26 "Segment26",
GBB.SEGMENT27 "Segment27",
GBB.SEGMENT28 "Segment28",
GBB.SEGMENT29 "Segment29",
GBB.SEGMENT30 "Segment30",
GBB.PERIOD_NET_DR-PERIOD_NET_CR "Budget Amount",
GL.NAME "Ledger Name",
'End of Line' "End of CSV",
TRUNC(FROM_TZ(to_timestamp(GBB.LAST_UPDATE_DATE), DBTIMEZONE) at time zone 'America/Los_Angeles') LAST_UPDATE_DATE,
GBB.LAST_UPDATED_BY
from
GL_BUDGET_BALANCES GBB,
GL_LEDGERS GL
where GBB.LEDGER_ID = GL.LEDGER_ID
and gbb.currency_type = 'T'
AND       TRUNC(FROM_TZ(to_timestamp(GBB.LAST_UPDATE_DATE), DBTIMEZONE) at time zone 'America/Los_Angeles') 
= nvl(:p_upddate,TRUNC(FROM_TZ(to_timestamp(GBB.LAST_UPDATE_DATE), DBTIMEZONE) at time zone 'America/Los_Angeles'))
and       GBB.last_updated_by = nvl(:p_updby, GBB.last_updated_by)
and GBB.SEGMENT1 = nvl(:p_segment1,GBB.SEGMENT1)
and GL.NAME = nvl(:p_ledger, GL.NAME)
AND GBB.PERIOD_NAME = nvl(:p_period, GBB.PERIOD_NAME)
and GBB.CURRENCY_CODE = nvl(:p_currency, GBB.CURRENCY_CODE)