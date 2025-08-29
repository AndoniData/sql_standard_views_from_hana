WITH 
-- Business Partner (Vendor/Customer)
bp AS (
    SELECT
        bp.BPARTNER      AS partner_id,
        bp.BPNAME        AS partner_name,
        bp.BPKIND        AS partner_type,   -- '1' Vendor, '2' Customer
        adr.CITY1        AS city,
        adr.COUNTRY      AS country
    FROM BUT000 bp
    LEFT JOIN ADRC adr 
        ON bp.ADDRNUMBER = adr.ADDRNUMBER
),

-- Material Master
mm AS (
    SELECT
        mat.MATNR         AS material_id,
        mat.MTART         AS material_type,
        mat.MBRSH         AS industry_sector,
        txt.MAKTX         AS material_desc,
        mar.MEINS         AS base_uom
    FROM MARA mat
    LEFT JOIN MAKT txt 
        ON mat.MATNR = txt.MATNR
    LEFT JOIN MARC mar
        ON mat.MATNR = mar.MATNR
),

-- Purchase Orders (MM → Vendor)
po AS (
    SELECT
        ebeln   AS po_number,
        ebelp   AS po_item,
        matnr   AS material_id,
        lifnr   AS vendor_id,
        menge   AS order_qty,
        netpr   AS net_price
    FROM EKPO
),

-- Sales Orders (SD → Customer)
so AS (
    SELECT
        vbeln   AS so_number,
        posnr   AS so_item,
        matnr   AS material_id,
        kunnr   AS customer_id,
        kwmeng  AS order_qty,
        netwr   AS net_value
    FROM VBAP
)

-- Final Join: BP + MM + PO + SO
SELECT
    so.so_number,
    so.so_item,
    bp.partner_name      AS customer_name,
    mm.material_desc,
    so.order_qty         AS sales_qty,
    so.net_value,
    po.po_number,
    po.order_qty         AS purchase_qty,
    po.net_price,
    bp.city,
    bp.country
FROM so
LEFT JOIN mm 
    ON so.material_id = mm.material_id
LEFT JOIN bp 
    ON so.customer_id = bp.partner_id
LEFT JOIN po 
    ON so.material_id = po.material_id;
