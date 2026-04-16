-- Khách hàng nhập -5,trong trường hợp khi khách hàng thêm SP, ở UPDATE em sẽ để điều kiện Quantity > 0
-- Còn nếu khi khách hàng thêm sp mới thì em chưa nghĩ ra,vì INSERT INTO không dùng WHERE được nên em chưa làm ạ
-- Khách hàng bấm thêm 1 SP đã có trong giỏ hàng thì em sẽ tăng số lượng trong giỏ,em dùng UPDATE để thay đổi lai giá trị của số lượng sản phẩm đó trong giỏ


-- Thêm sản phẩm vào giỏ
INSERT INTO CART_ITEMS (UserId, ProductId, Quantity)
VALUE(1, PO1, 1);

-- Xem danh sách sản phẩm trong giỏ hàng 
SELECT ProductId, Quantity, AddedDate 
FROM CART_ITEMS
WHERE UserId = '1';

-- Đổi số lượng sản phẩm từ 1 lên 5 
UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserId = '1'
	  AND ProductId = 'P01';

-- Xóa sản phẩm 
DELETE FROM CART_ITEMS
WHERE UserId = '1'
	  AND ProductId = 'P01';
   
      


