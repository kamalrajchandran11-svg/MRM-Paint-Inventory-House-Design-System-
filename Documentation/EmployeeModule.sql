-- Employee Module setup for MRM Paint Branch Management
-- Database: nippon

IF OBJECT_ID('dbo.mrm_employee', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.mrm_employee
    (
        EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
        EmployeeCode NVARCHAR(20) NOT NULL UNIQUE,
        FullName NVARCHAR(100) NOT NULL,
        Department NVARCHAR(50) NOT NULL,
        Designation NVARCHAR(80) NOT NULL,
        Phone NVARCHAR(20) NULL,
        Email NVARCHAR(120) NULL,
        Branch NVARCHAR(80) NULL,
        JoinDate DATE NULL,
        Status NVARCHAR(20) NOT NULL,
        Address NVARCHAR(250) NULL,
        UpdatedOn DATETIME NOT NULL DEFAULT(GETDATE())
    );
END;

IF NOT EXISTS (SELECT 1 FROM dbo.mrm_employee)
BEGIN
    INSERT INTO dbo.mrm_employee
    (
        EmployeeCode,
        FullName,
        Department,
        Designation,
        Phone,
        Email,
        Branch,
        JoinDate,
        Status,
        Address,
        UpdatedOn
    )
    VALUES
    ('EMP001', 'Arun Kumar', 'Sales', 'Sales Executive', '9876543210', 'arun.kumar@mrm.com', 'Chennai', '2023-01-10', 'Active', 'Anna Nagar, Chennai', GETDATE()),
    ('EMP002', 'Priya Nair', 'Design', 'Senior Designer', '9876543211', 'priya.nair@mrm.com', 'Madurai', '2022-11-22', 'Active', 'KK Nagar, Madurai', GETDATE()),
    ('EMP003', 'Ravi Shankar', 'Operations', 'Branch Coordinator', '9876543212', 'ravi.shankar@mrm.com', 'Coimbatore', '2021-09-03', 'On Leave', 'RS Puram, Coimbatore', GETDATE()),
    ('EMP004', 'Meena Joseph', 'Finance', 'Accounts Officer', '9876543213', 'meena.joseph@mrm.com', 'Salem', '2020-05-17', 'Inactive', 'Five Roads, Salem', GETDATE()),
    ('EMP005', 'Dinesh Raj', 'Support', 'Customer Support Lead', '9876543214', 'dinesh.raj@mrm.com', 'Trichy', '2024-02-05', 'Active', 'Srirangam, Trichy', GETDATE());
END;

SELECT EmployeeId, EmployeeCode, FullName, Department, Designation, Status, UpdatedOn
FROM dbo.mrm_employee
ORDER BY EmployeeId DESC;
