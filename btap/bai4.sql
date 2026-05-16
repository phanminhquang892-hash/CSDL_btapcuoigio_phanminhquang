/*
Bài làm: Thiết kế mô hình ER cho hệ thống quản lý cửa hàng trực tuyến 🛒
1. Xác định các thực thể và thuộc tính
Thực thể Customer

Thuộc tính:

CustomerID (Khóa chính)
CustomerName
Address
Email
Thực thể Order

Thuộc tính:

OrderID (Khóa chính)
OrderDate
TotalAmount
CustomerID (Khóa ngoại)
Thực thể Product

Thuộc tính:

ProductID (Khóa chính)
ProductName
Price
Thực thể trung gian OrderDetail

(Dùng để thể hiện quan hệ nhiều - nhiều giữa Order và Product)

Thuộc tính:

OrderID (Khóa ngoại)
ProductID (Khóa ngoại)
Quantity
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Customer và Order
Một khách hàng có thể đặt nhiều đơn hàng.
Một đơn hàng chỉ thuộc về một khách hàng.

 Loại quan hệ: Một - nhiều (1:N)

Quan hệ giữa Order và Product
Một đơn hàng có thể chứa nhiều sản phẩm.
Một sản phẩm có thể xuất hiện trong nhiều đơn hàng.

 Loại quan hệ: Nhiều - nhiều (N:N)

 Quan hệ này được triển khai thông qua bảng trung gian OrderDetail.
*/