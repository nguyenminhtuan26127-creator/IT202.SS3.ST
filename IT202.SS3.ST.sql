USE demo_db;

CREATE TABLE CART_ITEMS (
	CartItemID INT PRIMARY KEY AUTO_INCREMENT,
	UserID INT,
	ProductID INT,
	Quantity INT,
	AddedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- DROP TABLE IF EXISTS CART_ITEMS;

/*
Thiết kế luồng xử lý "Bẫy dữ liệu" (Edge Cases):
	Case 1: Quantity âm (ví dụ -5)
		Không cho phép
		Cách xử lý trong DML:
		Khi UPDATE: chặn bằng điều kiện
		Khi INSERT: chỉ cho phép > 0
		Quantity > 0
		Nếu user nhập:
		Quantity <= 0 → không thực hiện (hoặc có thể chuyển sang DELETE)
	Case 2: Add trùng sản phẩm
		Không được INSERT dòng mới
		Phải UPDATE tăng số lượng
		Logic chuẩn:
		Nếu sản phẩm đã có → UPDATE Quantity = Quantity + ?
		Nếu chưa có → INSERT
*/

UPDATE CART_ITEMS
SET Quantity = Quantity + 1
WHERE UserID = 1
	AND ProductID = 101;
  
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
SELECT 1, 101, 1
WHERE NOT EXISTS (
    SELECT 1 FROM CART_ITEMS
    WHERE UserID = 1 AND ProductID = 101
);

SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;

UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1
  AND ProductID = 101;

DELETE FROM CART_ITEMS
WHERE UserID = 1
  AND ProductID = 101
    