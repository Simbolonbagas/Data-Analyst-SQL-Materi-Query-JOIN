--INNER JOIN adalah proses menghubungkan table dengan irisan sempurna, hasilnya nanti semua item yang termuat dari table-table yang digabungkan
--query-nya: "INNER JOIN nama_table on primary/foreign key"
--coba tarik data first_name, last_name, department_name dari semua karyawan
#saat menggabungkan beberapa table, lebih baik diberikan alias agar lebih efisien. maka table employees diberikan alias "e"
select
first_name,
last_name,
department_name
from dqlab19bagas.live_session.employees as e
inner join dqlab19bagas.live_session.departments as d on e.department_id = d.department_id;

--LEFT JOIN fungsinya untuk mengambil semua informasi yang termuat di table sebelah kiri, sedangkan informasi yang diambil di table sebelah kanan hanya informasi yang key-nya termuat juga di table sebelah kiri
--intinya adalah gabungan informasi antara table sebelah kiri dan kanan yang semuanya sama dengan informasi key table sebelah kiri
--coba tarik data first_name, last_name dari table dependents dan dapatkan nama employee yang memiliki dependents tersebut
select
e.first_name as employee_first_name,
e.last_name as employee_last_name,
d.first_name as dependents_first_name,
d.last_name as dependents_last_name
from dqlab19bagas.live_session.employees as e
left join dqlab19bagas.live_session.dependents as d on d.employee_id = e.employee_id;
--atau bisa juga tampilkan first+last name dari table employee dulu baru first+last name dari table dependents. contoh seperti berikut:
select
d.first_name as dependents_first_name,
d.last_name as dependents_last_name,
e.first_name as employee_first_name,
e.last_name as employee_last_name
from dqlab19bagas.live_session.employees as e
left join dqlab19bagas.live_session.dependents as d on d.employee_id = e.employee_id;

--RIGHT JOIN fungsinya untuk mengambil semua informasi yang termuat di table sebelah kanan, sedangkan informasi yang diambil di table sebelah kiri hanya informasi yang key-nya termuat juga di table sebelah kanan
--intinya adalah gabungan informasi antara table sebelah kanan dan kiri yang semuanya sama dengan informasi key table sebelah kanan
--coba tarik data first_name, last_name dari table dependents dan dapatkan nama employee yang memiliki dependents tersebut
select
e.first_name as employee_first_name,
e.last_name as employee_last_name,
d.first_name as dependents_first_name,
d.last_name as dependents_last_name
from dqlab19bagas.live_session.dependents as d
right join dqlab19bagas.live_session.employees as e on e.employee_id = d.employee_id;
--atau bisa juga tampilkan first+last name dari table employee dulu baru first+last name dari table dependents. contoh seperti berikut:
select
d.first_name as dependents_first_name,
d.last_name as dependents_last_name,
e.first_name as employee_first_name,
e.last_name as employee_last_name
from dqlab19bagas.live_session.dependents as d
right join dqlab19bagas.live_session.employees as e on e.employee_id = d.employee_id;

--FULL OUTER JOIN adalah kombinasi dari RIGHT JOIN dan LEFT JOIN
--hasilnya nanti akan menampilkan semua informasi key dari masing-masing table yang digabungkan
--contoh penggunaan FULL OUTER JOIN
create or replace table dqlab19bagas.live_session.contoh_1 as
select 1 as angka, 'A' as nama union all
select 2, 'B' union all
select 3, 'C';

create or replace table dqlab19bagas.live_session.contoh_2 as
select 1 as angka, 'Ana' as nama_lengkap union all
select 2, 'Bian' union all
select 4, 'Dewi';

select
c1.angka,
nama,
nama_lengkap
from dqlab19bagas.live_session.contoh_1 as c1
full outer join dqlab19bagas.live_session.contoh_2 as c2 on c1.angka = c2.angka;

--CROSS JOIN adalah operasi join yang menghasilkan produk Cartesian dari dua tabel atau lebih.
create or replace table dqlab19bagas.live_session.contoh_3 as
select 1 as angka union all
select 2 union all
select 3;

create or replace table dqlab19bagas.live_session.contoh_4 as
select 'a' as huruf union all
select 'b' union all
select 'c';

select
angka, huruf
from dqlab19bagas.live_session.contoh_3 as c3
cross join dqlab19bagas.live_session.contoh_4 as c4;

--tampilkan department_name, jumlah_employee, rata-rata salary di masing-masing department, lalu urutkan dari rata-rata gaji yang paling tinggi
select
department_name,
count(employee_id) as jumlah_karyawan,
avg(salary) as rerata_gaji
from dqlab19bagas.live_session.employees as e
left join dqlab19bagas.live_session.departments as d on d.department_id = e.department_id
group by department_name
order by rerata_gaji desc;

--tampilkan state_province dan jumlah karyawan di masing-masing state_province tersebut
select
state_province,
count(employee_id) as jumlah_employee
from dqlab19bagas.live_session.locations as l
left join dqlab19bagas.live_session.departments as d on d.location_id = l.location_id
left join dqlab19bagas.live_session.employees as e on e.department_id = d.department_id
group by state_province;

--tampilkan first_name employee, job_title nya apa dan alamatnya (street_address) di mana untuk employee yang di-hire di tahun 1990, 1991, 2000
select
first_name,
job_title,
street_address
from dqlab19bagas.live_session.employees as e
left join dqlab19bagas.live_session.jobs as j on j.job_id = e.job_id
left join dqlab19bagas.live_session.departments as d on d.department_id = e.department_id
left join dqlab19bagas.live_session.locations as l on l.location_id = d.location_id
where extract(year from hire_date) in (1990,1991,2000);

--SELF JOIN adalah sebuah table yang kita join ke dirinya sendiri
--SELF JOIN bukanlah sebuah klausa, namun sebuah metode
--nantinya klausa yang digunakan di dalam metode SELF JOIN adalah LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, INNER JOIN, dll
--coba tampilkan nama employee (first_name) dan nama manager nya siapa dari tiap employee
select
e.first_name as nama_employee,
m.first_name as nama_manager
from dqlab19bagas.live_session.employees as e
left join dqlab19bagas.live_session.employees as m on e.manager_id = m.employee_id;

--CORRELATED SUBQUERY adalah suatu subquery yang tidak dapat berjalan tanpa query induk (main query) nya
--contoh dari CORRELATED SUBQUERY:
--coba tampilkan list karyawan yang gajinya lebih tinggi dari rata-rata gaji karyawan di departemen mereka masing-masing
select
employee_id,
first_name,
last_name,
salary,
department_id
from dqlab19bagas.live_session.employees as e
where salary > (
  select
  avg(salary)
  from dqlab19bagas.live_session.employees
  where department_id = e.department_id
);
--CORRELATED SUBQUERY nya terletak di bagian:
--select avg(salary) from dqlab19bagas.live_session.employees where department_id = e.department_id

--contoh penggunaan union all
create or replace table dqlab19bagas.live_session.nama_1 as
select 'ubi' as nama union all
select 'wortel' union all
select 'lobak';

create or replace table dqlab19bagas.live_session.nama_2 as
select 'kentang' as nama union all
select 'cabe' union all
select 'kol';

select nama
from dqlab19bagas.live_session.nama_1
union all
select nama
from dqlab19bagas.live_session.nama_2;

--contoh penggunaan operator exist
select *
from dqlab19bagas.live_session.employees as e
where not exists (select * from dqlab19bagas.live_session.dependents as d
where e.employee_id = d.employee_id);