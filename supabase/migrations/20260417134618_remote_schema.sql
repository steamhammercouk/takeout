set check_function_bodies = off;

CREATE OR REPLACE FUNCTION public.create_order()
 RETURNS integer
 LANGUAGE plpgsql
AS $function$DECLARE
  order_total NUMERIC;
  new_order_id INTEGER;
  basket_count INTEGER;
BEGIN
  -- Create order
  INSERT INTO "order" (customer_id, order_date, status)
  VALUES (auth.uid(), NOW(), 'New')
  RETURNING order_id INTO new_order_id;

  -- Insert all line items and capture row count
  INSERT INTO order_line_item (order_id, product_id, quantity, unit_price, subtotal)
  SELECT
    new_order_id,
    b.product_id,
    b.quantity,
    p.price,
    b.quantity * p.price
  FROM basket b
  INNER JOIN product p ON b.product_id = p.product_id
  WHERE b.customer_id = auth.uid();

  GET DIAGNOSTICS basket_count = ROW_COUNT;

  IF basket_count = 0 THEN
    RAISE EXCEPTION 'Basket is empty for user %', auth.uid()
      USING ERRCODE = 'P0001';
  END IF;

  -- Calculate total from what was just inserted (single source of truth)
  SELECT SUM(subtotal)
  INTO order_total
  FROM order_line_item
  WHERE order_id = new_order_id;

  -- Update order total
  UPDATE "order"
  SET total_amount = order_total
  WHERE order_id = new_order_id;

  -- Clear basket
  DELETE FROM basket
  WHERE customer_id = auth.uid();

  RETURN new_order_id;

EXCEPTION
  WHEN OTHERS THEN
    RAISE EXCEPTION 'checkout_failed: % (user: %)', SQLERRM, auth.uid()
      USING ERRCODE = SQLSTATE;
END;$function$
;


