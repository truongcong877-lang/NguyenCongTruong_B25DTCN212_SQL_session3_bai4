create database b4;
use b4;

create table orders(
   OrderID int primary key auto_increment,
   CustomerName varchar(100),
   OrderDate datetime,
   TotalAmount decimal(18, 2),
   `Status` varchar(20),
   IsDeleted bit default 0
);

create table orders_history(
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20)
);

insert into orders (CustomerName, OrderDate, TotalAmount, `Status`)
values 
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

insert into orders_history (OrderID, CustomerName, OrderDate, TotalAmount, `Status`)
select OrderID, CustomerName, OrderDate, TotalAmount, `Status`
from orders where `Status` = 'Canceled';

delete from orders 
where `Status` = 'Canceled';

select * from orders where `Status` = 'Completed';
