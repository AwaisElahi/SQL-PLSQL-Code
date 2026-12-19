--PL/SQL code by Awais Elahi
--11/12/2024

Create or replace view Detailed_Sales_Department1 as  --Making or replacing view
select Sales.Order_ID, 
    concat(concat(Employees.First_Name, ' '), Employees.Last_Name) as Sales_Rep,  --Joining first and last names together in column displayed as 'Sales Rep'
    concat(concat(Customers.Customer_FN, ' '), Customers.Customer_LN) as Customer, --Joining first and last names together in column displayed as 'Customer'
    Sales.P1_Order_Amount as Product_1_Amount,  --Displaying product order amounts in renamed columns.
    Sales.P2_Order_Amount as Product_2_Amount, 
    Sales.P3_Order_Amount as Product_3_Amount, 
    Sales.P4_Order_Amount as Product_4_Amount, 
    Sales.P5_Order_Amount as Product_5_Amount,
    Sales.P1_Order_Amount + Sales.P2_Order_Amount + Sales.P3_Order_Amount + Sales.P4_Order_Amount + Sales.P5_Order_Amount as Total --Getting a total amount of stock ordered per customer.
from ((Sales
inner join Employees on Sales.Employee_id_fk3 = Employees.employee_id) --Joining employee ID fields from Sales and Employees tables.
inner join Customers on Customers.customer_id = Sales.customer_id) --Joining customer ID fields from Sales and Customers tables.
where Employees.department_id_fk = 1 --Only for sales from Department ID 1.
;


--Same as above, but creating a second view for a second department.
Create or replace view Detailed_Sales_Department2 as
select Sales.Order_ID, 
    concat(concat(Employees.First_Name, ' '), Employees.Last_Name) as Sales_Rep, 
    concat(concat(Customers.Customer_FN, ' '), Customers.Customer_LN) as Customer,
    Sales.P1_Order_Amount as Product_1_Amount, 
    Sales.P2_Order_Amount as Product_2_Amount, 
    Sales.P3_Order_Amount as Product_3_Amount, 
    Sales.P4_Order_Amount as Product_4_Amount, 
    Sales.P5_Order_Amount as Product_5_Amount,
    Sales.P1_Order_Amount + Sales.P2_Order_Amount + Sales.P3_Order_Amount + Sales.P4_Order_Amount + Sales.P5_Order_Amount as Total
from ((Sales
inner join Employees on Sales.Employee_id_fk3 = Employees.employee_id)
inner join Customers on Customers.customer_id = Sales.customer_id)
where Employees.department_id_fk = 2 --Department ID 2 instead of 1.
;