USE BookStoreDB;
GO


IF OBJECT_ID('dbo.vw_BookAuthorDetails', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BookAuthorDetails;
GO


IF OBJECT_ID('dbo.Authors', 'U') IS NULL
BEGIN
    CREATE TABLE Authors (
        AuthorID INT IDENTITY(1,1) PRIMARY KEY,
        AuthorName VARCHAR(100) NOT NULL,
        Country VARCHAR(50)
    );
END
GO


IF NOT EXISTS (SELECT 1 FROM Authors)
BEGIN
    INSERT INTO Authors (AuthorName, Country)
    VALUES
    ('J K Rowling', 'UK'),
    ('Paulo Coelho', 'Brazil'),
    ('A P J Abdul Kalam', 'India');
END
GO


CREATE VIEW vw_BookAuthorDetails
AS
SELECT
    b.BookID,
    b.Title,
    b.Price,
    b.Author AS AuthorName,
    a.Country
FROM Books b
INNER JOIN Authors a
    ON b.Author = a.AuthorName;
GO


SELECT * FROM vw_BookAuthorDetails;
GO
