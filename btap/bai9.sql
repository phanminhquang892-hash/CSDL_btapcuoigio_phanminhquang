/* 
[Xuất sắc] Phân tích dữ liệu và tối ưu hóa

1. Tìm top 3 cửa hàng có doanh thu cao nhất trong quý hiện tại
2. Tính mức độ đóng góp của từng sản phẩm vào tổng doanh thu của cửa hàng có ID = 5 trong năm ngoái
3. Tìm khách hàng có số lượng đơn hàng và tổng chi tiêu cao nhất trong năm 2024
4. Tối ưu hóa truy vấn bằng INDEX
*/

-- 1. top 3 cửa hàng có doanh thu cao nhất trong quý hiện tại

select top 3
    st.StoreName,
    sum(s.TotalAmount) as TotalRevenue
from Sales s
join Stores st
    on s.StoreID = st.StoreID
where datepart(quarter, s.SaleDate) = datepart(quarter, getdate())
    and year(s.SaleDate) = year(getdate())
group by st.StoreName
order by TotalRevenue desc;


-- 2. tính mức độ đóng góp của từng sản phẩm vào tổng doanh thu của cửa hàng có ID = 5 trong năm ngoái

select
    sd.ProductID,
    p.ProductName,
    sum(sd.Quantity * sd.UnitPrice) as ProductRevenue,
    round(
        (
            sum(sd.Quantity * sd.UnitPrice) * 100.0 /
            (
                select sum(sd2.Quantity * sd2.UnitPrice)
                from SalesDetails sd2
                join Sales s2
                    on sd2.SaleID = s2.SaleID
                where s2.StoreID = 5
                    and year(s2.SaleDate) = year(getdate()) - 1
            )
        ),
        2
    ) as ContributionPercent
from SalesDetails sd
join Sales s
    on sd.SaleID = s.SaleID
join Products p
    on sd.ProductID = p.ProductID
where s.StoreID = 5
    and year(s.SaleDate) = year(getdate()) - 1
group by sd.ProductID, p.ProductName
order by ContributionPercent desc;


-- 3. tìm khách hàng có số lượng đơn hàng và tổng chi tiêu cao nhất trong năm 2024

select
    c.CustomerID,
    c.CustomerName,
    count(s.SaleID) as TotalOrders,
    sum(s.TotalAmount) as TotalSpending
from Customers c
join Sales s
    on c.CustomerID = s.CustomerID
where year(s.SaleDate) = 2024
group by c.CustomerID, c.CustomerName
having sum(s.TotalAmount) > 10000
order by TotalSpending desc;


-- 4. tối ưu hóa truy vấn bằng index

create index idx_sales_saledate
on Sales(SaleDate);

create index idx_sales_storeid
on Sales(StoreID);

create index idx_sales_customerid
on Sales(CustomerID);

create index idx_salesdetails_saleid
on SalesDetails(SaleID);

create index idx_salesdetails_productid
on SalesDetails(ProductID);

create index idx_products_productid
on Products(ProductID);


-- 5. gợi ý tối ưu hiệu suất truy vấn

/*
- hạn chế dùng hàm year() trong where vì làm giảm hiệu quả của index

ví dụ không nên:
where year(SaleDate) = 2024

nên dùng:
where SaleDate >= '2024-01-01'
and SaleDate < '2025-01-01'

- chỉ select các cột cần thiết thay vì dùng select *

- sử dụng execution plan để kiểm tra hiệu suất truy vấn

- tạo index cho các cột thường xuyên join hoặc where

- có thể partition dữ liệu theo năm hoặc quý nếu dữ liệu lớn
*/