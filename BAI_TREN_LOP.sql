use demoss2 ;
 	
-- Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- Câu 1
select *
from categories c
inner join posts p
on p.cat_id = c.category_id ;

-- câu 2
select *
from categories c
right join posts p
on p.cat_id = c.category_id ;

-- câu 3 
select *
from categories c
left join posts p
on p.cat_id = c.category_id ;

-- câu 4
select *
from categories c
right join posts p
on p.cat_id = c.category_id 
where cat_id is null;

select *
from posts p
left join categories c
on p.cat_id = c.category_id 
where c.category_id is null; 	

-- câu 5
select *
from categories c
left join posts p
on p.cat_id = c.category_id 
where title is null;

select *
from categories c
left join posts p 
on p.cat_id = c.category_id 
where p.cat_id is null;

-- câu 6
select c.category_id , c.name ,count(p.cat_id) as so_luong
FROM categories c
LEFT JOIN posts p
ON p.cat_id = c.category_id 
group by c.category_id;

-- Câu 7: Lấy ra danh sách các bài viết kèm tên danh mục, nhưng chỉ lọc ra những bài viết thuộc về các danh mục có tên chứa chữ "Công nghệ".
select * 
from posts p
left join categories c 
ON p.cat_id = c.category_id 
where p.cat_id = 1;

-- Câu 8: Hiển thị danh sách gồm: Tên danh mục và Tiêu đề bài viết. Kết quả phải bao gồm cả những bài viết chưa có danh mục và những danh mục chưa có bài viết (Sử dụng phép gộp kết quả).
select * 
from posts p
left join categories c 
ON p.cat_id = c.category_id 
where p.cat_id is null

UNION ALL

select * 
from posts p
right join categories c 
ON p.cat_id = c.category_id 
where p.cat_id is null;	

-- Câu 9: Tìm danh mục có số lượng bài viết nhiều nhất. Hiển thị: Tên danh mục và Tổng số bài.
SELECT c.category_id , c.name , count(p.cat_id) as tong_so_bai 
from posts p 
right join categories c 
ON p.cat_id = c.category_id 
GROUP BY c.category_id 
ORDER BY tong_so_bai DESC
LIMIT 1;

-- Câu 10: Hiển thị danh sách các bài viết kèm tên danh mục, sắp xếp thứ tự theo Tên danh mục từ A-Z. Nếu trùng tên danh mục thì sắp xếp theo Ngày đăng giảm dần.
SELECT p.title, c.name
FROM posts p
LEFT JOIN categories c 
ON p.cat_id = c.category_id 
ORDER BY c.name ASC, p.post_id DESC;


