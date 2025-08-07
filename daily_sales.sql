-- the assignemtn asked for an aggregation per day and store, but then asked for a join with products
-- but that does not make sense because all of the products have been aggregated to calculate the daily revenue
-- so instead I calculated the daily revenue per store, per product so that I can join later with products
with daily as (

    select
      store_id,
      date(timestamp) as date,
      product_id
      sum(quantity * price) as daily_revenue
    from {{ ref('clean_sales') }}
    group by store_id, date, product_id

)

select
  d.store_id,
  d.date,
  d.daily_revenue,
  d.product_id,
  p.product_name,
  p.category
from daily d
left join {{ ref('clean_products') }} p
  on d.product_id = p.product_id
