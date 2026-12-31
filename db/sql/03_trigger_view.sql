SET DEFINE OFF
SET SQLBLANKLINES ON
WHENEVER SQLERROR EXIT SQL.SQLCODE

CREATE OR REPLACE TRIGGER trg_point_transaction_lock
BEFORE UPDATE OR DELETE ON point_transaction
BEGIN
  RAISE_APPLICATION_ERROR(-20010, 'Hareket kayıtları değiştirilemez ve silinemez');
END;
/
SHOW ERRORS

CREATE OR REPLACE VIEW v_account_summary AS
SELECT c.customer_id,
       c.customer_no,
       a.tier,
       a.balance,
       NVL(SUM(l.remaining_points), 0) AS available_balance,
       NVL(SUM(CASE WHEN l.expires_at < TRUNC(SYSDATE) + 31
                    THEN l.remaining_points END), 0) AS expiring_30d
FROM   customer c
JOIN   loyalty_account a ON a.customer_id = c.customer_id
LEFT JOIN point_lot l    ON l.account_id = a.account_id
                        AND l.expires_at >= SYSDATE
                        AND l.remaining_points > 0
GROUP BY c.customer_id, c.customer_no, a.tier, a.balance;