
CREATE DATABASE ChatApp;
GO

USE ChatApp;
GO


CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) UNIQUE NOT NULL,
    Password NVARCHAR(100) NOT NULL
);
GO


CREATE TABLE Messages (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Sender NVARCHAR(50) NOT NULL,
    Receiver NVARCHAR(50) NOT NULL,
    Content NVARCHAR(MAX),
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO
CREATE TABLE messages (
    id INT IDENTITY PRIMARY KEY,
    sender NVARCHAR(50),
    receiver NVARCHAR(50),
    content NVARCHAR(MAX),
    time DATETIME
);

INSERT INTO Users (Username, Password) VALUES (N'dung', '68');
INSERT INTO Users (Username, Password) VALUES (N'linh', '68');
INSERT INTO Users (Username, Password) VALUES (N'thao', '68');
GO

SELECT * FROM Users;
DELETE FROM Users
WHERE Username = N'linh' AND Password = '68';

DELETE FROM Users
WHERE Id = 4;