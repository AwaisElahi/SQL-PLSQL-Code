--DDL code by Awais Elahi
--11/12/2024

--Dropping tables and using cascade constraints to account for the tables' reliance on each other.
drop table Departments cascade constraints ;
drop table Employees cascade constraints ;
drop table Dependents cascade constraints ;
drop table Projects cascade constraints ;
drop table Staffing cascade constraints ;
drop table Sales cascade constraints ;
drop table Products cascade constraints ;
drop table Warehouses cascade constraints ;
drop table Customers cascade constraints ;

create table Departments (
  department_id number primary key
    , Manager_Name varchar2(100)
    , Start_Date date
    , End_Date date
);

create table Employees (
    employee_id number primary key
    , department_id_fk references Departments( department_id ) --Foreign Key
    , First_Name varchar2(100)
    , Last_Name varchar2(100)
    , NI_Number varchar2(20)
    , Address varchar2(100)
    , Salary number
    , DoB date
    , Email varchar2(100)
    , Phone_Number varchar2(20)
    , Start_Date date
    , End_Date date
);

create table Dependents ( 
    Dependents_id number primary key 
    , employee_id_fk references Employees( employee_id ) --Foreign Key
    , First_Name varchar2(100)
    , Last_Name varchar2(100)
    , DoB date
    , Relationship varchar(100)
);

create table Projects ( 
    Project_id number primary key
    , department_id_fk2 references Departments( department_id ) --Foreign Key
    , Project_Title varchar2(100)
    , location_ varchar2(100)
);

create table Staffing ( 
    Employee_id_fk2 references Employees( employee_id ) --Foreign Key
    , Project_id_fk references Projects ( Project_id) --Foreign Key
    , Hours_Worked number
    , Supervisor_fn varchar2(100)
    , Supervisor_ln varchar2(100)
);

create table Customers ( 
    customer_id number primary key 
    , Customer_FN varchar2(100)
    , Customer_LN varchar2(100)
    , Email varchar2(100)
    , Delivery_Address varchar2(100)
    , Phone_Number varchar2(20)
) ;

create table Sales ( 
    Order_ID number primary key 
    , Employee_id_fk3 references Employees( employee_id ) --Foreign Key
    , customer_id references Customers( customer_id ) --Foerign Key
    , P1_Order_Amount number
    , P2_Order_Amount number
    , P3_Order_Amount number
    , P4_Order_Amount number
    , P5_Order_Amount number
);

create table Products (
    Product_id number primary key
    , Product_Name varchar2(50)
    , Product_Description varchar2(200)
);

create table Warehouses ( 
    Warehouses_id number primary key 
    , WH_Name varchar2(50)
    , Product_id_fk references Products( Product_id ) --Foreign Key
    , Stock_Amount number
    , Product_id_fk2 references Products( Product_id ) --Foreign Key
    , Stock_Amount2 number
    , Product_id_fk3 references Products( Product_id ) --Foreign Key
    , Stock_Amount3 number
) ;