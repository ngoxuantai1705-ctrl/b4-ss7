-- logic: not in (1, 2, null) được hiểu là (id != 1) and (id != 2) and (id != null)
-- vấn đề: mọi phép so sánh với null đều ra kết quả unknown do đó cả biểu thức and bị kéo về unknown, khiến câu lệnh where không trả về bất kỳ kết quả nào
-- dùng not exists không bị ảnh hưởng bởi null và hiệu năng cao hơn
select * from courses c
where not exists (
    select 1 
    from enrollments e 
    where e.course_id = c.id
);