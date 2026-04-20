-- nếu nhập min_trust_score = -10 thì sẽ không đúng logic bởi ví dụ 0 cũng lớn hơn 10
-- bởi vậy tất cả đều đúng vậy nên hệ thống sẽ lấy cả các tài xế không đủ chất lượng

-- đoạn logic nên dùng ở đạn backend
-- if min_trust_score < 80 then
-- 	set = 80

-- sửa code

select driver_id, driver_name, status, trust_score, distance_km
from Drivers 
where status = 'AVAILABLE' and trust_score > 80
order by distance_km asc, trust_score desc;

