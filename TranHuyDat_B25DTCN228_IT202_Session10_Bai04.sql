CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

-- 2 index đơn thì khi mà chạy index sẽ phải chạy cái đầu tiên trước sau đó lại chạy cái thứ 2. Rất tốn memory và CPU vì nó phải tạo ra 2 tập kết quả
-- composite index thì khác nó sẽ chạy cái đầu tiên là gồm những drug_name và sau đó là sắp xếp theo expiry_date và khi mà sử dụng thì scan cực kì nhanh và hiệu quả

-- Khi mà dùng %keyword% thì sẽ không có điểm bắt đầu mà nếu không có điểm bắt đầu thì index sẽ bị vô hiệu hóa
-- vì nó không biết bắt đầu từ đâu 
-- Chính vì thế mà để cấu trúc lại like chỉ cần sửa lại là 'keyword%', nó sẽ có điểm bắt đầu và keyword biết khoanh vùng và chạy từ đầu 
-- CÒn dùng fulltext index thì cách viết sẽ phức tạp hơn 1 chút nhưng mà hiệu quả thì có lẽ là tốt hơn tùy trường hợp