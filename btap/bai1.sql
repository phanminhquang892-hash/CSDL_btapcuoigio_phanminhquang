-- chọn tất cả các cột từ bảng Books
select * 
from Books;

-- chọn tên sách và tác giả của những cuốn sách có giá lớn hơn 50
select Title, Author
from Books
where Price > 50;