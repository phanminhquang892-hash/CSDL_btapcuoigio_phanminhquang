/*
1. Xác định thực thể và thuộc tính
Thực thể Book

Thuộc tính:

BookID (Khóa chính)
Title
PublicationYear
Price
AuthorID (Khóa ngoại)
PublisherID (Khóa ngoại)
Thực thể Author

Thuộc tính:

AuthorID (Khóa chính)
AuthorName
DateOfBirth
Nationality
Thực thể Publisher

Thuộc tính:

PublisherID (Khóa chính)
PublisherName
Address
PhoneNumber
2. Mối quan hệ giữa các thực thể
Quan hệ giữa Author và Book
Một tác giả có thể viết nhiều sách.
Một cuốn sách chỉ có một tác giả.

Loại quan hệ: Một - nhiều (1:N)

Quan hệ giữa Publisher và Book
Một nhà xuất bản có thể xuất bản nhiều sách.
Một cuốn sách chỉ thuộc một nhà xuất bản.

Loại quan hệ: Một - nhiều (1:N)


*/