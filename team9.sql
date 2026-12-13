-- REAL TIME CHAT APPLICATION (Team 9)
-- SQL Server script. Run once on a new database.

CREATE DATABASE ChatAppDB;
GO
USE ChatAppDB;
GO

-- ========== TABLES AND SAMPLE DATA ==========
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    status VARCHAR(50)
);

CREATE TABLE contacts (
    contact_id INT PRIMARY KEY,
    user_id_FK INT,
    contact_user_id INT,
    status VARCHAR(50),
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id_FK) REFERENCES users(user_id),
    FOREIGN KEY (contact_user_id) REFERENCES users(user_id)
);

CREATE TABLE USER_SESSION (
    session_id INT PRIMARY KEY,
    user_id_FK INT,
    login_time DATETIME,
    logout_time DATETIME,
    status VARCHAR(50),
    FOREIGN KEY (user_id_FK) REFERENCES users(user_id)
);

CREATE TABLE messages (
    message_id INT IDENTITY(1,1) PRIMARY KEY,
    sender_id INT,
    receiver_id INT,
    message_text VARCHAR(MAX),
    status VARCHAR(50),
    is_deleted BIT DEFAULT 0,
    FOREIGN KEY (sender_id) REFERENCES users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES users(user_id)
);

CREATE TABLE chat_groups (
    group_id INT IDENTITY(1,1) PRIMARY KEY,
    group_name VARCHAR(255) NOT NULL,
    created_by INT,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

CREATE TABLE CHAT_HISTORY (
    history_id INT PRIMARY KEY,
    message_id_FK INT,
    user_id_FK INT,
    viewed_at DATETIME,
    FOREIGN KEY (message_id_FK) REFERENCES messages(message_id),
    FOREIGN KEY (user_id_FK) REFERENCES users(user_id)
);

CREATE TABLE group_messages (
    group_msg_id INT IDENTITY(1,1) PRIMARY KEY,
    group_id_FK INT,
    is_deleted BIT DEFAULT 0,
    msg_text VARCHAR(MAX),
    sent_at DATETIME DEFAULT GETDATE(),
    sender_id_FK INT,
    FOREIGN KEY (group_id_FK) REFERENCES chat_groups(group_id),
    FOREIGN KEY (sender_id_FK) REFERENCES users(user_id)
);

CREATE TABLE GROUP_MEMBER (
    group_id_FK INT,
    user_id_FK INT,
    joined_at DATETIME DEFAULT GETDATE(),
    mem_role VARCHAR(50),
    PRIMARY KEY (group_id_FK, user_id_FK),
    FOREIGN KEY (group_id_FK) REFERENCES chat_groups(group_id),
    FOREIGN KEY (user_id_FK) REFERENCES users(user_id)
);

CREATE TABLE REPORT (
    report_id INT PRIMARY KEY,
    type VARCHAR(100),
    generated_at DATETIME DEFAULT GETDATE()
);

-- =============================================
-- 2. INSERTING 20 SAMPLE RECORDS PER TABLE
-- =============================================

-- USER Data (20 Rows)
INSERT INTO users (user_id, email, user_name, password, status) VALUES
(1, 'ali@example.com', 'ali_khan', 'pass_hash_1', 'active'),
(2, 'sara@example.com', 'sara_ahmed', 'pass_hash_2', 'active'),
(3, 'usman@example.com', 'usman_67', 'pass_hash_3', 'inactive'),
(4, 'zara@example.com', 'zara_m', 'pass_hash_4', 'active'),
(5, 'bilal@example.com', 'bilal_k', 'pass_hash_5', 'suspended'),
(6, 'hamza@example.com', 'hamza_r', 'pass_hash_6', 'active'),
(7, 'ayesha@example.com', 'ayesha_b', 'pass_hash_7', 'active'),
(8, 'hassan@example.com', 'hassan_v', 'pass_hash_8', 'inactive'),
(9, 'sana@example.com', 'sana_t', 'pass_hash_9', 'active'),
(10, 'omar@example.com', 'omar_d', 'pass_hash_10', 'active'),
(11, 'fatima@example.com', 'fatima_s', 'pass_hash_11', 'active'),
(12, 'tariq@example.com', 'tariq_m', 'pass_hash_12', 'active'),
(13, 'maria@example.com', 'maria_k', 'pass_hash_13', 'inactive'),
(14, 'ahmed@example.com', 'ahmed_z', 'pass_hash_14', 'active'),
(15, 'zainab@example.com', 'zainab_a', 'pass_hash_15', 'suspended'),
(16, 'saad@example.com', 'saad_n', 'pass_hash_16', 'active'),
(17, 'hirah@example.com', 'hirah_f', 'pass_hash_17', 'active'),
(18, 'daniyal@example.com', 'daniyal_h', 'pass_hash_18', 'inactive'),
(19, 'nida@example.com', 'nida_w', 'pass_hash_19', 'active'),
(20, 'farhan@example.com', 'farhan_q', 'pass_hash_20', 'active');

-- CONTACT Data (20 Rows)
INSERT INTO contacts (contact_id, user_id_FK, contact_user_id, status, created_at) VALUES
(1, 1, 2, 'accepted', '2026-01-10 10:00:00'),
(2, 1, 3, 'pending', '2026-01-11 11:15:00'),
(3, 2, 4, 'accepted', '2026-01-12 12:30:00'),
(4, 3, 5, 'blocked', '2026-01-13 14:00:00'),
(5, 4, 6, 'accepted', '2026-01-14 09:20:00'),
(6, 5, 7, 'pending', '2026-01-15 16:45:00'),
(7, 6, 8, 'accepted', '2026-01-16 18:10:00'),
(8, 7, 9, 'accepted', '2026-01-17 20:00:00'),
(9, 8, 10, 'accepted', '2026-01-18 21:30:00'),
(10, 9, 1, 'accepted', '2026-01-19 22:00:00'),
(11, 11, 12, 'accepted', '2026-01-20 08:00:00'),
(12, 12, 13, 'pending', '2026-01-21 09:15:00'),
(13, 13, 14, 'accepted', '2026-01-22 10:30:00'),
(14, 14, 15, 'blocked', '2026-01-23 11:45:00'),
(15, 15, 16, 'accepted', '2026-01-24 13:00:00'),
(16, 16, 17, 'pending', '2026-01-25 14:15:00'),
(17, 17, 18, 'accepted', '2026-01-26 15:30:00'),
(18, 18, 19, 'accepted', '2026-01-27 16:45:00'),
(19, 19, 20, 'accepted', '2026-01-28 18:00:00'),
(20, 20, 11, 'accepted', '2026-01-29 19:15:00');

-- USER_SESSION Data (20 Rows)
INSERT INTO USER_SESSION (session_id, user_id_FK, login_time, logout_time, status) VALUES
(1, 1, '2026-02-01 08:00:00', '2026-02-01 12:00:00', 'closed'),
(2, 2, '2026-02-01 09:00:00', '2026-02-01 10:30:00', 'closed'),
(3, 3, '2026-02-01 10:00:00', NULL, 'active'),
(4, 4, '2026-02-02 11:00:00', '2026-02-02 15:00:00', 'closed'),
(5, 5, '2026-02-02 13:00:00', '2026-02-02 13:45:00', 'expired'),
(6, 6, '2026-02-03 14:00:00', NULL, 'active'),
(7, 7, '2026-02-03 15:30:00', '2026-02-03 17:00:00', 'closed'),
(8, 8, '2026-02-04 18:00:00', '2026-02-04 19:00:00', 'closed'),
(9, 9, '2026-02-04 20:00:00', NULL, 'active'),
(10, 10, '2026-02-05 21:00:00', '2026-02-05 23:00:00', 'closed'),
(11, 11, '2026-02-06 08:30:00', '2026-02-06 10:00:00', 'closed'),
(12, 12, '2026-02-06 10:15:00', NULL, 'active'),
(13, 13, '2026-02-07 11:00:00', '2026-02-07 12:30:00', 'closed'),
(14, 14, '2026-02-07 13:45:00', '2026-02-07 16:00:00', 'closed'),
(15, 15, '2026-02-08 09:00:00', '2026-02-08 09:30:00', 'expired'),
(16, 16, '2026-02-08 14:20:00', NULL, 'active'),
(17, 17, '2026-02-09 15:00:00', '2026-02-09 18:00:00', 'closed'),
(18, 18, '2026-02-09 19:10:00', '2026-02-09 20:15:00', 'closed'),
(19, 19, '2026-02-10 10:00:00', NULL, 'active'),
(20, 20, '2026-02-10 21:30:00', '2026-02-10 23:45:00', 'closed');

-- MESSAGE Data (20 Rows)
SET IDENTITY_INSERT messages ON;
INSERT INTO messages (message_id, sender_id, receiver_id, status, is_deleted) VALUES
(1, 1, 2, 'delivered', 0),
(2, 2, 1, 'read', 0),
(3, 3, 4, 'sent', 0),
(4, 4, 6, 'read', 0),
(5, 5, 7, 'failed', 1),
(6, 6, 8, 'read', 0),
(7, 7, 9, 'delivered', 0),
(8, 8, 10, 'read', 0),
(9, 9, 1, 'sent', 0),
(10, 10, 2, 'read', 0),
(11, 11, 12, 'read', 0),
(12, 12, 13, 'sent', 0),
(13, 13, 14, 'delivered', 0),
(14, 14, 15, 'failed', 1),
(15, 15, 16, 'read', 0),
(16, 16, 17, 'delivered', 0),
(17, 17, 18, 'read', 0),
(18, 18, 19, 'sent', 0),
(19, 19, 20, 'read', 0),
(20, 20, 11, 'delivered', 0);
SET IDENTITY_INSERT messages OFF;

-- CHAT_GROUP Data (20 Rows)
SET IDENTITY_INSERT chat_groups ON;
INSERT INTO chat_groups (group_id, group_name, created_by, created_at) VALUES
(1, 'Project Alpha', 1, '2026-01-01 10:00:00'),
(2, 'Study Circle', 2, '2026-01-05 11:30:00'),
(3, 'Gaming Squad', 4, '2026-01-10 15:00:00'),
(4, 'Office Team', 6, '2026-01-15 09:00:00'),
(5, 'Family Group', 9, '2026-01-20 20:00:00'),
(6, 'Devs Club', 11, '2026-01-21 10:00:00'),
(7, 'Fitness Freaks', 12, '2026-01-22 12:00:00'),
(8, 'Music Lovers', 14, '2026-01-23 14:00:00'),
(9, 'Book Club', 16, '2026-01-24 16:00:00'),
(10, 'Travel Buddies', 17, '2026-01-25 18:00:00'),
(11, 'Tech News', 19, '2026-01-26 19:00:00'),
(12, 'Design Hub', 20, '2026-01-27 20:00:00'),
(13, 'Crypto Talk', 1, '2026-01-28 21:00:00'),
(14, 'Foodies United', 3, '2026-01-29 22:00:00'),
(15, 'Startup Ideas', 5, '2026-01-30 09:00:00'),
(16, 'Photography', 7, '2026-01-31 11:00:00'),
(17, 'Movie Night', 8, '2026-02-01 13:00:00'),
(18, 'Alumni Network', 10, '2026-02-02 15:00:00'),
(19, 'Freelance Hub', 13, '2026-02-03 17:00:00'),
(20, 'Sports Fanatics', 15, '2026-02-04 19:00:00');
SET IDENTITY_INSERT chat_groups OFF;

-- CHAT_HISTORY Data (20 Rows)
INSERT INTO CHAT_HISTORY (history_id, message_id_FK, user_id_FK, viewed_at) VALUES
(1, 1, 2, '2026-02-01 08:05:00'),
(2, 2, 1, '2026-02-01 09:10:00'),
(3, 3, 4, '2026-02-01 10:15:00'),
(4, 4, 6, '2026-02-02 11:05:00'),
(5, 6, 8, '2026-02-03 14:10:00'),
(6, 7, 9, '2026-02-03 15:35:00'),
(7, 8, 10, '2026-02-04 18:05:00'),
(8, 9, 1, '2026-02-04 20:05:00'),
(9, 10, 2, '2026-02-05 21:05:00'),
(10, 2, 2, '2026-02-01 09:12:00'),
(11, 11, 12, '2026-02-06 08:35:00'),
(12, 12, 13, '2026-02-06 10:20:00'),
(13, 13, 14, '2026-02-07 11:05:00'),
(14, 15, 16, '2026-02-08 09:05:00'),
(15, 16, 17, '2026-02-08 14:25:00'),
(16, 17, 18, '2026-02-09 15:05:00'),
(17, 18, 19, '2026-02-09 19:15:00'),
(18, 19, 20, '2026-02-10 10:05:00'),
(19, 20, 11, '2026-02-10 21:35:00'),
(20, 11, 11, '2026-02-06 08:40:00');

-- GROUP_MESSAGE Data (20 Rows)
SET IDENTITY_INSERT group_messages ON;
INSERT INTO group_messages (group_msg_id, group_id_FK, is_deleted, msg_text, sent_at, sender_id_FK) VALUES
(1, 1, 0, 'Welcome to Project Alpha!', '2026-02-01 10:00:00', 1),
(2, 1, 0, 'Thanks Ali! Ready to start.', '2026-02-01 10:02:00', 2),
(3, 2, 0, 'When is the next meeting?', '2026-02-02 11:00:00', 2),
(4, 2, 0, 'Tomorrow at 5 PM.', '2026-02-02 11:05:00', 4),
(5, 3, 0, 'Anyone up for a game tonight?', '2026-02-03 20:00:00', 4),
(6, 3, 0, 'Count me in!', '2026-02-03 20:02:00', 6),
(7, 4, 0, 'Please update status reports.', '2026-02-04 09:00:00', 6),
(8, 4, 0, 'Done from my side.', '2026-02-04 09:30:00', 7),
(9, 5, 0, 'Dinner at 8 PM tonight.', '2026-02-05 18:00:00', 9),
(10, 5, 0, 'Sounds great!', '2026-02-05 18:05:00', 10),
(11, 6, 0, 'Welcome to Devs Club!', '2026-02-06 10:00:00', 11),
(12, 6, 0, 'Happy to be here.', '2026-02-06 10:15:00', 12),
(13, 7, 0, 'Morning workout done!', '2026-02-07 07:00:00', 12),
(14, 8, 0, 'Check out this new track.', '2026-02-07 14:30:00', 14),
(15, 9, 0, 'Book of the month selected.', '2026-02-08 16:00:00', 16),
(16, 10, 0, 'Next destination: Northern Areas!', '2026-02-08 18:20:00', 17),
(17, 11, 0, 'New AI updates are crazy!', '2026-02-09 11:00:00', 19),
(18, 12, 0, 'Please review the Figma design.', '2026-02-09 15:30:00', 20),
(19, 13, 0, 'Market trends looking good.', '2026-02-10 12:00:00', 1),
(20, 14, 0, 'Best biryani spot recommendations?', '2026-02-10 20:00:00', 3);
SET IDENTITY_INSERT group_messages OFF;

-- GROUP_MEMBER Data (20 Rows)
INSERT INTO GROUP_MEMBER (group_id_FK, user_id_FK, joined_at, mem_role) VALUES
(1, 1, '2026-01-01 10:00:00', 'admin'),
(1, 2, '2026-01-01 10:05:00', 'member'),
(2, 2, '2026-01-05 11:30:00', 'admin'),
(2, 4, '2026-01-05 11:35:00', 'member'),
(3, 4, '2026-01-10 15:00:00', 'admin'),
(3, 6, '2026-01-10 15:10:00', 'member'),
(4, 6, '2026-01-15 09:00:00', 'admin'),
(4, 7, '2026-01-15 09:15:00', 'member'),
(5, 9, '2026-01-20 20:00:00', 'admin'),
(5, 10, '2026-01-20 20:05:00', 'member'),
(6, 11, '2026-01-21 10:00:00', 'admin'),
(6, 12, '2026-01-21 10:10:00', 'member'),
(7, 12, '2026-01-22 12:00:00', 'admin'),
(7, 13, '2026-01-22 12:15:00', 'member'),
(8, 14, '2026-01-23 14:00:00', 'admin'),
(8, 15, '2026-01-23 14:20:00', 'member'),
(9, 16, '2026-01-24 16:00:00', 'admin'),
(9, 17, '2026-01-24 16:05:00', 'member'),
(10, 17, '2026-01-25 18:00:00', 'admin'),
(10, 18, '2026-01-25 18:10:00', 'member');

-- REPORT Data (20 Rows)
INSERT INTO REPORT (report_id, type, generated_at) VALUES
(1, 'User Activity', '2026-02-01 23:59:59'),
(2, 'Message Logs', '2026-02-02 23:59:59'),
(3, 'Group Analytics', '2026-02-03 23:59:59'),
(4, 'Security Audit', '2026-02-04 23:59:59'),
(5, 'Spam Reports', '2026-02-05 23:59:59'),
(6, 'Active Sessions', '2026-02-06 23:59:59'),
(7, 'Deleted Messages', '2026-02-07 23:59:59'),
(8, 'User Growth', '2026-02-08 23:59:59'),
(9, 'System Performance', '2026-02-09 23:59:59'),
(10, 'Error Logs', '2026-02-10 23:59:59'),
(11, 'Storage Usage', '2026-02-11 23:59:59'),
(12, 'Network Traffic', '2026-02-12 23:59:59'),
(13, 'Failed Logins', '2026-02-13 23:59:59'),
(14, 'Group Activity', '2026-02-14 23:59:59'),
(15, 'Media Transfer', '2026-02-15 23:59:59'),
(16, 'API Health Check', '2026-02-16 23:59:59'),
(17, 'Blocked Users', '2026-02-17 23:59:59'),
(18, 'Notification Delivery', '2026-02-18 23:59:59'),
(19, 'Database Backup', '2026-02-19 23:59:59'),
(20, 'System Overview', '2026-02-20 23:59:59');

UPDATE messages SET message_text = 'Sample message ' + CAST(message_id AS VARCHAR(10));
GO

-- ========== VIEW ==========
CREATE VIEW vw_GroupMembers AS
SELECT g.group_name, u.user_name, gm.mem_role
FROM GROUP_MEMBER gm
JOIN chat_groups g ON g.group_id = gm.group_id_FK
JOIN users u ON u.user_id = gm.user_id_FK;
GO

-- ========== FUNCTIONS ==========
CREATE FUNCTION fn_GetTotalUserMessages (@user_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @total_messages INT;
    SELECT @total_messages = COUNT(*) 
    FROM messages 
    WHERE sender_id = @user_id;
    RETURN ISNULL(@total_messages, 0);
END
GO

CREATE FUNCTION fn_GetUserUnreadMessageCount (@user_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @unread_count INT;
    SELECT @unread_count = COUNT(*) 
    FROM messages 
    WHERE receiver_id = @user_id 
      AND status != 'read' 
      AND is_deleted = 0;
    RETURN ISNULL(@unread_count, 0);
END
GO

CREATE FUNCTION fn_GetUserStatus (@user_id INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @status VARCHAR(50);
    SELECT @status = status 
    FROM users 
    WHERE user_id = @user_id;
    RETURN ISNULL(@status, 'Not Found');
END
GO

CREATE FUNCTION fn_GetGroupMemberRole (@group_id INT, @user_id INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @role VARCHAR(50);
    SELECT @role = mem_role 
    FROM GROUP_MEMBER 
    WHERE group_id_FK = @group_id AND user_id_FK = @user_id;
    RETURN ISNULL(@role, 'Not a Member');
END
GO

CREATE FUNCTION fn_IsUserOnline (@user_id INT)
RETURNS VARCHAR(20)
AS
BEGIN
    DECLARE @is_online VARCHAR(20);
    IF EXISTS (
        SELECT 1 
        FROM user_session 
        WHERE user_id_FK = @user_id 
          AND status = 'active' 
          AND logout_time IS NULL
    )
        SET @is_online = 'Online';
    ELSE
        SET @is_online = 'Offline';
    RETURN @is_online;
END
GO

CREATE FUNCTION fn_GetGroupMembers (@group_id INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        u.user_id,
        u.user_name,
        u.email,
        gm.mem_role,
        gm.joined_at
    FROM GROUP_MEMBER gm
    JOIN users u ON gm.user_id_FK = u.user_id
    WHERE gm.group_id_FK = @group_id
);
GO

CREATE FUNCTION fn_GetUserContacts (@user_id INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        u.user_id,
        u.user_name,
        u.email,
        u.status AS user_status,
        c.status AS contact_relation_status,
        c.created_at
    FROM contacts c
    JOIN users u ON c.contact_user_id = u.user_id
    WHERE c.user_id_FK = @user_id
);
GO

CREATE FUNCTION fn_GetGroupMessages (@group_id INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        gm.group_msg_id,
        gm.sender_id_FK,
        u.user_name AS sender_name,
        gm.msg_text,
        gm.sent_at
    FROM group_messages gm
    JOIN users u ON gm.sender_id_FK = u.user_id
    WHERE gm.group_id_FK = @group_id
);
GO

CREATE FUNCTION fn_GetUserSessions (@user_id INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        session_id,
        user_id_FK,
        login_time,
        logout_time,
        status
    FROM user_session
    WHERE user_id_FK = @user_id
);
GO

CREATE FUNCTION fn_GetReportsByType (@report_type VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT 
        report_id,
        type,
        generated_at
    FROM report
    WHERE type = @report_type
);
GO


-- ========== PROCEDURES ==========
CREATE PROCEDURE sp_RegisterUser
    @user_id INT,
    @email VARCHAR(255),
    @user_name VARCHAR(255),
    @password VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if user_id already exists
    IF EXISTS (SELECT 1 FROM users WHERE user_id = @user_id)
    BEGIN
        RAISERROR('Error: User ID already exists. Choose a different ID.', 16, 1);
        RETURN;
    END
    -- 2. Check if email already exists
    IF EXISTS (SELECT 1 FROM users WHERE email = @email)
    BEGIN
        RAISERROR('Error: Email address is already registered.', 16, 1);
        RETURN;
    END
    -- 3. Perform Insert with Exception Handling
    BEGIN TRY
        INSERT INTO users (user_id, email, user_name, password, status)
        VALUES (@user_id, @email, @user_name, @password, 'active');
        
        PRINT 'Success: User registered successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to register user.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_SendMessage
    @sender_id INT,
    @receiver_id INT,
    @message_text VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if sender exists and is active
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @sender_id AND status = 'active')
    BEGIN
        RAISERROR('Error: Sender does not exist or is not active.', 16, 1);
        RETURN;
    END
    -- 2. Check if receiver exists
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @receiver_id)
    BEGIN
        RAISERROR('Error: Receiver does not exist.', 16, 1);
        RETURN;
    END
    -- 3. Check if either user has blocked the other
    IF EXISTS (
        SELECT 1 FROM contacts 
        WHERE ((user_id_FK = @sender_id AND contact_user_id = @receiver_id) 
           OR (user_id_FK = @receiver_id AND contact_user_id = @sender_id))
          AND status = 'blocked'
    )
    BEGIN
        RAISERROR('Error: Cannot send message. One of the users has blocked the other.', 16, 1);
        RETURN;
    END
    -- 4. Insert Message securely
    BEGIN TRY
        INSERT INTO messages (sender_id, receiver_id, message_text, status, is_deleted)
        VALUES (@sender_id, @receiver_id, @message_text, 'sent', 0);
        
        PRINT 'Success: Message sent successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to send message.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_CreateGroup
    @group_name VARCHAR(255),
    @created_by INT
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if creator exists and is active
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @created_by AND status = 'active')
    BEGIN
        RAISERROR('Error: Creator does not exist or is not active.', 16, 1);
        RETURN;
    END
    -- 2. Create the group and automatically add creator as admin
    BEGIN TRY
        BEGIN TRANSACTION;
        -- Insert into chat_groups
        INSERT INTO chat_groups (group_name, created_by, created_at)
        VALUES (@group_name, @created_by, GETDATE());
        -- Get the newly created group ID
        DECLARE @new_group_id INT = SCOPE_IDENTITY();
        -- Insert creator into group_member as admin
        INSERT INTO GROUP_MEMBER (group_id_FK, user_id_FK, joined_at, mem_role)
        VALUES (@new_group_id, @created_by, GETDATE(), 'admin');
        COMMIT TRANSACTION;
        PRINT 'Success: Chat group created successfully and creator added as admin!';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        RAISERROR('Database Error: Failed to create chat group.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_AddGroupMember
    @group_id INT,
    @user_id INT,
    @mem_role VARCHAR(50) = 'member'
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if group exists
    IF NOT EXISTS (SELECT 1 FROM chat_groups WHERE group_id = @group_id)
    BEGIN
        RAISERROR('Error: Chat group does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if user exists and is active
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @user_id AND status = 'active')
    BEGIN
        RAISERROR('Error: User does not exist or is not active.', 16, 1);
        RETURN;
    END
    -- 3. Check if user is already a member of the group
    IF EXISTS (SELECT 1 FROM GROUP_MEMBER WHERE group_id_FK = @group_id AND user_id_FK = @user_id)
    BEGIN
        RAISERROR('Error: User is already a member of this group.', 16, 1);
        RETURN;
    END
    -- 4. Insert member into the group securely
    BEGIN TRY
        INSERT INTO GROUP_MEMBER (group_id_FK, user_id_FK, joined_at, mem_role)
        VALUES (@group_id, @user_id, GETDATE(), @mem_role);
        
        PRINT 'Success: User added to the group successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to add member to the group.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_SendGroupMessage
    @group_id INT,
    @sender_id INT,
    @msg_text VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if sender exists and is active
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @sender_id AND status = 'active')
    BEGIN
        RAISERROR('Error: Sender does not exist or is not active.', 16, 1);
        RETURN;
    END
    -- 2. Check if group exists
    IF NOT EXISTS (SELECT 1 FROM chat_groups WHERE group_id = @group_id)
    BEGIN
        RAISERROR('Error: Chat group does not exist.', 16, 1);
        RETURN;
    END
    -- 3. Check if sender is a member of the group
    IF NOT EXISTS (SELECT 1 FROM GROUP_MEMBER WHERE group_id_FK = @group_id AND user_id_FK = @sender_id)
    BEGIN
        RAISERROR('Error: You must be a member of this group to send messages.', 16, 1);
        RETURN;
    END
    -- 4. Insert Group Message securely
    BEGIN TRY
        INSERT INTO group_messages (group_id_FK, sender_id_FK, msg_text, is_deleted, sent_at)
        VALUES (@group_id, @sender_id, @msg_text, 0, GETDATE());
        
        PRINT 'Success: Group message sent successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to send group message.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_UpdateContactStatus
    @contact_id INT,
    @new_status VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Validate status value
    IF @new_status NOT IN ('accepted', 'blocked', 'pending', 'rejected')
    BEGIN
        RAISERROR('Error: Invalid status value. Allowed values are accepted, blocked, pending, or rejected.', 16, 1);
        RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM contacts WHERE contact_id = @contact_id)
    BEGIN
        RAISERROR('Error: Contact request ID does not exist.', 16, 1);
        RETURN;
    END
    BEGIN TRY
        UPDATE contacts 
        SET status = @new_status 
        WHERE contact_id = @contact_id;
        
        PRINT 'Success: Contact status updated successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to update contact status.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_DeleteMessage
    @message_id INT,
    @user_id INT
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if message exists
    IF NOT EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id)
    BEGIN
        RAISERROR('Error: Message does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if the user is the actual sender of the message
    IF NOT EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id AND sender_id = @user_id)
    BEGIN
        RAISERROR('Error: Unauthorized. You can only delete messages that you sent.', 16, 1);
        RETURN;
    END
    -- 3. Check if message is already deleted
    IF EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id AND is_deleted = 1)
    BEGIN
        RAISERROR('Error: This message is already deleted.', 16, 1);
        RETURN;
    END
    -- 4. Perform soft delete securely
    BEGIN TRY
        UPDATE messages 
        SET is_deleted = 1, status = 'deleted'
        WHERE message_id = @message_id;
        
        PRINT 'Success: Message deleted successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to delete message.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_ManageUserSession
    @session_id INT,
    @new_status VARCHAR(50) = 'closed'
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Validate status value
    IF @new_status NOT IN ('closed', 'expired', 'terminated')
    BEGIN
        RAISERROR('Error: Invalid session status. Allowed values are closed, expired, or terminated.', 16, 1);
        RETURN;
    END
    -- 2. Check if session exists
    IF NOT EXISTS (SELECT 1 FROM user_session WHERE session_id = @session_id)
    BEGIN
        RAISERROR('Error: Session ID does not exist.', 16, 1);
        RETURN;
    END
    -- 3. Check if session is already closed/inactive
    IF EXISTS (SELECT 1 FROM user_session WHERE session_id = @session_id AND logout_time IS NOT NULL AND status != 'active')
    BEGIN
        RAISERROR('Error: This session is already closed or inactive.', 16, 1);
        RETURN;
    END
    -- 4. Update session details securely
    BEGIN TRY
        UPDATE user_session 
        SET logout_time = GETDATE(), 
            status = @new_status 
        WHERE session_id = @session_id;
        
        PRINT 'Success: User session successfully closed/updated!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to update user session.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_RemoveGroupMember
    @group_id INT,
    @user_id INT
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if group exists
    IF NOT EXISTS (SELECT 1 FROM chat_groups WHERE group_id = @group_id)
    BEGIN
        RAISERROR('Error: Chat group does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if user is actually a member of the group
    IF NOT EXISTS (SELECT 1 FROM GROUP_MEMBER WHERE group_id_FK = @group_id AND user_id_FK = @user_id)
    BEGIN
        RAISERROR('Error: User is not a member of this group.', 16, 1);
        RETURN;
    END
    -- 3. Remove member securely
    BEGIN TRY
        DELETE FROM GROUP_MEMBER 
        WHERE group_id_FK = @group_id AND user_id_FK = @user_id;
        
        PRINT 'Success: Member removed from the group successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to remove member from the group.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_UpdateGroupName
    @group_id INT,
    @user_id INT,
    @new_group_name VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if group exists
    IF NOT EXISTS (SELECT 1 FROM chat_groups WHERE group_id = @group_id)
    BEGIN
        RAISERROR('Error: Chat group does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if user is an admin of the group
    IF NOT EXISTS (
        SELECT 1 FROM GROUP_MEMBER 
        WHERE group_id_FK = @group_id 
          AND user_id_FK = @user_id 
          AND mem_role = 'admin'
    )
    BEGIN
        RAISERROR('Error: Unauthorized. Only group admins can update the group name.', 16, 1);
        RETURN;
    END
    -- 3. Update group name securely
    BEGIN TRY
        UPDATE chat_groups 
        SET group_name = @new_group_name 
        WHERE group_id = @group_id;
        
        PRINT 'Success: Group name updated successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to update group name.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_EditMessage
    @message_id INT,
    @user_id INT,
    @new_message_text VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if message exists
    IF NOT EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id)
    BEGIN
        RAISERROR('Error: Message does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if the user is the actual sender of the message
    IF NOT EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id AND sender_id = @user_id)
    BEGIN
        RAISERROR('Error: Unauthorized. You can only edit messages that you sent.', 16, 1);
        RETURN;
    END
    -- 3. Check if message is already deleted
    IF EXISTS (SELECT 1 FROM messages WHERE message_id = @message_id AND is_deleted = 1)
    BEGIN
        RAISERROR('Error: Cannot edit a message that has been deleted.', 16, 1);
        RETURN;
    END
    -- 4. Update message text securely
    BEGIN TRY
        UPDATE messages 
        SET message_text = @new_message_text, 
            status = 'edited'
        WHERE message_id = @message_id;
        
        PRINT 'Success: Message edited successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to edit message.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_ChangePassword
    @user_id INT,
    @old_password VARCHAR(255),
    @new_password VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if user exists
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @user_id)
    BEGIN
        RAISERROR('Error: User ID does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if old password is correct
    IF NOT EXISTS (SELECT 1 FROM users WHERE user_id = @user_id AND password = @old_password)
    BEGIN
        RAISERROR('Error: Incorrect old password provided.', 16, 1);
        RETURN;
    END
    -- 3. Check if new password is same as old password
    IF @old_password = @new_password
    BEGIN
        RAISERROR('Error: New password cannot be the same as the old password.', 16, 1);
        RETURN;
    END
    -- 4. Update password securely
    BEGIN TRY
        UPDATE users 
        SET password = @new_password 
        WHERE user_id = @user_id
        PRINT 'Success: Password changed successfully!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to change password.', 16, 1);
    END CATCH
END
GO

CREATE PROCEDURE sp_LeaveGroup
    @group_id INT,
    @user_id INT
AS
BEGIN
    SET NOCOUNT ON;
    -- 1. Check if group exists
    IF NOT EXISTS (SELECT 1 FROM chat_groups WHERE group_id = @group_id)
    BEGIN
        RAISERROR('Error: Chat group does not exist.', 16, 1);
        RETURN;
    END
    -- 2. Check if user is a member of the group
    IF NOT EXISTS (SELECT 1 FROM GROUP_MEMBER WHERE group_id_FK = @group_id AND user_id_FK = @user_id)
    BEGIN
        RAISERROR('Error: You are not a member of this group.', 16, 1);
        RETURN;
    END
    -- 3. Leave group securely
    BEGIN TRY
        DELETE FROM GROUP_MEMBER 
        WHERE group_id_FK = @group_id AND user_id_FK = @user_id;
        
        PRINT 'Success: You have successfully left the group!';
    END TRY
    BEGIN CATCH
        RAISERROR('Database Error: Failed to leave the group.', 16, 1);
    END CATCH
END
GO


-- ========== TRIGGER ==========
CREATE TRIGGER trg_NoSelfContact ON contacts
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE user_id_FK = contact_user_id)
    BEGIN
        RAISERROR('Error: You cannot add yourself as a contact.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO

-- ========== TEST QUERIES (some show "Error:" on purpose to test validation) ==========
SELECT * FROM vw_GroupMembers;
GO
--TESTING
SELECT dbo.fn_GetTotalUserMessages(1) AS TotalMessagesByAli;
SELECT dbo.fn_GetTotalUserMessages(3) AS TotalMessagesByUser3;
GO

--TESTING
SELECT dbo.fn_GetUserUnreadMessageCount(2) AS UnreadMessagesForUser2;
GO

--TESTING
SELECT dbo.fn_GetUserStatus(1) AS User1Status;
SELECT dbo.fn_GetUserStatus(3) AS User3Status;
GO

--TESTING
SELECT dbo.fn_GetGroupMemberRole(1, 1) AS User1RoleInGroup1;
SELECT dbo.fn_GetGroupMemberRole(1, 3) AS User3RoleInGroup1;
GO

--TESTING
SELECT dbo.fn_IsUserOnline(1) AS User1OnlineStatus;
SELECT dbo.fn_IsUserOnline(2) AS User2OnlineStatus;
GO

--TESTING
SELECT * FROM dbo.fn_GetGroupMembers(1);
SELECT * FROM dbo.fn_GetGroupMembers(1) 
WHERE mem_role = 'admin';
GO

--TESTING
SELECT * FROM dbo.fn_GetUserContacts(1);
SELECT user_name, email FROM dbo.fn_GetUserContacts(2) 
WHERE contact_relation_status = 'accepted';
GO

--TESTING
SELECT * FROM dbo.fn_GetGroupMessages(1);
SELECT sender_name, msg_text, sent_at FROM dbo.fn_GetGroupMessages(2);
GO

--TESTING
SELECT * FROM dbo.fn_GetUserSessions(1);
SELECT session_id, login_time, status FROM dbo.fn_GetUserSessions(2) 
WHERE status = 'active';
GO

--TESTING
SELECT * FROM dbo.fn_GetReportsByType('Spam Reports');
SELECT report_id, generated_at FROM dbo.fn_GetReportsByType('Security Audit');
GO

-- Test 1: Successful Registration
EXEC sp_RegisterUser 
    @user_id = 21, 
    @email = 'zohaib@example.com', 
    @user_name = 'zohaib_k', 
    @password = 'pass_hash_21';
-- Test 2: Validation Check (Duplicate Email - 'ali@example.com' already exists)
EXEC sp_RegisterUser 
    @user_id = 22, 
    @email = 'ali@example.com', 
    @user_name = 'ali_duplicate', 
    @password = 'pass_hash_22';
GO

-- Test 1: Successful Message Sending (User 1 to User 2)
EXEC sp_SendMessage 
    @sender_id = 1, 
    @receiver_id = 2, 
    @message_text = 'Hey Sara, are we still on for today?';
-- Test 2: Validation Check (Blocked users check - User 3 and User 5 are blocked in sample data)
EXEC sp_SendMessage 
    @sender_id = 3, 
    @receiver_id = 5, 
    @message_text = 'Can you read this?';
GO

--TESTING
-- Test 1: Successful Group Creation (User 1 creates 'AI Innovators')
EXEC sp_CreateGroup 
    @group_name = 'AI Innovators', 
    @created_by = 1;
-- Test 2: Validation Check (Inactive user trying to create a group - User 3 is inactive)
EXEC sp_CreateGroup 
    @group_name = 'Secret Club', 
    @created_by = 3;
GO

--TESTING
-- Test 1: Successful Addition (Add User 3 to Group 1 as a member)
EXEC sp_AddGroupMember 
    @group_id = 1, 
    @user_id = 3, 
    @mem_role = 'member';
-- Test 2: Validation Check (User is already in Group 1 - User 2 is already a member)
EXEC sp_AddGroupMember 
    @group_id = 1, 
    @user_id = 2, 
    @mem_role = 'member';
GO

--TESTING
-- Test 1: Successful Group Message (User 1 sends a message in Group 1, where they are a member)
EXEC sp_SendGroupMessage 
    @group_id = 1, 
    @sender_id = 1, 
    @msg_text = 'Hello team, let us review the new project deliverables.';
-- Test 2: Validation Check (User 3 tries to message Group 1, but is not a member)
EXEC sp_SendGroupMessage 
    @group_id = 1, 
    @sender_id = 3, 
    @msg_text = 'Can I send this message?';
GO

--TESTING
-- Test 1: Successful 
EXEC sp_UpdateContactStatus 
    @contact_id = 2, 
    @new_status = 'accepted';
-- Test 2: Validation Check 
EXEC sp_UpdateContactStatus 
    @contact_id = 2, 
    @new_status = 'super_status';
GO

--TESTING
-- Test 1: Successful Deletion
EXEC sp_DeleteMessage 
    @message_id = 1, 
    @user_id = 1;
-- Test 2: Validation Check
EXEC sp_DeleteMessage 
    @message_id = 2, 
    @user_id = 1;
GO

--TESTING
-- Test 1: Successful Session Close 
EXEC sp_ManageUserSession 
    @session_id = 3, 
    @new_status = 'closed';
-- Test 2: Validation Check
EXEC sp_ManageUserSession 
    @session_id = 1, 
    @new_status = 'closed';
GO

--TESTING
-- Test 1: Successful Removal (Remove User 2 from Group 1)
EXEC sp_RemoveGroupMember 
    @group_id = 1, 
    @user_id = 2;
-- Test 2: Validation Check (User 3 is not in Group 1)
EXEC sp_RemoveGroupMember 
    @group_id = 1, 
    @user_id = 3;
GO

--TESTING
-- Test 1: Successful Update (User 1 is admin of Group 1, changing name to 'Project Omega')
EXEC sp_UpdateGroupName 
    @group_id = 1, 
    @user_id = 1, 
    @new_group_name = 'Project Omega';
-- Test 2: Validation Check (User 2 is a normal member of Group 1, not an admin, so it will fail)
EXEC sp_UpdateGroupName 
    @group_id = 1, 
    @user_id = 2, 
    @new_group_name = 'Hacked Group';
GO

--TESTING
-- Test 1: Successful Edit 
EXEC sp_EditMessage 
    @message_id = 2, 
    @user_id = 2, 
    @new_message_text = 'Hello Ali, I am doing fantastic and working hard!';
-- Test 2: Validation Check 
EXEC sp_EditMessage 
    @message_id = 2, 
    @user_id = 1, 
    @new_message_text = 'Trying to change someone else message!';
GO

--TESTING
-- Test 1: Successful Password Change 
EXEC sp_ChangePassword 
    @user_id = 1, 
    @old_password = 'pass_hash_1', 
    @new_password = 'new_secure_pass_1';
-- Test 2: Validation Check
EXEC sp_ChangePassword 
    @user_id = 2, 
    @old_password = 'wrong_password', 
    @new_password = 'another_pass_2';
GO

--TESTING
-- Test 1: Successful Leave 
EXEC sp_LeaveGroup 
    @group_id = 2, 
    @user_id = 2;
-- Test 2: Validation Check
EXEC sp_LeaveGroup 
    @group_id = 1, 
    @user_id = 3;
GO

