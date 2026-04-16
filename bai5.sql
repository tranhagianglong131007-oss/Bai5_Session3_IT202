/*
1. khách hàng cố tình nhập số âm : ta cho thêm điều kiện CHECK
2. Khách hàng bấm "Add to cart" đúng mặt hàng đã có sẵn trong giỏ : sử dụng rằng buộc UNIQUE

*/
CREATE DATABASE Bt05;
USE Bt05;


CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    ProductID INT,
    Quantity INT CHECK (Quantity > 0),
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(UserID, ProductID)
);

INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1,50,1);

SELECT ProductID, Quantity 
FROM CART_ITEMS 
WHERE UserID = 1;

UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1 
AND ProductID = 50 ;
  
DELETE FROM CART_ITEMS
WHERE UserID = 1 
AND ProductID = 50;