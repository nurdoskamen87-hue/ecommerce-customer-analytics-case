ALTER TABLE customers ADD CONSTRAINT chk_customer_gender CHECK(gender IS NULL OR gender IN('Male','Female','Other'));
ALTER TABLE customer_addresses ADD CONSTRAINT uq_customer_address UNIQUE(customer_id,street,city);
ALTER TABLE coupons ADD CONSTRAINT chk_coupon_dates CHECK(valid_to>=valid_from);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_payments_status ON payments(payment_status);
