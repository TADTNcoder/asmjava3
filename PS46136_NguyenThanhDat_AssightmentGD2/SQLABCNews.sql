/* =========================================================
   ABCNews - FULL ONE-SHOT SETUP (SQL Server)
   v1.2 — optimized, idempotent, safe cascades, seed toggle
========================================================= */

----------------------------------------------------------
-- 0) DATABASE (create-if-not-exists) + options
----------------------------------------------------------
IF DB_ID('ABCNews') IS NULL
BEGIN
    PRINT 'Creating database ABCNews...';
    CREATE DATABASE ABCNews;
END
GO
USE ABCNews;
GO

-- Ensure snapshot isolation for consistent reads
IF (SELECT is_read_committed_snapshot_on FROM sys.databases WHERE name = DB_NAME()) = 0
BEGIN
    ALTER DATABASE CURRENT SET READ_COMMITTED_SNAPSHOT ON WITH ROLLBACK IMMEDIATE;
END
GO

----------------------------------------------------------
-- 1) CORE TABLES (create-if-not-exists)
----------------------------------------------------------
-- USERS
IF OBJECT_ID('dbo.Users','U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        UserId           INT IDENTITY(1,1) PRIMARY KEY,
        Username         NVARCHAR(50)  NOT NULL UNIQUE,
        PasswordHash     VARBINARY(64) NOT NULL,
        PasswordSalt     VARBINARY(16) NOT NULL,
        FullName         NVARCHAR(100) NOT NULL,
        Birthday         DATE          NULL,
        Gender           BIT           NULL,       -- 1: Nam, 0: Nữ, NULL: khác/ẩn
        Mobile           VARCHAR(20)   NULL,
        Email            NVARCHAR(255) NOT NULL UNIQUE,
        Role             TINYINT       NOT NULL CONSTRAINT CK_Users_Role CHECK (Role IN (0,1)),
        CreatedAt        DATETIME2(3)  NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT (SYSUTCDATETIME()),
        UpdatedAt        DATETIME2(3)  NOT NULL CONSTRAINT DF_Users_UpdatedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name='CK_Users_Email_Format')
    ALTER TABLE dbo.Users ADD CONSTRAINT CK_Users_Email_Format CHECK (Email LIKE '%_@_%._%');
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name='CK_Users_Mobile')
    ALTER TABLE dbo.Users ADD CONSTRAINT CK_Users_Mobile CHECK (Mobile IS NULL OR Mobile LIKE '%[0-9+() -]%');

-- CATEGORIES
IF OBJECT_ID('dbo.Categories','U') IS NULL
BEGIN
    CREATE TABLE dbo.Categories (
        CategoryId   INT IDENTITY(1,1) PRIMARY KEY,
        Name         NVARCHAR(100) NOT NULL UNIQUE,
        Slug         VARCHAR(140)  NULL,
        CreatedAt    DATETIME2(3)  NOT NULL CONSTRAINT DF_Categories_CreatedAt DEFAULT (SYSUTCDATETIME()),
        UpdatedAt    DATETIME2(3)  NOT NULL CONSTRAINT DF_Categories_UpdatedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='UX_Categories_Slug_NotNull' AND object_id=OBJECT_ID('dbo.Categories'))
    CREATE UNIQUE INDEX UX_Categories_Slug_NotNull ON dbo.Categories(Slug) WHERE Slug IS NOT NULL;

-- NEWS
IF OBJECT_ID('dbo.News','U') IS NULL
BEGIN
    CREATE TABLE dbo.News (
        NewsId        BIGINT IDENTITY(1,1) PRIMARY KEY,
        Title         NVARCHAR(200)   NOT NULL,
        Content       NVARCHAR(MAX)   NOT NULL,
        ImageUrl      NVARCHAR(500)   NULL,
        PostedAt      DATETIME2(3)    NOT NULL CONSTRAINT DF_News_PostedAt DEFAULT (SYSUTCDATETIME()),
        AuthorId      INT             NOT NULL,    -- FK -> Users (NO ACTION)
        ViewCount     INT             NOT NULL CONSTRAINT DF_News_ViewCount DEFAULT (0),
        CategoryId    INT             NOT NULL,    -- FK -> Categories (NO ACTION)
        Home          BIT             NOT NULL CONSTRAINT DF_News_Home DEFAULT (0),
        IsPublished   BIT             NOT NULL CONSTRAINT DF_News_IsPublished DEFAULT (1),
        UpdatedAt     DATETIME2(3)    NOT NULL CONSTRAINT DF_News_UpdatedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name='CK_News_ViewCount_NonNegative')
    ALTER TABLE dbo.News ADD CONSTRAINT CK_News_ViewCount_NonNegative CHECK (ViewCount >= 0);

-- NEWSLETTERS
IF OBJECT_ID('dbo.Newsletters','U') IS NULL
BEGIN
    CREATE TABLE dbo.Newsletters (
        Email        NVARCHAR(255) NOT NULL PRIMARY KEY,
        Enabled      BIT           NOT NULL CONSTRAINT DF_Newsletters_Enabled DEFAULT (1),
        SubscribedAt DATETIME2(3)  NOT NULL CONSTRAINT DF_Newsletters_SubscribedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name='CK_Newsletters_Email_Format')
    ALTER TABLE dbo.Newsletters ADD CONSTRAINT CK_Newsletters_Email_Format CHECK (Email LIKE '%_@_%._%');

-- DISPATCH LOG (gửi newsletter)
IF OBJECT_ID('dbo.NewsletterDispatchLog','U') IS NULL
BEGIN
    CREATE TABLE dbo.NewsletterDispatchLog (
        DispatchId  BIGINT IDENTITY(1,1) PRIMARY KEY,
        NewsId      BIGINT        NOT NULL,       -- FK -> News (CASCADE)
        SentAt      DATETIME2(3)  NOT NULL CONSTRAINT DF_Dispatch_SentAt DEFAULT (SYSUTCDATETIME()),
        Recipients  INT           NOT NULL
    );
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name='CK_Dispatch_Recipients')
    ALTER TABLE dbo.NewsletterDispatchLog ADD CONSTRAINT CK_Dispatch_Recipients CHECK (Recipients >= 0);

-- RECENTLY VIEWED HISTORY
IF OBJECT_ID('dbo.NewsViewHistory','U') IS NULL
BEGIN
    CREATE TABLE dbo.NewsViewHistory (
        HistoryId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_NewsViewHistory PRIMARY KEY,
        UserId    INT                  NOT NULL,  -- FK -> Users (CASCADE)
        NewsId    BIGINT               NOT NULL,  -- FK -> News (CASCADE)
        ViewedAt  DATETIME2(3)         NOT NULL CONSTRAINT DF_NewsViewHistory_ViewedAt DEFAULT (SYSUTCDATETIME())
    );
END
GO

----------------------------------------------------------
-- 2) FOREIGN KEYS (safe cascade plan, idempotent)
----------------------------------------------------------
-- News.Author -> Users (NO ACTION)  => chặn xoá user nếu còn bài
IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_News_Author')
    ALTER TABLE dbo.News DROP CONSTRAINT FK_News_Author;
ALTER TABLE dbo.News ADD CONSTRAINT FK_News_Author
    FOREIGN KEY (AuthorId) REFERENCES dbo.Users(UserId);

-- News.Category -> Categories (NO ACTION)
IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_News_Category')
    ALTER TABLE dbo.News DROP CONSTRAINT FK_News_Category;
ALTER TABLE dbo.News ADD CONSTRAINT FK_News_Category
    FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(CategoryId);

-- DispatchLog.News -> News (CASCADE)
IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_Dispatch_News')
    ALTER TABLE dbo.NewsletterDispatchLog DROP CONSTRAINT FK_Dispatch_News;
ALTER TABLE dbo.NewsletterDispatchLog ADD CONSTRAINT FK_Dispatch_News
    FOREIGN KEY (NewsId) REFERENCES dbo.News(NewsId) ON DELETE CASCADE;

-- History.User -> Users (CASCADE)
IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_NewsViewHistory_User')
    ALTER TABLE dbo.NewsViewHistory DROP CONSTRAINT FK_NewsViewHistory_User;
ALTER TABLE dbo.NewsViewHistory WITH CHECK
ADD CONSTRAINT FK_NewsViewHistory_User
    FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE;

-- History.News -> News (CASCADE)
IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_NewsViewHistory_News')
    ALTER TABLE dbo.NewsViewHistory DROP CONSTRAINT FK_NewsViewHistory_News;
ALTER TABLE dbo.NewsViewHistory WITH CHECK
ADD CONSTRAINT FK_NewsViewHistory_News
    FOREIGN KEY (NewsId) REFERENCES dbo.News(NewsId) ON DELETE CASCADE;
GO

----------------------------------------------------------
-- 3) INDEXES (create-if-not-exists)
----------------------------------------------------------
-- NEWS
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_News_Category_PostedAt' AND object_id=OBJECT_ID('dbo.News'))
    CREATE INDEX IX_News_Category_PostedAt ON dbo.News(CategoryId, PostedAt) INCLUDE (Title, AuthorId, Home);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_News_ViewCount' AND object_id=OBJECT_ID('dbo.News'))
    CREATE INDEX IX_News_ViewCount ON dbo.News(ViewCount) INCLUDE (Title, CategoryId, PostedAt);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_News_PostedAt' AND object_id=OBJECT_ID('dbo.News'))
    CREATE INDEX IX_News_PostedAt ON dbo.News(PostedAt) INCLUDE (Title, CategoryId, Home);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_News_Author' AND object_id=OBJECT_ID('dbo.News'))
    CREATE INDEX IX_News_Author ON dbo.News(AuthorId, PostedAt);

-- NEWS filtered index cho Home
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_News_Home_Filtered' AND object_id=OBJECT_ID('dbo.News'))
    CREATE INDEX IX_News_Home_Filtered ON dbo.News(PostedAt) WHERE Home = 1;

-- HISTORY
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_History_User_ViewedAt' AND object_id=OBJECT_ID('dbo.NewsViewHistory'))
    CREATE INDEX IX_History_User_ViewedAt ON dbo.NewsViewHistory(UserId, ViewedAt DESC);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_History_News' AND object_id=OBJECT_ID('dbo.NewsViewHistory'))
    CREATE INDEX IX_History_News ON dbo.NewsViewHistory(NewsId);
GO

----------------------------------------------------------
-- 4) TRIGGERS (create or alter)
----------------------------------------------------------
CREATE OR ALTER TRIGGER dbo.trg_Users_SetUpdatedAt
ON dbo.Users
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE u
      SET UpdatedAt = SYSUTCDATETIME()
    FROM dbo.Users u
    JOIN inserted i ON i.UserId = u.UserId;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_Categories_SetUpdatedAt
ON dbo.Categories
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c
      SET UpdatedAt = SYSUTCDATETIME()
    FROM dbo.Categories c
    JOIN inserted i ON i.CategoryId = c.CategoryId;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_News_SetUpdatedAt
ON dbo.News
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE n
      SET UpdatedAt = SYSUTCDATETIME()
    FROM dbo.News n
    JOIN inserted i ON i.NewsId = n.NewsId;
END;
GO

----------------------------------------------------------
-- 5) VIEWS
----------------------------------------------------------
CREATE OR ALTER VIEW dbo.vw_HomeBlocks
AS
SELECT TOP (5) 'HOME' AS Block, NewsId, Title, ImageUrl, PostedAt, CategoryId
FROM dbo.News WHERE Home=1 AND IsPublished=1 ORDER BY PostedAt DESC
UNION ALL
SELECT TOP (5) 'MOST' AS Block, NewsId, Title, ImageUrl, PostedAt, CategoryId
FROM dbo.News WHERE IsPublished=1 ORDER BY ViewCount DESC, PostedAt DESC;
GO

----------------------------------------------------------
-- 6) STORED PROCEDURES
----------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.usp_News_IncrementViewCount
    @NewsId BIGINT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.News
       SET ViewCount = ViewCount + 1,
           UpdatedAt = SYSUTCDATETIME()
     WHERE NewsId = @NewsId;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_News_GetHomeTop
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP (5) NewsId, Title, ImageUrl, PostedAt, CategoryId
    FROM dbo.News
    WHERE Home = 1 AND IsPublished = 1
    ORDER BY PostedAt DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_News_GetLatestByCategory
    @CategoryId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP (5) NewsId, Title, ImageUrl, PostedAt, ViewCount
    FROM dbo.News
    WHERE CategoryId = @CategoryId AND IsPublished = 1
    ORDER BY PostedAt DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_News_GetMostViewed
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP (5) NewsId, Title, ImageUrl, PostedAt, ViewCount
    FROM dbo.News
    WHERE IsPublished = 1
    ORDER BY ViewCount DESC, PostedAt DESC;
END;
GO

-- Recently Viewed - list
CREATE OR ALTER PROCEDURE dbo.usp_News_GetRecentlyViewed
    @UserId INT,
    @Top    INT = 5
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH LatestView AS (
        SELECT h.NewsId, MAX(h.ViewedAt) AS LastViewedAt
        FROM dbo.NewsViewHistory h
        WHERE h.UserId = @UserId
        GROUP BY h.NewsId
    )
    SELECT TOP (@Top)
        n.NewsId,
        n.Title,
        n.ImageUrl,
        n.PostedAt,
        n.ViewCount,
        n.CategoryId,
        c.Name AS CategoryName,
        lv.LastViewedAt
    FROM LatestView lv
    JOIN dbo.News n ON n.NewsId = lv.NewsId
    JOIN dbo.Categories c ON c.CategoryId = n.CategoryId
    WHERE n.IsPublished = 1
    ORDER BY lv.LastViewedAt DESC, n.NewsId DESC;
END;
GO

-- Recently Viewed - log + increment
CREATE OR ALTER PROCEDURE dbo.usp_News_LogView
    @NewsId BIGINT,
    @UserId INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.News
       SET ViewCount = ViewCount + 1,
           UpdatedAt = SYSUTCDATETIME()
     WHERE NewsId = @NewsId;

    IF @UserId IS NOT NULL
    BEGIN
        INSERT INTO dbo.NewsViewHistory(UserId, NewsId)
        VALUES (@UserId, @NewsId);
    END
END;
GO

----------------------------------------------------------
-- 7) DEV RESET & SEED (toggle by @RESET_DEV)
----------------------------------------------------------
DECLARE @RESET_DEV BIT = 1;  -- 1 = reset & seed (DEV/TEST), 0 = skip (PROD)

IF @RESET_DEV = 1
BEGIN
    PRINT 'DEV RESET: wiping data & reseeding...';

    -- delete in FK-safe order
    IF OBJECT_ID('dbo.NewsletterDispatchLog','U') IS NOT NULL DELETE FROM dbo.NewsletterDispatchLog;
    IF OBJECT_ID('dbo.NewsViewHistory','U')      IS NOT NULL DELETE FROM dbo.NewsViewHistory;
    IF OBJECT_ID('dbo.News','U')                 IS NOT NULL DELETE FROM dbo.News;
    IF OBJECT_ID('dbo.Categories','U')           IS NOT NULL DELETE FROM dbo.Categories;
    IF OBJECT_ID('dbo.Users','U')                IS NOT NULL DELETE FROM dbo.Users;
    IF OBJECT_ID('dbo.Newsletters','U')          IS NOT NULL DELETE FROM dbo.Newsletters;

    -- reseed identities
    IF OBJECT_ID('dbo.Users','U')                    IS NOT NULL DBCC CHECKIDENT ('dbo.Users', RESEED, 0) WITH NO_INFOMSGS;
    IF OBJECT_ID('dbo.Categories','U')               IS NOT NULL DBCC CHECKIDENT ('dbo.Categories', RESEED, 0) WITH NO_INFOMSGS;
    IF OBJECT_ID('dbo.News','U')                     IS NOT NULL DBCC CHECKIDENT ('dbo.News', RESEED, 0) WITH NO_INFOMSGS;
    IF OBJECT_ID('dbo.NewsletterDispatchLog','U')    IS NOT NULL DBCC CHECKIDENT ('dbo.NewsletterDispatchLog', RESEED, 0) WITH NO_INFOMSGS;
    IF OBJECT_ID('dbo.NewsViewHistory','U')          IS NOT NULL DBCC CHECKIDENT ('dbo.NewsViewHistory', RESEED, 0) WITH NO_INFOMSGS;

    PRINT 'Seeding USERS...';
    INSERT INTO dbo.Users (Username, PasswordHash, PasswordSalt, FullName, Birthday, Gender, Mobile, Email, Role)
    VALUES
    -- 3 admin
    ('admin01', 0xAAAA, 0x1111, N'Nguyễn Quản Trị 01', '1985-05-10', 1, '0909000001', 'admin01@abcnews.vn', 1),
    ('admin02', 0xAAAB, 0x1112, N'Trần Quản Trị 02',   '1986-03-22', 1, '0909000002', 'admin02@abcnews.vn', 1),
    ('admin03', 0xAAAC, 0x1113, N'Lê Quản Trị 03',     '1987-12-01', 0, '0909000003', 'admin03@abcnews.vn', 1),
    -- 7 reporter (UserId dự kiến 4..10)
    ('pv001', 0xA001, 0x2001, N'Trần Văn PV001', '1990-01-20', 1, '0909100001', 'pv001@abcnews.vn', 0),
    ('pv002', 0xA002, 0x2002, N'Lê Thị PV002',   '1992-07-15', 0, '0909100002', 'pv002@abcnews.vn', 0),
    ('pv003', 0xA003, 0x2003, N'Phạm PV003',     '1991-02-10', 1, '0909100003', 'pv003@abcnews.vn', 0),
    ('pv004', 0xA004, 0x2004, N'Hoàng PV004',    '1993-06-18', 1, '0909100004', 'pv004@abcnews.vn', 0),
    ('pv005', 0xA005, 0x2005, N'Đỗ PV005',       '1994-11-05', 0, '0909100005', 'pv005@abcnews.vn', 0),
    ('pv006', 0xA006, 0x2006, N'Vũ PV006',       '1989-09-09', 1, '0909100006', 'pv006@abcnews.vn', 0),
    ('pv007', 0xA007, 0x2007, N'Bùi PV007',      '1995-04-30', 0, '0909100007', 'pv007@abcnews.vn', 0);

    PRINT 'Seeding CATEGORIES...';
    INSERT INTO dbo.Categories (Name, Slug)
    VALUES
    (N'Văn hoá',  'van-hoa'),
    (N'Pháp luật','phap-luat'),
    (N'Thể thao', 'the-thao'),
    (N'Kinh tế',  'kinh-te'),
    (N'Công nghệ','cong-nghe');

    PRINT 'Seeding NEWS...';
    INSERT INTO dbo.News (Title, Content, ImageUrl, AuthorId, ViewCount, CategoryId, Home, IsPublished)
    VALUES
    -- Văn hoá (1)
    (N'Lễ hội truyền thống rộn ràng',        N'Nội dung chi tiết lễ hội...',              '/images/vanhoa1.jpg', 4, 320, 1, 1, 1),
    (N'Không gian di sản giữa lòng phố',     N'Bài viết về di sản đô thị...',             '/images/vanhoa2.jpg', 5, 210, 1, 0, 1),
    (N'Âm nhạc dân gian đương đại',          N'Kết hợp truyền thống và hiện đại...',      '/images/vanhoa3.jpg', 6, 145, 1, 0, 1),
    (N'Liên hoan phim quốc tế',              N'Các tác phẩm nổi bật...',                  '/images/vanhoa4.jpg', 7, 580, 1, 1, 1),

    -- Pháp luật (2)
    (N'Luật ATGT mới có hiệu lực',           N'Những điểm cần lưu ý...',                  '/images/phapluat1.jpg', 5, 430, 2, 1, 1),
    (N'Phiên toà xét xử vụ án kinh tế',      N'Tường thuật tại toà...',                   '/images/phapluat2.jpg', 8, 260, 2, 0, 1),
    (N'Chính sách xử phạt mới',              N'Cập nhật nghị định mới...',                '/images/phapluat3.jpg', 9, 170, 2, 0, 1),
    (N'Phòng chống tội phạm công nghệ cao',  N'Khuyến nghị chuyên gia...',                '/images/phapluat4.jpg', 10, 520, 2, 0, 1),

    -- Thể thao (3)
    (N'Chung kết bóng đá quốc gia',          N'Truyền hình trực tiếp...',                 '/images/thethao1.jpg', 4, 880, 3, 1, 1),
    (N'Kỷ lục mới ở điền kinh',              N'VĐV phá kỷ lục quốc gia...',               '/images/thethao2.jpg', 6, 300, 3, 0, 1),
    (N'Giải quần vợt mở rộng',               N'Kết quả vòng bán kết...',                  '/images/thethao3.jpg', 7, 190, 3, 0, 1),
    (N'Bảng xếp hạng ngoại hạng',            N'Cập nhật tuần này...',                     '/images/thethao4.jpg', 9, 410, 3, 0, 1),

    -- Kinh tế (4)
    (N'Tăng trưởng GDP quý 1',               N'Phân tích động lực tăng trưởng...',        '/images/kinhte1.jpg', 5, 505, 4, 0, 1),
    (N'Lạm phát và giỏ hàng hoá',            N'Chỉ số CPI mới công bố...',                '/images/kinhte2.jpg', 8, 165, 4, 0, 1),
    (N'Thị trường chứng khoán sôi động',     N'VNIndex vượt mốc...',                      '/images/kinhte3.jpg', 10, 740, 4, 1, 1),
    (N'Dòng vốn FDI nửa đầu năm',            N'Tổng hợp số liệu FDI...',                   '/images/kinhte4.jpg', 4, 295, 4, 0, 1),

    -- Công nghệ (5)
    (N'Ra mắt smartphone mới',               N'Chi tiết cấu hình & giá...',               '/images/congnghe1.jpg', 6, 660, 5, 1, 1),
    (N'Trí tuệ nhân tạo vào giáo dục',       N'Ứng dụng AI trong lớp học...',             '/images/congnghe2.jpg', 7, 230, 5, 0, 1),
    (N'An ninh mạng 2025',                   N'Báo cáo xu hướng & khuyến nghị...',        '/images/congnghe3.jpg', 8, 355, 5, 0, 1),
    (N'Cloud-native bùng nổ',                N'Khảo sát doanh nghiệp chuyển đổi số...',    '/images/congnghe4.jpg', 9, 275, 5, 0, 1);

    PRINT 'Seeding NEWSLETTERS...';
    INSERT INTO dbo.Newsletters (Email, Enabled)
    VALUES
    ('reader1@gmail.com', 1),
    ('reader2@gmail.com', 1),
    ('reader3@yahoo.com', 0),
    ('fan.thethao@gmail.com', 1),
    ('techlover@hotmail.com', 1);

    PRINT 'Seeding DISPATCH LOG...';
    INSERT INTO dbo.NewsletterDispatchLog (NewsId, Recipients)
    VALUES
    (1,  120),
    (5,  200),
    (9,  350),
    (15, 260),
    (17, 310),
    (4,  180);
END
GO

----------------------------------------------------------
-- 8) QUICK CHECKS (optional)
----------------------------------------------------------
/*
SELECT COUNT(*) AS Users FROM dbo.Users;
SELECT COUNT(*) AS Categories FROM dbo.Categories;
SELECT COUNT(*) AS News FROM dbo.News;
SELECT COUNT(*) AS Newsletters FROM dbo.Newsletters;
SELECT COUNT(*) AS DispatchLog FROM dbo.NewsletterDispatchLog;

-- Demo:
EXEC dbo.usp_News_LogView @NewsId = 9, @UserId = NULL; -- guest
EXEC dbo.usp_News_LogView @NewsId = 9, @UserId = 4;    -- logged-in user
EXEC dbo.usp_News_GetRecentlyViewed @UserId = 4, @Top = 5;
SELECT * FROM dbo.vw_HomeBlocks;
*/
