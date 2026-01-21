drop database if exists test;
create database test;
use test;

-- Độc giả
create table readers (
	reader_id int primary key auto_increment,
    full_name varchar(200) not null,
    email varchar(255) not null unique,
    phone int not null,
    create_at datetime default current_timestamp
);

-- Chi tiết thẻ thành viên
create table membership_Details (
	card_number int primary key auto_increment,
    reader_id int unique,
    ranked enum('Standard', 'VIP'),
    expiry_date date not null,
    citizen_id int not null,
    foreign key (reader_id) references readers(reader_id)
);

-- Bảng Danh mục sách
create table categories (
	category_id int primary key auto_increment,
    category_name varchar(200) not null,
    description varchar(250) not null
);

-- Bảng sách
create table books (
	book_id int primary key auto_increment,
    title varchar(250) not null,
    author varchar(255) not null,
    category_id int,
    price int check(price > 0),
    stock_quantity int check(stock_quantity >= 0) ,
	foreign key (category_id) references categories(category_id)
);

-- Bảng hồ sơ mượn trả
create table loan_Records(
	loan_id int primary key auto_increment,
    reader_id int,
    book_id int,
    borrow_date date not null,
    due_date date not null,
    return_date date
);

-- Insert readers
insert into readers(full_name, email, phone, create_at)
values ('Nguyen Van A', 'anv@gmail.com', 901234567, '2022-01-15'),
		('Tran Thi B', 'btt@gmail.com', 912345678, '2022-05-20'),
        ('Le Van C', 'cle@yahoo.com', 922334455, '2023-02-10'),
		('Pham Minh D', 'dpham@hotmail.com', 933445566, '2023-11-05'),
        ('Hoang Anh E', 'ehoang@gmail.com', 944556677, '2024-01-12'),
		('Dang Tuan F', 'ftuan@hotmail.com', 933445566, '2023-12-05'),
		('Nguyen Huu G', 'gnguyen@hotmail.com', 893445566, '2024-11-07'),
		('Tran Khanh M', 'mkhanh@hotmail.com', 123445566, '2022-08-05'),
		('Dang Thi N', 'nthi@hotmail.com', 533445566, '2022-01-04'),
		('Dao Thi L', 'ldao@hotmail.com', 733445566, '2023-07-02');

-- Insert membership_Details
insert into membership_Details(reader_id, ranked, expiry_date, citizen_id)
values (1, 'Standard', '2025-01-15', 123456789),
		(2, 'VIP', '2025-05-20', 234567890),
        (3, 'Standard', '2024-02-10', 345678901),
        (4, 'VIP', '2025-11-05', 456789012),
        (5, 'Standard', '2026-01-12', 567890123),
		(6, 'VIP', '2025-11-12', 667890123),
        (7, 'Standard', '2025-08-02', 767890123),
        (8, 'Standard', '2026-12-28', 867890123),
		(9, 'VIP', '2026-10-14', 967890123),
		(10, 'VIP', '2026-09-02', 1067890123);

-- Insert Categories
insert into categories(category_name, description)
values ('IT', 'Sách về công nghệ thông tin và lập trình'),
		('Kinh Te', 'Sách kinh doanh, tài chính, khởi nghiệp'),
		('Van Hoc', 'Tiểu thuyết, truyện ngắn, thơ'),
		('Ngoai ngu', 'Sách học tiếng Anh, Nhật, Hàn'),
		('LIch su', 'Sách nghiên cứu lịch sử, văn hóa'),
		('T.anh', 'Sách ngôn ngữ t.anh'),
		('Toan', 'Sách toán, hình học'),
        ('Dia ly', 'Sách bản đồ đất nước'),
        ('Sinh hoc', 'Sách nghiên cứu môi trường vi sinh vật'),
		('Vật lý', 'Sách nghiên cứu điện tử');

-- Insert books
insert into books (title, author, category_id, price, stock_quantity)
values ('Clean Code', 'Robert C. Martin', 1,  450000, 10),
		('Dac Nhan Tam', 'Dale Carnegie', 2, 150000, 50),
        ('Harry Potter 1', 'J.K. Rowling', 3,  250000, 5),
        ('IELTS Reading', 'Cambridge', 4,  180000, 0),
        ('Dai Viet Su Ky', 'Le Van Huu', 5,  3000000, 20),
		('Tay tien', 'Quang dung', 6,  6000000, 10),
		('Hon Ba da hang thit', 'Xuan vinh', 7,  5500000, 19),
        ('Song', 'Xuan Quynh', 8,  9100000, 41),
        ('Dat nuoc', 'Khoa diem', 9,  1900000, 11),
        ('Viet Bac', 'DL', 10,  2300000, 22);

-- Insert loan_Records
insert into loan_Records(book_id, reader_id, borrow_date, due_date, return_date)
values (1, 1, '2023-11-15', '2023-11-22', '2023-11-20'),
		(2, 2, '2023-12-01', '2023-12-08', '2023-12-05'),
        (1, 3, '2024-01-10', '2024-01-17', NULL),
        (3, 4, '2023-05-20', '2023-05-27', NULL),
        (4, 1, '2024-01-18', '2024-01-25', NULL),
        (5, 5, '2024-12-11', '2025-12-08', '2025-01-05');
-- Gia hạn thêm 7 ngày
UPDATE Loan_Records SET due_date = DATE_ADD(due_date, INTERVAL 7 DAY) 
	WHERE book_id IN (SELECT book_id FROM Books WHERE category_id = (SELECT category_id FROM Categories WHERE category_name = 'Van Hoc')) AND return_date IS NULL;

--  - Xóa các hồ sơ mượn trả
DELETE FROM Loan_Records  WHERE return_date IS NOT NULL AND borrow_date < '2023-10-01';

-- Phần 2
-- Câu 1
select b.book_id, 
		b.title, 
        b.price,
        c.category_name
from books b 
join categories c on b.category_id = c.category_id
where c.category_name like 'IT' and b.price > 200000;

-- Câu 2
select reader_id, full_name, email from readers
where email like '%@gmail.com' and create_at between '2022-01-01' and '2022-12-31';

-- Câu 3
select book_id, title, author, category_id, price, stock_quantity from books
order by price desc limit 5 offset 2;

-- Phần B
-- Câu 1
select l.loan_id,
		r.full_name,
        l.borrow_date,
        l.return_date
from loan_Records l
join readers r on l.reader_id = r.reader_id
where return_date is null;

-- Câu 2
SELECT c.category_name, SUM(b.stock_quantity) AS total_stock FROM Categories c 
JOIN Books b ON c.category_id = b.category_id 
GROUP BY c.category_name HAVING total_stock > 10;
    
-- Câu 3

-- Phần 4
-- Câu 1
CREATE INDEX idx_loan_dates ON Loan_Records (borrow_date, return_date);