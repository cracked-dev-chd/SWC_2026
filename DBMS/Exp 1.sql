CREATE TABLE tbl_happiness (
    sno INT,
    rankings INT,
    country VARCHAR(50)
);

-- Insert Data
INSERT INTO tbl_happiness (sno, rankings, country) VALUES
(1, 1, 'Finland'),
(2, 2, 'Denmark'),
(3, 3, 'Iceland'),
(4, 4, 'Israel'),
(5, 5, 'Netherlands'),
(6, 6, 'Sweden'),
(7, 7, 'Norway'),
(8, 126, 'India'),
(9, 128, 'Sri Lanka');

--approach 1
select * from tbl_happiness
order by case 
	when country = 'India' then 1
	when country = 'Sri Lanka' then 2
	else 3
end , rankings desc

-- or

-- approach 2
select * from tbl_happiness 
where country in ('India','Sri Lanka')

union all

(select * from tbl_happiness
where country not in ('India','Sri Lanka')
order by rankings asc)
-- make sure you use brackets otherwise the order by would be used for the entire union all


-- (ii)
CREATE TABLE employee (
    eid INT,
    dept VARCHAR(10),
    scores DECIMAL(5,2)
);

-- Insert Data
INSERT INTO employee (eid, dept, scores) VALUES
(1, 'D1', 1),
(2, 'D1', 5.28),
(3, 'D1', 4),
(4, 'D2', 8),
(5, 'D1', 2.5),
(6, 'D2', 7),
(7, 'D3', 9),
(8, 'D4', 10.2);

-- method 1
select eid, dept, 
max(scores) over(partition by dept) as scores
from employee 
order by eid


--method 2
with cte as (
select dept, max(scores) as mscore
from employee
group by dept
)

select e.eid, m.dept, m.mscore 
from employee e
inner join cte m
on e.dept = m.dept








