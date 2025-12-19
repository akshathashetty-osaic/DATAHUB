
{{ config(materialized='table') }}

SELECT
    ACCOUNT_ID,
    DELIVERY_METHOD,
    COUNT(*) AS TOTAL_SETTINGS,
    MAX(UPDATED_AT) AS LAST_UPDATED
FROM {{ ref('stg_app_account_delivery_settings') }}
GROUP BY ACCOUNT_ID, DELIVERY_METHOD;
