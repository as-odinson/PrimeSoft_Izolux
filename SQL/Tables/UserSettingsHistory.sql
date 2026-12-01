-- Run in the intended database before deploying the updated UserSettings page.
-- No existing permissions or group memberships are changed.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
IF OBJECT_ID(N'dbo.UserSettingsHistory', N'U') IS NULL
BEGIN
  CREATE TABLE dbo.UserSettingsHistory
  (
    ID bigint IDENTITY(1,1) NOT NULL PRIMARY KEY,
    idUser int NOT NULL,
    CreatedAt datetime2(3) NOT NULL DEFAULT SYSDATETIME(),
    Reason nvarchar(200) NOT NULL,
    Payload nvarchar(max) NOT NULL
  );
  CREATE INDEX IX_UserSettingsHistory_User ON dbo.UserSettingsHistory(idUser, ID DESC);
END;
COMMIT;
