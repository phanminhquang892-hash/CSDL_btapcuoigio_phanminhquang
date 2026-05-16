/*
1. Xác định các thực thể và thuộc tính
Thực thể Student

Thuộc tính:

StudentID (Khóa chính)
StudentName
DateOfBirth
Thực thể Course

Thuộc tính:

CourseID (Khóa chính)
CourseName
Price
Thực thể Enrollment

Thuộc tính:

StudentID (Khóa ngoại)
CourseID (Khóa ngoại)
EnrollmentDate

Bảng Enrollment dùng để lưu thông tin đăng ký học của sinh viên.

2. Mối quan hệ giữa các thực thể
Quan hệ giữa Student và Course
Một sinh viên có thể đăng ký nhiều khóa học.
Một khóa học có thể có nhiều sinh viên đăng ký.

 Đây là quan hệ nhiều - nhiều (N:N).

Để biểu diễn quan hệ này trong cơ sở dữ liệu, sử dụng bảng trung gian Enrollment.
*/