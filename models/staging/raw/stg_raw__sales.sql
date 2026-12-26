with 

source as (

    select * from {{ source('raw', 'sales') }}

),

renamed as (

    select
        date_date,
        orders_id,
        pdt_id,
        revenue,
        revenue * 100 as revenue_mult,
        quantity

    from source

)

select * from renamed