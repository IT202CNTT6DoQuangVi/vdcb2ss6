SELECT r.hotel_id, r.room_name, r.price_per_night
FROM Rooms r
WHERE r.price_per_night = (
    SELECT MIN(price_per_night)
    FROM Rooms
    WHERE hotel_id = r.hotel_id
);

-- lỗi: vì room_name không nằm trong GROUP BY và không dùng hàm tổng hợp
-- trong chế độ only full group by mọi cột trong SELECT phải thuộc GROUP BY hoặc là kết quả của hàm tổng hợp