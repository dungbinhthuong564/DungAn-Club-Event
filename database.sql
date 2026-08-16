-- Script khởi tạo Cơ sở dữ liệu: Hệ thống Quản lý Câu lạc bộ & Sự kiện (ClubEventDB)
-- Hệ quản trị cơ sở dữ liệu: Microsoft SQL Server

USE master;
GO

-- Xóa database cũ nếu đã tồn tại
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'ClubEventDB')
BEGIN
    ALTER DATABASE ClubEventDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ClubEventDB;
END
GO

-- Tạo mới database
CREATE DATABASE ClubEventDB;
GO

USE ClubEventDB;
GO

-- 1. Bảng Danh mục (Category)
CREATE TABLE Category (
    categoryId VARCHAR(50) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL
);
GO

-- 2. Bảng Câu lạc bộ (Club)
CREATE TABLE Club (
    clubId VARCHAR(50) PRIMARY KEY,
    clubName NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    categoryId VARCHAR(50),
    createdDate DATE NOT NULL DEFAULT GETDATE(),
    status BIT NOT NULL DEFAULT 1, -- 1: Hoạt động, 0: Ngừng hoạt động
    CONSTRAINT FK_Club_Category FOREIGN KEY (categoryId) 
        REFERENCES Category(categoryId) ON DELETE SET NULL
);
GO

-- 3. Bảng Người dùng (User) - Đặt tên là [User] để tránh trùng từ khóa hệ thống
CREATE TABLE [User] (
    id VARCHAR(50) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL, -- Sẽ lưu chuỗi mã hóa SHA-256
    fullname NVARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20) NOT NULL, -- 'Admin' hoặc 'User'
    status BIT NOT NULL DEFAULT 1 -- 1: Hoạt động, 0: Bị khóa
);
GO

-- 4. Bảng Sự kiện (Event)
CREATE TABLE Event (
    eventId VARCHAR(50) PRIMARY KEY,
    clubId VARCHAR(50) NOT NULL,
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX),
    location NVARCHAR(200),
    eventDate DATETIME NOT NULL,
    status BIT NOT NULL DEFAULT 1, -- 1: Sắp diễn ra, 0: Đã hủy
    maxParticipants INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Event_Club FOREIGN KEY (clubId) 
        REFERENCES Club(clubId) ON DELETE CASCADE
);
GO

-- 5. Bảng Đăng ký tham gia sự kiện (Registration)
CREATE TABLE Registration (
    registrationId INT IDENTITY(1,1) PRIMARY KEY,
    userId VARCHAR(50) NOT NULL,
    eventId VARCHAR(50) NOT NULL,
    registerDate DATETIME NOT NULL DEFAULT GETDATE(),
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Approved', 'Rejected'
    CONSTRAINT FK_Registration_User FOREIGN KEY (userId) 
        REFERENCES [User](id) ON DELETE CASCADE,
    CONSTRAINT FK_Registration_Event FOREIGN KEY (eventId) 
        REFERENCES Event(eventId) ON DELETE CASCADE,
    CONSTRAINT UC_Registration_User_Event UNIQUE (userId, eventId)
);
GO

-- 6. Bảng Thành viên Câu lạc bộ (ClubMember)
CREATE TABLE ClubMember (
    memberId INT IDENTITY(1,1) PRIMARY KEY,
    userId VARCHAR(50) NOT NULL,
    clubId VARCHAR(50) NOT NULL,
    joinDate DATETIME NOT NULL DEFAULT GETDATE(),
    roleInClub NVARCHAR(50) NOT NULL DEFAULT N'Thành viên', -- 'Thành viên', 'Trưởng CLB', 'Phó CLB'
    status VARCHAR(20) NOT NULL DEFAULT 'Approved', -- 'Pending', 'Approved', 'Rejected'
    CONSTRAINT FK_ClubMember_User FOREIGN KEY (userId) 
        REFERENCES [User](id) ON DELETE CASCADE,
    CONSTRAINT FK_ClubMember_Club FOREIGN KEY (clubId) 
        REFERENCES Club(clubId) ON DELETE CASCADE,
    CONSTRAINT UC_ClubMember_User_Club UNIQUE (userId, clubId)
);
GO

-- 7. Bảng Thông báo (Announcement)
CREATE TABLE Announcement (
    announcementId VARCHAR(50) PRIMARY KEY,
    clubId VARCHAR(50) NOT NULL,
    title NVARCHAR(200) NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    createdDate DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Announcement_Club FOREIGN KEY (clubId) 
        REFERENCES Club(clubId) ON DELETE CASCADE
);
GO

-----------------------------------------------------
-- CHÈN DỮ LIỆU MẪU (SEED DATA)
-----------------------------------------------------

-- Mật khẩu mẫu dưới đây đã được mã hóa bằng SHA-256 (với mật khẩu gốc là '123456')
-- Chuỗi SHA-256 của '123456' là: 8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92

-- 1. Chèn danh mục (Category)
INSERT INTO Category (categoryId, name) VALUES 
('CAT01', N'Học thuật & Công nghệ'),
('CAT02', N'Thể thao & Sức khỏe'),
('CAT03', N'Nghệ thuật & Âm nhạc');
GO

-- 2. Chèn câu lạc bộ (Club)
INSERT INTO Club (clubId, clubName, description, categoryId, createdDate, status) VALUES
('CLUB01', N'CLB Lập trình F-Code', N'Nơi giao lưu học hỏi về lập trình và phát triển phần mềm.', 'CAT01', '2026-01-10', 1),
('CLUB02', N'CLB Bóng đá FPT', N'Sân chơi thể thao lành mạnh cho những trái bóng đam mê.', 'CAT02', '2026-02-15', 1),
('CLUB03', N'CLB Âm nhạc Guitar', N'Dành cho các bạn yêu âm nhạc, đặc biệt là nhạc cụ mộc.', 'CAT03', '2026-03-20', 1);
GO

-- 3. Chèn người dùng (User)
-- Lưu ý: Mật khẩu là '123456' đã được mã hóa SHA-256
INSERT INTO [User] (id, username, password, fullname, email, role, status) VALUES
('US001', 'admin', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', N'Nguyễn Văn Quản Trị', 'admin@fpt.edu.vn', 'Admin', 1),
('US002', 'member1', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', N'Trần Thị Thành Viên', 'member1@fpt.edu.vn', 'User', 1),
('US003', 'member2', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', N'Lê Hoàng Nam', 'member2@fpt.edu.vn', 'User', 1);
GO

-- 4. Chèn sự kiện (Event)
INSERT INTO Event (eventId, clubId, title, description, location, eventDate, status, maxParticipants) VALUES
('EV001', 'CLUB01', N'Workshop Java Web JSP/Servlet', N'Hướng dẫn xây dựng ứng dụng web cơ bản theo mô hình MVC-V2.', N'Phòng 202 - Tòa nhà Alpha', '2026-09-15 14:00:00', 1, 50),
('EV002', 'CLUB02', N'Giải bóng đá Tứ Hùng FPT', N'Giải bóng đá giao lưu giữa các khóa sinh viên.', N'Sân bóng đá nhân tạo', '2026-09-20 08:00:00', 1, 100),
('EV003', 'CLUB03', N'Đêm nhạc acoustic Mùa Thu', N'Đêm giao lưu âm nhạc guitar cùng những tình khúc mùa thu.', N'Hội trường Beta', '2026-10-05 18:30:00', 1, 30);
GO

-- 5. Chèn đăng ký (Registration)
INSERT INTO Registration (userId, eventId, registerDate, status) VALUES
('US002', 'EV001', '2026-08-10 09:30:00', 'Approved'),
('US003', 'EV001', '2026-08-11 10:15:00', 'Pending'),
('US002', 'EV002', '2026-08-11 11:00:00', 'Pending');
GO

-- 6. Chèn thành viên câu lạc bộ (ClubMember)
INSERT INTO ClubMember (userId, clubId, roleInClub, status) VALUES
('US002', 'CLUB01', N'Thành viên', 'Approved'),
('US003', 'CLUB01', N'Thành viên', 'Approved'),
('US002', 'CLUB02', N'Thành viên', 'Approved');
GO

-- 7. Chèn thông báo (Announcement)
INSERT INTO Announcement (announcementId, clubId, title, content, createdDate) VALUES
('AN001', 'CLUB01', N'Lịch sinh hoạt định kỳ tháng 8', N'Câu lạc bộ sẽ sinh hoạt định kỳ vào chiều thứ 7 hàng tuần tại phòng 202 Alpha.', '2026-08-01 08:00:00'),
('AN002', 'CLUB02', N'Thông báo tuyển thành viên mới', N'CLB Bóng đá tuyển thêm thành viên ở vị trí Thủ môn và Tiền đạo. Đăng ký tại văn phòng CLB.', '2026-08-05 09:00:00');
GO

-- 8. Bảng Thông báo người dùng (Notification)
CREATE TABLE Notification (
    notificationId INT IDENTITY(1,1) PRIMARY KEY,
    userId VARCHAR(50) NOT NULL,
    title NVARCHAR(200) NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    isRead BIT NOT NULL DEFAULT 0,
    createdDate DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Notification_User FOREIGN KEY (userId) 
        REFERENCES [User](id) ON DELETE CASCADE
);
GO
