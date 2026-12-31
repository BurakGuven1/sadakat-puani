SET DEFINE OFF
SET SQLBLANKLINES ON
WHENEVER SQLERROR EXIT SQL.SQLCODE

INSERT INTO tier_rule (tier, min_points, multiplier) VALUES ('BRONZE', 0, 1);
INSERT INTO tier_rule (tier, min_points, multiplier) VALUES ('SILVER', 2000, 1.25);
INSERT INTO tier_rule (tier, min_points, multiplier) VALUES ('GOLD', 5000, 1.5);

INSERT INTO earn_rule (rule_code, description, calc_type, points, amount_unit)
VALUES ('INVOICE_PAID', 'Fatura ödendi', 'PER_AMOUNT', 1, 10);
INSERT INTO earn_rule (rule_code, description, calc_type, points)
VALUES ('ON_TIME_PAYMENT', 'Fatura zamanında ödendi', 'FIXED', 50);
INSERT INTO earn_rule (rule_code, description, calc_type, points)
VALUES ('AUTOPAY_ENABLED', 'Otomatik ödeme talimatı verildi', 'FIXED', 250);
INSERT INTO earn_rule (rule_code, description, calc_type, points)
VALUES ('COMMITMENT_RENEWAL', '24 aylık taahhüt yenilendi', 'FIXED', 1000);

INSERT INTO reward (reward_code, reward_name, point_cost) VALUES ('SPEED_BOOST_7D', '7 gün hız artışı', 300);
INSERT INTO reward (reward_code, reward_name, point_cost) VALUES ('STATIC_IP_1M', '1 ay sabit IP', 400);
INSERT INTO reward (reward_code, reward_name, point_cost) VALUES ('INVOICE_DISCOUNT_50', '50 TL fatura indirimi', 500);
INSERT INTO reward (reward_code, reward_name, point_cost) VALUES ('MODEM_WIFI6', 'Wi-Fi 6 modem', 2500);

INSERT INTO customer (customer_no, first_name, last_name) VALUES ('C1001', 'Ayşe', 'Yılmaz');
INSERT INTO customer (customer_no, first_name, last_name) VALUES ('C1002', 'Mehmet', 'Kaya');
INSERT INTO customer (customer_no, first_name, last_name) VALUES ('C1003', 'Zeynep', 'Şahin');
INSERT INTO customer (customer_no, first_name, last_name, status) VALUES ('C1004', 'Ali', 'Çelik', 'INACTIVE');

INSERT INTO loyalty_account (customer_id) SELECT customer_id FROM customer;

COMMIT;