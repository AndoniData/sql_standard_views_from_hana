SELECT
    FR.LQQRID AS "id",
    FR.LQORIG AS "origin",
    FR.LQRGNO AS "liq_cal_1",
    FR.LQFLD AS "liq_cal_2",
    FR.TABNAME AS "table",
    FR.LQRGLOW AS "from",
    FR.LQRGHIGH AS "to",
    FR.LQRGSIGN AS "Inclusive/Exclusive",
    FR.LQRGOPTION AS "liq_op_select",
    F.LQPOS AS "liq_pos",
    CAST(F.AEDAT AS DATE) AS "date",
    F.AENAME AS "user"
FROM FLQQRRG AS FR
LEFT JOIN FLQQR AS F
    ON FR.LQQRID = F.LQQRID 
    AND FR.LQORIG = F.LQORIG
ORDER BY FR.LQQRID