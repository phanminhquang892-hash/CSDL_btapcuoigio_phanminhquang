/*
1. Xác định các thực thể và thuộc tính
Thực thể Event

Dùng để lưu thông tin sự kiện.

Thuộc tính:

EventID (Khóa chính)
EventName
EventDate
Location
Budget
Thực thể Attendee

Dùng để lưu thông tin khách mời.

Thuộc tính:

AttendeeID (Khóa chính)
AttendeeName
Email
Thực thể Sponsor

Dùng để lưu thông tin nhà tài trợ.

Thuộc tính:

SponsorID (Khóa chính)
SponsorName
SponsorAmount
Thực thể liên kết EventAttendee

Dùng để quản lý mối quan hệ nhiều - nhiều giữa Event và Attendee.

Thuộc tính:

EventID (Khóa ngoại)
AttendeeID (Khóa ngoại)
RegistrationDate
Thực thể liên kết EventSponsor

Dùng để quản lý mối quan hệ nhiều - nhiều giữa Event và Sponsor.

Thuộc tính:

EventID (Khóa ngoại)
SponsorID (Khóa ngoại)
SponsoredAmount
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Event và Attendee
Một sự kiện có thể có nhiều khách mời tham dự.
Một khách mời có thể tham dự nhiều sự kiện.

Loại quan hệ: Nhiều - nhiều (N:N)

Quan hệ này được triển khai thông qua bảng EventAttendee.

Quan hệ giữa Event và Sponsor
Một sự kiện có thể có nhiều nhà tài trợ.
Một nhà tài trợ có thể tài trợ cho nhiều sự kiện.

Loại quan hệ: Nhiều - nhiều (N:N)

Quan hệ này được triển khai thông qua bảng EventSponsor.
*/