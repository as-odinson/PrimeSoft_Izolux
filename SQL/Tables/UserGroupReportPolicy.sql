-- Optional report synchronization; absence of a row means disabled
IF OBJECT_ID(N'dbo.UserGroupReportPolicy', N'U') IS NULL
BEGIN
  CREATE TABLE dbo.UserGroupReportPolicy
  (
    idUserGroup int NOT NULL PRIMARY KEY,
    bSyncReports bit NOT NULL DEFAULT (0),
    CONSTRAINT FK_UserGroupReportPolicy_Group FOREIGN KEY (idUserGroup)
      REFERENCES dbo.UserGroups(ID) ON DELETE CASCADE
  );
END;
