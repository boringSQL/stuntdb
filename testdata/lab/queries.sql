-- the lab's application queries with the values its fixtures use, one plan each.
-- plans.sh records these from the lab itself and checks them through `up`.
-- EXPLAIN only: the lab's data is never read.

\echo == s01_customer_summary
explain (format text)
select c.id, c.email, count(o.id) as orders
  from customers c left join orders o on o.customer_id = c.id
 where c.tenant_id = 1
 group by c.id, c.email
 order by c.id
 limit 50;

\echo == s02_unused_coupons
explain (format text)
select k.code from coupons k
 where not exists (select 1 from orders o where o.coupon_code = k.code)
 order by k.code;

\echo == s03_orders_by_day
explain (format text)
select id, total from orders
 where tenant_id = 1
   and created_at >= '2025-04-01'::date and created_at < '2025-04-01'::date + 1
 order by id;

\echo == s04_latest_orders
explain (format text)
select id, status, total from orders
 where tenant_id = 1
 order by created_at desc, id desc
 limit 20;

\echo == s05_orders_with_sku
explain (format text)
select o.id, o.total from orders o
 where o.tenant_id = 1
   and exists (select 1 from order_items i where i.order_id = o.id and i.sku = 'SKU1')
 order by o.id;

\echo == s06_customer_orders
explain (format text)
select id, status, total from orders
 where customer_id = 32
 order by id;

\echo == s07_fraud_queue
explain (format text)
select id, tenant_id, total from orders
 where status = 'fraud_review'
 order by id;

\echo == s08_orders_by_status
explain (format text)
select id, total from orders
 where status = 'delivered' and tenant_id = 1
 order by id;

\echo == s09_tenant_customer_items
explain (format text)
select c.id, sum(i.qty * i.price) as spend
  from customers c
  join orders o on o.customer_id = c.id and o.tenant_id = c.tenant_id
  join order_items i on i.order_id = o.id
 where c.tenant_id = 1 and o.created_at >= '2025-06-01'::date
 group by c.id
 order by spend desc, c.id
 limit 10;

\echo == s10_order_count
explain (format text)
select count(*) from orders where tenant_id = 1;
