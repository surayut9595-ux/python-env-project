SELECT
    shipper_id,
    shipper_company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region
FROM {{ ref('stg_shippers') }}
