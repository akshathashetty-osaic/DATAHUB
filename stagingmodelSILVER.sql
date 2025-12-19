
{{ config(materialized='view') }}

SELECT
    ACCOUNT_ID,
    DELIVERY_METHOD,
    STATUS,
    CREATED_AT,
    UPDATED_AT
FROM {{ source('bronze', 'APP_ACCOUNTEDELIVERYSETTINGS') }}
WHERE STATUS IS NOT NULL;
