--   PART 1 -- Create Employees Table

CREATE TABLE Employees
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
);

GO

-- Stored Procedure: GetAllEmployees

CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees;
END;

GO

-- Stored Procedure: GetHighSalaryEmployees

CREATE PROCEDURE GetHighSalaryEmployees
    @MinSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Salary > @MinSalary;
END;

GO

-- Stored Procedure: AddEmployee

CREATE PROCEDURE AddEmployee
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Salary DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Employees (FirstName, LastName, Salary)
    VALUES (@FirstName, @LastName, @Salary);
END;

GO


-- PART 2 -- Create EmployeeLog Table

CREATE TABLE EmployeeLog
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT,
    Action VARCHAR(100),
    ActionDate DATETIME
);

GO

 --  AFTER INSERT Trigger

CREATE TRIGGER trg_AfterInsertEmployee
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog (EmployeeId, Action, ActionDate)
    SELECT
        Id,
        'Employee Added',
        GETDATE()
    FROM inserted;
END;

GO

-- Testing

-- Insert using Stored Procedure
EXEC AddEmployee
    @FirstName = 'John',
    @LastName = 'Smith',
    @Salary = 6000;

EXEC AddEmployee
    @FirstName = 'Sara',
    @LastName = 'Ali',
    @Salary = 4500;

-- Display all employees
EXEC GetAllEmployees;

-- Display employees with salary greater than 5000
EXEC GetHighSalaryEmployees @MinSalary = 5000;

-- Display log table
SELECT * FROM EmployeeLog;




-- و دى السيرش تاسك 
Transaction Log Backup

الـ Transaction Log Backup هو نسخة احتياطية من سجل العمليات (Transaction Log) في قاعدة البيانات السجل ده بيحفظ كل العمليات اللي بتحصل على الداتا زي الإضافة (INSERT) والتعديل (UPDATE) والحذف (DELETE)

أهميته

* يساعد في استرجاع البيانات لو حصلت مشكلة
* يقلل من حجم ملف الـ Transaction Log
* يتيح استرجاع قاعدة البيانات لوقت معين (Point-in-Time Recovery)
* بيشتغل مع قواعد البيانات اللي بتستخدم Full Recovery Model أو Bulk-Logged Recovery Model

---

-- SQL Server Job

الـ Job في SQL Server هو مهمة بتتنفذ بشكل تلقائي عن طريق SQL Server Agent

بدل ما مسؤول قاعدة البيانات ينفذ نفس الأوامر كل يوم بنفسه يقدر يعمل Job ويحدد لها وقت معين وهي هتشتغل لوحدها

أمثلة على استخدام الـ Job

* عمل نسخة احتياطية (Backup) بشكل يومي
* تشغيل أوامر SQL في وقت معين
* إعادة ترتيب الـ Indexes
* تحديث الإحصائيات (Statistics)

باختصار الـ Job بيوفر الوقت ويقلل الأخطاء لأنه بينفذ المهام بشكل أوتوماتيكي وفي المواعيد المحددة
