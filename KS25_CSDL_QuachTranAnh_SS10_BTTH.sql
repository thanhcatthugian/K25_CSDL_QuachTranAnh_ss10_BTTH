drop database if exists ss10btth;
create database ss10btth;
use ss10btth;

create table patients(
patient_id varchar(5) primary key,
full_name varchar(100) not null,
admission_time datetime default(now())
);

create table vital_logs(
log_id int primary key auto_increment,
patient_id varchar(5),
foreign key(patient_id)references patients(patient_id),
heart_rate int check(heart_rate>0),
blood_pressure varchar(50),
record_time datetime default(now())
);

INSERT INTO patients (patient_id, full_name, admission_time) VALUES
('P0001', 'Nguyễn Văn An', '2026-05-01 08:30:00'),
('P0002', 'Trần Thị Bình', '2026-05-01 09:15:00'),
('P0003', 'Lê Hoàng Chỉnh', '2026-05-02 10:00:00'),
('P0004', 'Phạm Minh Đức', '2026-05-03 14:20:00'),
('P0005', 'Vũ Thu Hà', '2026-05-04 07:45:00'),
('P0006', 'Đặng Quốc Khánh', '2026-05-05 11:30:00'),
('P0007', 'Ngô Thanh Vân', '2026-05-05 16:10:00');

INSERT INTO vital_logs (patient_id, heart_rate, blood_pressure, record_time) VALUES
('P0001', 36, '120/80', '2026-05-01 09:00:00'),
('P0001', 75, '122/82', '2026-05-01 15:00:00'),
('P0002', 80, '130/85', '2026-05-01 10:00:00'),
('P0002', 78, '128/84', '2026-05-01 18:00:00'),
('P0003', 65, '115/75', '2026-05-02 11:00:00'),
('P0001', 70, '118/79', '2026-05-02 08:00:00'),
('P0004', 88, '140/90', '2026-05-03 15:00:00'),
('P0004', 82, '135/88', '2026-05-03 21:00:00'),
('P0005', 74, '120/80', '2026-05-04 08:30:00'),
('P0003', 68, '117/76', '2026-05-04 09:00:00'),
('P0006', 92, '145/95', '2026-05-05 12:00:00'),
('P0002', 76, '125/82', '2026-05-05 08:00:00'),
('P0007', 70, '110/70', '2026-05-05 17:00:00'),
('P0001', 73, '121/81', '2026-05-05 19:00:00'),
('P0004', 85, '138/89', '2026-05-05 20:00:00'),
('P0005', 72, '119/78', '2026-05-05 21:00:00'),
('P0006', 89, '140/92', '2026-05-05 22:00:00'),
('P0003', 180, '116/74', '2026-05-05 23:00:00'),
('P0007', null, '112/72', '2026-05-06 06:00:00'),
('P0002', 77, '126/83', '2026-05-06 07:00:00');

create index idx_pv_compo on vital_logs(patient_id,record_time);

create or replace view ER_Dashboard_View as
select p.full_name, coalesce(v.heart_rate,'PENDING') as heart_rate,
case
when v.heart_rate >120 then 'CRITICAL'
when v.heart_rate <50 then 'CRITICAL'
else  'STABLE'
end as Urgency_Level
from patients as p left join vital_logs as v
on p.patient_id = v.patient_id;

select * from ER_Dashboard_View;

insert into ER_Dashboard_View(full_name,heart_rate,Urgency_Level)
values
('Nguyen Van A',36,'CRITICAL');

