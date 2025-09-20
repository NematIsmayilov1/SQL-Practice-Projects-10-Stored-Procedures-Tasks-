--Stored Procedure Tasks

--1. Get All Employees
--Write a stored procedure that returns all employees.

ALTER PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT EmployeeID, 
	       FullName,
		   Department, 
		   Salary,
		   HireDate
    FROM Employees;
END;


exec GetAllEmployees













--2. Get Employee by Department
--Create a stored procedure that takes a department name as a parameter and returns employees only from that department.


create procedure getemployeesfordep
 @department nvarchar(50)
as
begin
    select EmployeeID, 
	       FullName,
		   Department, 
		   Salary,
		   HireDate
	  from Employees
	  where Department=@department;
end;

exec getemployeesfordep @department='IT'









--3. Count Employees by Department
--Write a stored procedure that returns the total number of employees in each department.

create procedure getempcount 
 @depid int
as
begin
     select Department, count(*) as empcnt
       from Employees
      where @depid=departmentid
     group by Department
end;


exec getempcount @depid=1










--4. Insert New Employee
--Create a stored procedure that inserts a new employee into the table (FullName, Department, Salary, HireDate).


create procedure insertnewemp 
 @fullname    nvarchar(100),
 @Department  nvarchar(100),
 @salary	  decimal(18,2),
 @hiredate	  date

as
begin
      insert into Employees (FullName, Department, Salary, HireDate)
	             values(@fullname, @Department, @salary, @hiredate)
end;

exec insertnewemp
@fullname ='Nemat Ismayilov',
@Department = 'IT',
@salary = 20000.50,
@hiredate = '2025-09-20'

select * from Employees order by 1 desc









--5. Update Employee Salary
--Write a stored procedure that updates the salary of a given employee by their EmployeeID.


create procedure updemployeesalary
	@employeeid   int,
	@salary       decimal(18,2)
as
begin
	  update Employees set salary = @salary
	  where EmployeeID=@employeeid;
end;

exec updemployeesalary 
 @employeeid = 10,
 @salary = 35000.00










--6. Delete Employee by ID
--Create a stored procedure that deletes an employee using EmployeeID.


create procedure delemployee 
	@employeeid int
as
begin
		delete from Employees
		where EmployeeID=@employeeid;
end;




--7. Get Employees Hired After Date
--Write a stored procedure that takes a date as input and returns all employees hired after that date.

create procedure  gethiredafterinputdate
  @hiredate  date
as
begin
		select *
		  from Employees
		 where HireDate>@hiredate;
end;


exec gethiredafterinputdate  @hiredate = '2025-09-19'













--8. Calculate Average Salary per Department
--Create a stored procedure that returns the average salary for each department.


--1)
create procedure getaveragesalary
as
begin
    select department, avg(salary) avgerage_salary
	  from Employees
	group by Department
end;

--exec getaveragesalary


--2)

create procedure getaveragesalary2
	@department  nvarchar(50)
as
begin
    select department, avg(salary) avgerage_salary
	  from Employees
	  where Department=@department
	group by Department
end;


--exec getaveragesalary2 @department='IT'













--9. Get Top N Highest Paid Employees
--Write a stored procedure that takes @N as a parameter and returns the top N employees with the highest salaries.


create procedure gettopnhighestsalary 
	@N  int
as
begin
     select *
       from (
        select     EmployeeID,
                   FullName,
                   Department,
                   Salary,
                   HireDate,
               row_number() over(order by salary desc) rn
          from Employees) t
		  where rn<=@N
          order by Salary desc
end;


exec gettopnhighestsalary @N=1










--10. Salary Increase by Department
--Create a stored procedure that increases all salaries in a specific department by a given percentage.


alter procedure increasesalary 
	@department   nvarchar(50),
	@percentage  decimal(18,2)

as
begin
      update Employees set salary = salary + (isnull(Salary,0)*@percentage/100)
	  where Department=@department;
end;

exec increasesalary @department='IT', @percentage=50
