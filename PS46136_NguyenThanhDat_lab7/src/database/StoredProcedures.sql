USE HRM;
GO

CREATE PROCEDURE spInsert
    @Id VARCHAR(20),
    @Name NVARCHAR(50),
    @Description NVARCHAR(100)
AS BEGIN
    INSERT INTO Departments(Id, Name, Description)
    VALUES(@Id, @Name, @Description);
END;
GO

CREATE PROCEDURE spUpdate
    @Id VARCHAR(20),
    @Name NVARCHAR(50),
    @Description NVARCHAR(100)
AS BEGIN
    UPDATE Departments
    SET Name=@Name, Description=@Description
    WHERE Id=@Id;
END;
GO

CREATE PROCEDURE spDeleteById
    @Id VARCHAR(20)
AS BEGIN
    DELETE FROM Departments WHERE Id=@Id;
END;
GO

CREATE PROCEDURE spSelectAll
AS BEGIN
    SELECT * FROM Departments;
END;
GO

CREATE PROCEDURE spSelectById
    @Id VARCHAR(20)
AS BEGIN
    SELECT * FROM Departments WHERE Id=@Id;
END;
GO