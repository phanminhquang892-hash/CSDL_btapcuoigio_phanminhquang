/*
1. Xác định các thực thể và thuộc tính
Thực thể Project

Dùng để lưu thông tin dự án.

Thuộc tính:

ProjectID (Khóa chính)
ProjectName
StartDate
EndDate
Budget
Thực thể Employee

Dùng để lưu thông tin nhân viên.

Thuộc tính:

EmployeeID (Khóa chính)
EmployeeName
Position
Thực thể Assignment

Bảng liên kết giữa Employee và Project.

Thuộc tính:

AssignmentID (Khóa chính)
EmployeeID (Khóa ngoại)
ProjectID (Khóa ngoại)
StartDate
EndDate
Thực thể Task

Dùng để lưu thông tin nhiệm vụ trong dự án.

Thuộc tính:

TaskID (Khóa chính)
TaskName
ProjectID (Khóa ngoại)
StartDate
EndDate
Status
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Project và Employee
Một dự án có thể có nhiều nhân viên tham gia.
Một nhân viên có thể tham gia nhiều dự án.

Loại quan hệ: Nhiều - nhiều (N:N)

Quan hệ này được triển khai thông qua bảng Assignment.

Quan hệ giữa Project và Task
Một dự án có thể có nhiều nhiệm vụ.
Một nhiệm vụ chỉ thuộc về một dự án.

Loại quan hệ: Một - nhiều (1:N)
*/