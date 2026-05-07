USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;

END //

DELIMITER ;

CALL AddInventory(10, -200);

SELECT 
    *
FROM
    Inventory
WHERE
    item_id = 10;

DROP PROCEDURE AddInventory;
DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //
DELIMITER ;
CALL AddInventory(10, -200);

SELECT * FROM Inventory
WHERE item_id = 10;
CALL AddInventory(10, 100);

SELECT * FROM Inventory
WHERE item_id = 10;

-- Giải thích:
-- Vì procedure cũ dùng:
-- stock_quantity = stock_quantity + p_quantity
-- nên nếu p_quantity là số âm, hệ thống sẽ cộng số âm => thực chất là trừ kho,
-- làm tồn kho giảm sai lệch mà không có cảnh báo.
