/*
    AITOOL — tables the addon keeps in the company database.

    The addon creates these on first use, which needs CREATE TABLE on the database and ALTER
    on the dbo schema. Plenty of installations do not grant that to the login the ERP connects
    with, and until this script existed the only way to find out was a write that went through
    with no audit line behind it. Run this once, as db_owner, and the addon needs no DDL rights
    at runtime: the IF NOT EXISTS checks pass and nothing is created.

    Run against the company database (PRI<CompanyCode>), once per company.
    Idempotent: safe to run again after an upgrade.

    The setup leaves it next to the addon, in <SG100>\Config\<EV|LE|LP>\Extensions\AITOOL\sql\.
    From that folder:
        sqlcmd -S <server> -d PRI<CompanyCode> -i AI_Schema.sql
*/

SET NOCOUNT ON;
GO

/*
    One row: whether the company already used AITOOL 2.27.0 or earlier, and when it started its 90
    days. It comes first because the tables below, already there, are what says that it did.
*/
IF OBJECT_ID('dbo.AI_Licence', 'U') IS NULL
    CREATE TABLE dbo.AI_Licence (
        Id TINYINT NOT NULL PRIMARY KEY CHECK (Id = 1),
        UsedBefore BIT NOT NULL,
        SeenAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        TrialStartedAt DATETIME2 NULL,
        TrialStartedBy NVARCHAR(100) NULL
    );
GO
IF NOT EXISTS (SELECT 1 FROM dbo.AI_Licence)
    INSERT INTO dbo.AI_Licence (Id, UsedBefore)
    SELECT 1, CASE WHEN EXISTS (SELECT 1 FROM sys.tables WHERE name IN ('AI_AuditLog', 'AI_ChatSessions')) THEN 1 ELSE 0 END;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_ChatSessions')
BEGIN
    CREATE TABLE AI_ChatSessions (
        Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
        UserId NVARCHAR(100) NOT NULL,
        CompanyCode NVARCHAR(20) NOT NULL,
        Title NVARCHAR(200) NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
        UpdatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
        IsPinned BIT NOT NULL DEFAULT 0
    );
    CREATE INDEX IX_ChatSessions_User ON AI_ChatSessions(UserId, CompanyCode, UpdatedAt DESC);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_ChatMessages')
BEGIN
    CREATE TABLE AI_ChatMessages (
        Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
        SessionId UNIQUEIDENTIFIER NOT NULL,
        Role NVARCHAR(20) NOT NULL,
        Content NVARCHAR(MAX) NOT NULL,
        Timestamp DATETIME2 NOT NULL DEFAULT GETDATE(),
        UsedInContext BIT NOT NULL DEFAULT 1,
        FOREIGN KEY (SessionId) REFERENCES AI_ChatSessions(Id) ON DELETE CASCADE
    );
    CREATE INDEX IX_ChatMessages_Session ON AI_ChatMessages(SessionId, Timestamp);
END
GO

/*
    Every ERP write the assistant performs is recorded here, successes and refusals alike.
    The addon never updates or deletes a row, which is why the grants below are narrower for
    this table than for the two above.
*/
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_AuditLog')
BEGIN
    CREATE TABLE AI_AuditLog (
        Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
        Timestamp DATETIME2 NOT NULL DEFAULT GETDATE(),
        UserId NVARCHAR(100) NOT NULL,
        CompanyCode NVARCHAR(20) NOT NULL,
        ToolName NVARCHAR(100) NOT NULL,
        Summary NVARCHAR(400) NOT NULL,
        Success BIT NOT NULL,
        Detail NVARCHAR(MAX) NULL,
        SessionId UNIQUEIDENTIFIER NULL
    );
    CREATE INDEX IX_AuditLog_Company ON AI_AuditLog(CompanyCode, Timestamp DESC);
END

/*
    What the window automation learned, shared by the workstations of this company: which
    field, grid column or ERP function a wording means. Names and captions only, never the
    values typed. Without this table each workstation keeps what it learned to itself.
*/
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_AutomationKnowledge')
BEGIN
    CREATE TABLE AI_AutomationKnowledge (
        Window NVARCHAR(150) NOT NULL,
        Kind NVARCHAR(10) NOT NULL,
        Asked NVARCHAR(200) NOT NULL,
        Label NVARCHAR(300) NULL,
        Name NVARCHAR(200) NULL,
        Hits INT NOT NULL DEFAULT 0,
        LastUsed DATETIME2 NOT NULL DEFAULT GETDATE(),
        Avoid NVARCHAR(MAX) NULL,
        ByUser BIT NOT NULL DEFAULT 0,
        UpdatedBy NVARCHAR(100) NULL,
        CONSTRAINT PK_AI_AutomationKnowledge PRIMARY KEY (Window, Kind, Asked)
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_Recipes')
BEGIN
    CREATE TABLE AI_Recipes (
        RecipeKey NVARCHAR(300) NOT NULL,
        Template NVARCHAR(500) NOT NULL,
        Steps NVARCHAR(MAX) NOT NULL,
        Uses INT NOT NULL DEFAULT 1,
        LastUsed DATETIME2 NOT NULL DEFAULT GETDATE(),
        UpdatedBy NVARCHAR(100) NULL,
        CONSTRAINT PK_AI_Recipes PRIMARY KEY (RecipeKey)
    );
END

/*
    The shared inbox of supplier documents: the original file once, and one row per document.
    What was taken out is deleted after 30 days; what was posted, after 90, once the ERP keeps
    the original as an attachment.
*/
IF OBJECT_ID('dbo.AI_InboxFiles', 'U') IS NULL
    CREATE TABLE AI_InboxFiles (
        Id UNIQUEIDENTIFIER NOT NULL PRIMARY KEY,
        CompanyCode NVARCHAR(20) NOT NULL,
        Hash CHAR(64) NOT NULL,
        Content VARBINARY(MAX) NOT NULL,
        Pages VARBINARY(MAX) NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        CONSTRAINT UQ_AI_InboxFiles UNIQUE (CompanyCode, Hash)
    );
IF OBJECT_ID('dbo.AI_Inbox', 'U') IS NULL
BEGIN
    CREATE TABLE AI_Inbox (
        Id NVARCHAR(16) NOT NULL PRIMARY KEY,
        CompanyCode NVARCHAR(20) NOT NULL,
        FileId UNIQUEIDENTIFIER NOT NULL REFERENCES AI_InboxFiles(Id),
        FileName NVARCHAR(150) NOT NULL,
        Part INT NOT NULL,
        Parts INT NOT NULL,
        State NVARCHAR(12) NOT NULL,
        StateBefore NVARCHAR(12) NULL,
        Missing NVARCHAR(200) NULL,
        Problems INT NOT NULL DEFAULT 0,
        Kind NVARCHAR(12) NULL,
        Supplier NVARCHAR(200) NULL,
        SupplierCode NVARCHAR(20) NULL,
        SupplierTaxId NVARCHAR(30) NULL,
        Number NVARCHAR(80) NULL,
        DocDate DATE NULL,
        DueDate DATE NULL,
        Total DECIMAL(18,2) NULL,
        Currency NVARCHAR(10) NULL,
        PostedAs NVARCHAR(60) NULL,
        Attached BIT NOT NULL DEFAULT 0,
        SharedBy NVARCHAR(100) NULL,
        SharedWith NVARCHAR(400) NULL,
        Detail NVARCHAR(MAX) NULL,
        Thumb VARBINARY(MAX) NULL,
        CreatedBy NVARCHAR(100) NOT NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        UpdatedBy NVARCHAR(100) NULL,
        UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        OpenTicket UNIQUEIDENTIFIER NULL,
        OpenBy NVARCHAR(100) NULL,
        OpenAt DATETIME2 NULL,
        SeenAt DATETIME2 NULL,
        SavingAt DATETIME2 NULL
    );
    CREATE INDEX IX_AI_Inbox_State ON AI_Inbox(CompanyCode, State, UpdatedAt DESC);
    CREATE INDEX IX_AI_Inbox_Supplier ON AI_Inbox(CompanyCode, SupplierTaxId);
END

-- What each user may do with the assistant (Definições > Permissões). SubjectKind is 'everyone',
-- 'profile' or 'user'; Subject is the code of the ERP profile or user, empty for everyone. While
-- the table is empty nothing is restricted but personnel data (hr_data), which starts blocked.
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AI_Permissions')
BEGIN
    CREATE TABLE AI_Permissions (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        SubjectKind NVARCHAR(10) NOT NULL,
        Subject NVARCHAR(100) NOT NULL,
        Capability NVARCHAR(40) NOT NULL,
        Allowed BIT NOT NULL,
        UpdatedBy NVARCHAR(100) NOT NULL,
        UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        CONSTRAINT UQ_AI_Permissions UNIQUE (SubjectKind, Subject, Capability)
    );
END

-- Upgrade guards: a table created by an earlier version of this script gains the columns a
-- newer addon build writes. Idempotent; only nullable/defaulted columns are ever listed.
IF COL_LENGTH('dbo.AI_ChatSessions','UpdatedAt') IS NULL
    ALTER TABLE AI_ChatSessions ADD UpdatedAt DATETIME2 NOT NULL DEFAULT GETDATE();
IF COL_LENGTH('dbo.AI_ChatSessions','IsPinned') IS NULL
    ALTER TABLE AI_ChatSessions ADD IsPinned BIT NOT NULL DEFAULT 0;
IF COL_LENGTH('dbo.AI_ChatMessages','Timestamp') IS NULL
    ALTER TABLE AI_ChatMessages ADD Timestamp DATETIME2 NOT NULL DEFAULT GETDATE();
IF COL_LENGTH('dbo.AI_ChatMessages','UsedInContext') IS NULL
    ALTER TABLE AI_ChatMessages ADD UsedInContext BIT NOT NULL DEFAULT 1;
IF COL_LENGTH('dbo.AI_AuditLog','Detail') IS NULL
    ALTER TABLE AI_AuditLog ADD Detail NVARCHAR(MAX) NULL;
IF COL_LENGTH('dbo.AI_AuditLog','SessionId') IS NULL
    ALTER TABLE AI_AuditLog ADD SessionId UNIQUEIDENTIFIER NULL;
IF COL_LENGTH('dbo.AI_AutomationKnowledge','ByUser') IS NULL
    ALTER TABLE AI_AutomationKnowledge ADD ByUser BIT NOT NULL DEFAULT 0;
GO

/*
    Minimum rights the addon needs once the tables exist. Replace the principal with the login
    the ERP connects with, then uncomment.

    No DDL is required after this point.
*/
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.AI_ChatSessions TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.AI_ChatMessages TO [<erp_login>];
-- GRANT SELECT, INSERT                 ON dbo.AI_AuditLog     TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.AI_Recipes      TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE         ON dbo.AI_AutomationKnowledge TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.AI_Inbox        TO [<erp_login>];
-- GRANT SELECT, INSERT, DELETE         ON dbo.AI_InboxFiles   TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.AI_Permissions  TO [<erp_login>];
-- GRANT SELECT, INSERT, UPDATE         ON dbo.AI_Licence      TO [<erp_login>];
GO
