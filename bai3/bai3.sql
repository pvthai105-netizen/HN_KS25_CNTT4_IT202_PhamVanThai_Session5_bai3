create database bai2;
use bai2;

create table drivers(
	driverId int primary key auto_increment,
    trust_score int not null,
    status varchar(20),
    distance_km float(2,2) not null
);
insert into drivers (driver_name, status, trust_score, distance_km) 
values
    ('nguyễn văn an', 'AVAILABLE', 95, 1.2),
	('trần thị bình', 'AVAILABLE', 88, 1.2), 
	('lê văn cường', 'AVAILABLE', 82, 2.5),
	('phạm thị dung','AVAILABLE', 76, 1.8),
	('hoàng văn em', 'UNAVAILABLE', 91, 0.8);  

select * from drivers 
where status = 'AVAILABLE' and trust_score >= 80 
order by distance_km asc, trust_score desc ;

-- xử lý backend  nếu không phải số nguyên hoặc điểm nhỏ hơn 0 thì cho nó về mức mặc đinhj là 80
--   if (!Number.isInteger(minTrustScore) || minTrustScore < 0) {
--     minTrustScore = 80; 
--   }

