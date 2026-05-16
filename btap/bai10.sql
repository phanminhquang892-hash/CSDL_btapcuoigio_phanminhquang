/*
1. Xác định các thực thể và thuộc tính
Thực thể Product

Dùng để lưu thông tin sản phẩm.

Thuộc tính:

ProductID (Khóa chính)
ProductName
ProductType
ProductPrice
Thực thể Warehouse

Dùng để lưu thông tin kho hàng.

Thuộc tính:

WarehouseID (Khóa chính)
WarehouseName
Address
Thực thể Stock

Bảng liên kết giữa Warehouse và Product.

Thuộc tính:

WarehouseID (Khóa ngoại)
ProductID (Khóa ngoại)
QuantityInStock

Dùng để theo dõi số lượng tồn kho của từng sản phẩm trong từng kho.

Thực thể Order

Dùng để lưu thông tin đơn hàng.

Thuộc tính:

OrderID (Khóa chính)
OrderDate
DeliveryDate
TotalOrderValue
Thực thể OrderDetail

Bảng liên kết giữa Order và Product.

Thuộc tính:

OrderID (Khóa ngoại)
ProductID (Khóa ngoại)
Quantity
UnitPrice

Dùng để lưu chi tiết các sản phẩm có trong đơn hàng.

2. Mối quan hệ giữa các thực thể
Quan hệ giữa Warehouse và Product
Một kho có thể chứa nhiều sản phẩm.
Một sản phẩm có thể tồn tại ở nhiều kho.

Loại quan hệ: Nhiều - nhiều (N:N)
Được triển khai thông qua bảng Stock.

Quan hệ giữa Order và Product
Một đơn hàng có thể chứa nhiều sản phẩm.
Một sản phẩm có thể xuất hiện trong nhiều đơn hàng.

Loại quan hệ: Nhiều - nhiều (N:N)
Được triển khai thông qua bảng OrderDetail.
*/