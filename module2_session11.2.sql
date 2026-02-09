CREATE SCHEMA session11_2;
USE session11_2;
CREATE TABLE accounts (
account_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR (100) NOT NULL,
balance DECIMAL (10,2) NOT NULL
);

INSERT INTO accounts (customer_name , balance)
VALUES 
('NGUYEN VAN NAM' , 500000),
('NGUYEN THAI BINH' , 300000),
('HA THI MO' , 200000),
('LO VAN B' , 700000),
('PHAM THI CO' , 600000)
DELIMITER //
CREATE PROCEDURE withdraw_money (
IN p_account_id INT ,
IN p_amount DECIMAL (10,2))
BEGIN 
DECLARE new_balance DECIMAL (10,2);
start transaction;
UPDATE accounts 
SET balance = balance - p_amount 
WHERE account_id = p_account_id;
-- kieem tra so tien ban dau gan vao bien 
SELECT balance 
INTO new_balance
FROM accounts
WHERE account_id = p_account_id;
 IF new_balance < 0 THEN
 ROLLBACK;
 SELECT CONCAT('Số dư không đủ ') AS message;
 ELSE 
 COMMIT;
SELECT CONCAT('Rút tiền thành công') AS message;
END IF;
END // 
DELIMITER ;
-- Gọi thủ tục
CALL withdraw_money(2, 500000);
-- Kiểm tra lại database (Kết quả mong đợi: Balance vẫn là 300.000)
SELECT * FROM accounts WHERE account_id = 2;

-- Gọi thủ tục
CALL withdraw_money(2, 100000);
-- Kiểm tra lại database (Kết quả mong đợi: Balance còn 200.000)
SELECT * FROM accounts WHERE account_id = 2;