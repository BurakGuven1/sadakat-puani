SET DEFINE OFF
SET SQLBLANKLINES ON
WHENEVER SQLERROR EXIT SQL.SQLCODE

CREATE OR REPLACE PACKAGE pkg_loyalty AS

  PROCEDURE earn_points(
    p_customer_id  IN NUMBER,
    p_rule_code    IN VARCHAR2,
    p_external_ref IN VARCHAR2,
    p_amount       IN NUMBER,   -- yalnızca INVOICE_PAID için dolu
    o_txn_id       OUT NUMBER,
    o_points       OUT NUMBER);

  PROCEDURE redeem_points(
    p_customer_id  IN NUMBER,
    p_reward_code  IN VARCHAR2,
    p_request_id   IN VARCHAR2,
    o_txn_id       OUT NUMBER,
    o_available    OUT NUMBER);

  PROCEDURE recalculate_tier(
    p_customer_id  IN NUMBER);

  FUNCTION get_available_balance(
    p_customer_id  IN NUMBER) RETURN NUMBER;

END pkg_loyalty;
/
SHOW ERRORS