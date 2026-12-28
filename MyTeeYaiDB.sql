CREATE DATABASE MyTeeYaiDB;
GO

USE MyTeeYaiDB;
GO

CREATE TABLE Shop (
    Shop_ID CHAR(6) PRIMARY KEY,
    Shop_Name VARCHAR(100),
    Shop_Address VARCHAR(255),
    Shop_Branch INT,
    Phone_Number VARCHAR(15),
    Shop_Note VARCHAR(255)
);

CREATE TABLE Employee (
    Employee_ID CHAR(8) PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Employee_Address VARCHAR(255),
    Employee_Gender VARCHAR(15),
    Employee_Birthday DATE,
    Department VARCHAR(50),
    Shop_ID CHAR(6),
    FOREIGN KEY (Shop_ID) REFERENCES Shop(Shop_ID)
);

CREATE TABLE Package (
    Package_ID CHAR(10) PRIMARY KEY,
    Package_Name VARCHAR(100),
    Package_Type VARCHAR(50),
    Shop_ID CHAR(6),
    FOREIGN KEY (Shop_ID) REFERENCES Shop(Shop_ID)
);

CREATE TABLE Product (
    Product_ID CHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(100),
    Product_Count INT,
    Product_Image VARCHAR(255),
    Package_ID CHAR(10),
    FOREIGN KEY (Package_ID) REFERENCES Package(Package_ID)
);

CREATE TABLE ProductDay (
    ProductDay_ID CHAR(10) PRIMARY KEY,
    Product_Type VARCHAR(50),
    Unit_Cost DECIMAL(10,2),
    Created_Date DATE,
    Employee_ID CHAR(8),
    Shop_ID CHAR(6),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Shop_ID) REFERENCES Shop(Shop_ID)
);

CREATE TABLE TableNumber (
    TableNumber_ID CHAR(10) PRIMARY KEY,
    Table_Number INT
);

CREATE TABLE Queue (
    Queue_ID CHAR(10) PRIMARY KEY,
    Queue_Number VARCHAR(100),
    Cus_Name VARCHAR(50),
    Service_Data DATETIME
);

CREATE TABLE Service (
    Service_ID CHAR(10) PRIMARY KEY,
    Package_Items VARCHAR(255),
    Cus_Amount INT,
    TableNumber_ID CHAR(10),
    Employee_ID CHAR(8),
    FOREIGN KEY (TableNumber_ID) REFERENCES TableNumber(TableNumber_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

CREATE TABLE [Order] (
    Order_ID CHAR(10) PRIMARY KEY,
    Food_Name VARCHAR(100),
    TableNumber_ID CHAR(10),
    Order_Time DATETIME,
    Employee_ID CHAR(8),
    Food_Amount INT,
    Service_ID CHAR(10),
    FOREIGN KEY (TableNumber_ID) REFERENCES TableNumber(TableNumber_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Service_ID) REFERENCES Service(Service_ID)
);

CREATE TABLE FoodStatus (
    FoodStatus_ID CHAR(10) PRIMARY KEY,
    Food_Name VARCHAR(100),
    Food_Status VARCHAR(20),
    TableNumber_ID CHAR(10),
    Order_ID CHAR(10),
    FOREIGN KEY (TableNumber_ID) REFERENCES TableNumber(TableNumber_ID),
    FOREIGN KEY (Order_ID) REFERENCES [Order](Order_ID)
);

CREATE TABLE Payment (
    Payment_ID CHAR(10) PRIMARY KEY,
    Payment_Receipt VARCHAR(50),
    Payment_Date DATETIME,
    CashTransactions DECIMAL(10,2),
    Customer_Name CHAR(8),
    Employee_ID CHAR(8),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

CREATE TABLE ConfirmationP (
    ConfirmationP_ID CHAR(12) PRIMARY KEY,
    ConfirmationP_Name CHAR(8),
    ConfirmationP_Day DATETIME,
    Amount DECIMAL(10,2),
    Payment_ID CHAR(10),
    FOREIGN KEY (Payment_ID) REFERENCES Payment(Payment_ID)
);

CREATE TABLE Receipt (
    Receipt_ID CHAR(10) PRIMARY KEY,
    Received_Amount DECIMAL(10,2),
    Received_Date DATETIME,
    Employee_ID CHAR(8),
    Confirmation_ID CHAR(12),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Confirmation_ID) REFERENCES ConfirmationP(ConfirmationP_ID)
);

CREATE TABLE PurchaseRequisition (
    PurchaseRequisition_ID CHAR(10) PRIMARY KEY,
    PurchaseRequisition_Day DATE,
    Description VARCHAR(255),
    Product_Date DATE,
    Employee_ID CHAR(8),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

CREATE TABLE PurchaseOrder (
    PurchaseOrder_ID CHAR(10) PRIMARY KEY,
    Order_Day DATETIME,
    Recieve_Day DATETIME,
    Order_Description VARCHAR(255),
    Employee_ID CHAR(8),
    PurchaseRequisition_ID CHAR(10),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (PurchaseRequisition_ID)
        REFERENCES PurchaseRequisition(PurchaseRequisition_ID)
);

CREATE TABLE Material (
    Material_ID CHAR(10) PRIMARY KEY,
    Material_Stock DECIMAL(10,2),
    Material_Type VARCHAR(50),
    Material_Date DATETIME,
    Material_Name VARCHAR(100),
    Material_Count DECIMAL(10,2),
    Employee_ID CHAR(8),
    PurchaseRequisition_ID CHAR(10),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (PurchaseRequisition_ID)
        REFERENCES PurchaseRequisition(PurchaseRequisition_ID)
);

CREATE TABLE Purchase (
    Purchase_ID CHAR(10) PRIMARY KEY,
    Bill VARCHAR(50),
    Purchase_Day DATETIME,
    Purchase_Note VARCHAR(100),
    Purchase_Employee CHAR(8),
    Order_ID CHAR(10),
    FOREIGN KEY (Purchase_Employee) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Order_ID) REFERENCES PurchaseOrder(PurchaseOrder_ID)
);

CREATE TABLE ConfirmationM (
    ConfirmationM_ID CHAR(12) PRIMARY KEY,
    ConfirmationM_Day DATE,
    RecieveM_Day DATETIME,
    AmountM INT,
    Employee_ID CHAR(8),
    Purchase_ID CHAR(10),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Purchase_ID) REFERENCES Purchase(Purchase_ID)
);
