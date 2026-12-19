--DML code by Awais Elahi
--11/12/2024

--Inserting managers and dates into Departments table
insert into Departments (department_id, Manager_Name, Start_Date)
values (1, 'Luc Yeats', TO_DATE('10/12/2024', 'DD/MM/YYYY'));

insert into Departments (department_id, Manager_Name, Start_Date)
values (2, 'Paul Kaylor', TO_DATE('10/11/2024', 'DD/MM/YYYY'));

insert into Departments (department_id, Manager_Name, Start_Date)
values (3, 'Calum Doig', TO_DATE('10/10/2024', 'DD/MM/YYYY'));


insert into Departments (department_id, Manager_Name, Start_Date)
values (4, 'Shona McKaig', TO_DATE('10/09/2024', 'DD/MM/YYYY'));

insert into Departments (department_id, Manager_Name, Start_Date)
values (5, 'Brandon Flowers', TO_DATE('10/08/2024', 'DD/MM/YYYY'))
;


--Creating or pulling data from first 200 entries of CSV file
insert into Employees (employee_id, department_id_fk, First_Name, Last_Name, NI_Number, Address, Salary, DoB, Email, Phone_Number, Start_Date)
select
    id,
    round(dbms_random.value(1, 5)), --Department ID Foreign Key, randomised and rounded
    first_name,
    last_name,
    concat(concat('AB', cast(dbms_random.value(100000, 999999) as varchar2(6))),'C'), --NI Number
    concat(cast(dbms_random.value(0, 500) as varchar(3)), ' Example Road'), --Address
    round(dbms_random.value(20000, 60000)), --Salary
    sysdate - dbms_random.value(10000, 20000), --DoB
    email,
    cast(dbms_random.value(00000000000, 99999999999) as varchar(11)), --Phone Number
    sysdate - dbms_random.value(50, 1000) --Start Date
    from PEOPLE
    where id <201
    ;


--Updating table to give first 50 employees an end date
update Employees
set End_Date = sysdate - dbms_random.value(1, 75)
where employee_id between 1 and 50;


--Creating/pulling data from first 200 entries of modified CSV file (first 200 entries used previously for Employeed removed from file and a new table created)
insert into Dependents (Dependents_id, employee_id_fk, First_Name, Last_Name, DoB)
select
    id,
    round(dbms_random.value(1, 200)), --Employee ID
    first_name,
    last_name,
    sysdate - dbms_random.value(10000, 20000) --DoB
    from PEOPLE2 --New table
    where id <201
    ;


--Updating Dependents table to fill Relationship column
update Dependents
set Relationship = 'Child'
where Dependents_id between 1 and 50;

update Dependents
set Relationship = 'Spouse'
where Dependents_id between 51 and 100;

update Dependents
set Relationship = 'Parent'
where Dependents_id between 101 and 150;

update Dependents
set Relationship = 'Sibling'
where Dependents_id between 151 and 200;


--Inserting ten rows into Projects table with randomised department IDs
insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (1, round(dbms_random.value(1, 5)), 'A', 'Dundee');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (2, round(dbms_random.value(1, 5)), 'B', 'Dundee');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (3, round(dbms_random.value(1, 5)), 'C', 'Glasgow');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (4, round(dbms_random.value(1, 5)), 'D', 'Glasgow');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (5, round(dbms_random.value(1, 5)), 'E', 'Perth');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (6, round(dbms_random.value(1, 5)), 'F', 'Perth');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (7, round(dbms_random.value(1, 5)), 'G', 'Edinburgh');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (8, round(dbms_random.value(1, 5)), 'H', 'Edinburgh');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (9, round(dbms_random.value(1, 5)), 'I', 'Aberdeen');

insert into Projects (Project_id, department_id_fk2, Project_Title, location_)
values (10, round(dbms_random.value(1, 5)), 'J', 'Aberdeen')
;

--Pulling/creating data for Staffing table
insert into Staffing (Employee_id_fk2, Project_id_fk, Hours_Worked, Supervisor_fn, Supervisor_ln)
select
    round(dbms_random.value(1, 200)), --Employee ID foreign key
    round(dbms_random.value(1, 10)),  --Project ID foreign key
    round(dbms_random.value(0, 40)),  --Hours worked
    first_name,
    last_name
    from PEOPLE2
    where id between 201 and 300
    ;

--Inserting five rows into Products table
insert into Products (Product_id, Product_Name, Product_Description)
values (1, 'Product A', 'Description A');

insert into Products (Product_id, Product_Name, Product_Description)
values (2, 'Product B', 'Description B');

insert into Products (Product_id, Product_Name, Product_Description)
values (3, 'Product C', 'Description C');

insert into Products (Product_id, Product_Name, Product_Description)
values (4, 'Product D', 'Description D');

insert into Products (Product_id, Product_Name, Product_Description)
values (5, 'Product E', 'Description E')
;


--Inserting three rows into Warehouses table, each with three randomised products from Product table and randomised stock amounts.
insert into Warehouses (Warehouses_id, WH_Name, Product_id_fk, Stock_Amount, Product_id_fk2, Stock_Amount2, Product_id_fk3, Stock_Amount3)
values (1, 'Warehouse_1', round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)));

insert into Warehouses (Warehouses_id, WH_Name, Product_id_fk, Stock_Amount, Product_id_fk2, Stock_Amount2, Product_id_fk3, Stock_Amount3)
values (2, 'Warehouse_2', round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)));

insert into Warehouses (Warehouses_id, WH_Name, Product_id_fk, Stock_Amount, Product_id_fk2, Stock_Amount2, Product_id_fk3, Stock_Amount3)
values (3, 'Warehouse_3', round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)), round(dbms_random.value(1, 5)), round(dbms_random.value(0, 2000)))
;


--Creating/Pulling data for Customers table.
insert into Customers (customer_id, Customer_FN, Customer_LN, Email, Delivery_Address, Phone_Number)
select
    id,
    first_name,
    last_name,
    email,
    concat(cast(dbms_random.value(0, 500) as varchar(3)), ' Delivery Road'), --Address
    cast(dbms_random.value(00000000000, 99999999999) as varchar(11)) --Randomised Phone Number
    from PEOPLE2
    where id between 301 and 600
    ;


--Creating/Pulling data for Sales table
insert into Sales (Order_ID, Employee_id_fk3, customer_id, P1_Order_Amount, P2_Order_Amount, P3_Order_Amount, P4_Order_Amount, P5_Order_Amount)
select
    id,
    round(dbms_random.value(1, 200)), --Employee ID foreign key
    round(dbms_random.value(301, 600)), --Customer ID foreign key
    round(dbms_random.value(0, 500)), --Product order amounts, randomised and rounded.
    round(dbms_random.value(0, 500)),
    round(dbms_random.value(0, 500)),
    round(dbms_random.value(0, 500)),
    round(dbms_random.value(0, 500))
    from PEOPLE2
    where id between 1 and 500
    ;