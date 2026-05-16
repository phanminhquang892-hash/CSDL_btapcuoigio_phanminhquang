/*
1. Xác định các thực thể và thuộc tính
Thực thể Guest

Dùng để lưu thông tin khách hàng.

Thuộc tính:

GuestID (Khóa chính)
GuestName
Address
Email
Thực thể Room

Dùng để lưu thông tin phòng khách sạn.

Thuộc tính:

RoomID (Khóa chính)
RoomType
PricePerNight
Thực thể Reservation

Dùng để lưu thông tin đặt phòng.

Thuộc tính:

ReservationID (Khóa chính)
GuestID (Khóa ngoại)
RoomID (Khóa ngoại)
StartDate
EndDate
Thực thể Service

Dùng để lưu thông tin dịch vụ khách sạn.

Thuộc tính:

ServiceID (Khóa chính)
ServiceName
ServicePrice
Thực thể ServiceUsage

Bảng liên kết giữa Reservation và Service.

Thuộc tính:

ServiceUsageID (Khóa chính)
ReservationID (Khóa ngoại)
ServiceID (Khóa ngoại)
UsageDate
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Guest và Reservation
Một khách hàng có thể đặt nhiều phòng.
Một phiếu đặt phòng chỉ thuộc về một khách hàng.

Loại quan hệ: Một - nhiều (1:N)

Quan hệ giữa Room và Reservation
Một phòng có thể được đặt nhiều lần vào các thời điểm khác nhau.
Một phiếu đặt phòng chỉ thuộc về một phòng.

Loại quan hệ: Một - nhiều (1:N)

Quan hệ giữa Reservation và Service
Một lần đặt phòng có thể sử dụng nhiều dịch vụ.
Một dịch vụ có thể được sử dụng trong nhiều lần đặt phòng khác nhau.

Loại quan hệ: Nhiều - nhiều (N:N)

Quan hệ này được triển khai thông qua bảng ServiceUsage.
*/