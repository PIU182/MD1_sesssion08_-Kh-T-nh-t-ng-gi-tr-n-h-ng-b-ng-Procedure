CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY ,
    order_id INT ,
    poduct_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC(10, 2)
);

CREATE OR REPLACE PROCEDURE calculate_order_total(order_id_input INT, OUT total NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$

BEGIN
    SELECT SUM(od.quantity * od.unit_price) INTO total
    FROM order_detail od
    WHERE od.order_id = order_id_input;
end;
$$;
DO $$
DECLARE
    v_total NUMERIC(10, 2);
BEGIN
    CALL calculate_order_total(1, v_total);
    RAISE NOTICE 'Tong tien don hang la: %', v_total;
end;
$$;