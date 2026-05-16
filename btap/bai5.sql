/*
1. Xác định các thực thể và thuộc tính
Thực thể Customer

Dùng để lưu thông tin khách hàng thuê xe.

Thuộc tính:

CustomerID (Khóa chính)
CustomerName
Address
PhoneNumber
Thực thể Car

Dùng để lưu thông tin xe ô tô.

Thuộc tính:

CarID (Khóa chính)
CarName
CarType
DailyRentalPrice
Thực thể Rental

Dùng để lưu thông tin thuê xe.

Thuộc tính:

RentalID (Khóa chính)
CustomerID (Khóa ngoại)
CarID (Khóa ngoại)
StartDate
EndDate
TotalAmount
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Customer và Rental
Một khách hàng có thể thuê nhiều xe.
Một phiếu thuê chỉ thuộc về một khách hàng.

Loại quan hệ: Một - nhiều (1:N)

Quan hệ giữa Car và Rental
Một xe có thể được thuê nhiều lần bởi nhiều khách hàng khác nhau.
Một phiếu thuê chỉ thuê một xe.

Loại quan hệ: Một - nhiều (1:N)
*/