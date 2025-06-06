/*********************************************************************************************************************/
/*
applicationdetails
axismessengerrequest
checkermaster
departmentvertical
deviationappsecvarequest
deviationbasiccaselist
deviationbasicdetaillist
deviationbasicrequest
deviationtechnicaldetaillist
deviationuserdetaillist
enduserlicensedetails
enduserlicenserequest
groupapprovermaster
groupapprovers
infradetails
infrarequest
infratemplatedetails
mailgroup
mailtemplate
masterdata
projectattachment
softwaremaster
useraccessrequest
usersaccessmaster

*/
/***************************/
/*
groupapprovedlist
groupApproverQueryList
groupapproverrejectedlist
myGroupApproverQueryList

*/

/***************************/
/*
checkermasterMultipleInsert
checkermasterUpdateInsert
DepartmentVerticalMultiInsert
DepartmentVerticalUpdateInsert
GroupApproversMasterMultipleInsert
GroupApproversMasterUpdateInsert
UpdateRemainingQuota
UsersAccessMasterMultiInsert
UsersAccessMasterUpdateInsert
*/

/***************************/
/*
Request Related Tables
axismessengerrequest
deviationappsecvarequest
deviationbasiccaselist
deviationbasicdetaillist
deviationbasicrequest
deviationtechnicaldetaillist
deviationuserdetaillist
enduserlicensedetails
enduserlicenserequest
groupapprovers
infradetails
infrarequest
projectattachment
useraccessrequest
usersaccessmaster

*/
/*********************************************************************************************************************/

CREATE TABLE [oas].[applicationdetails] (
    [Id]              INT           IDENTITY (1, 1) NOT NULL,
    [projectname]     VARCHAR (255) NULL,
    [projectinitdate] DATETIME2 (7) NULL,
    [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_applicationdetails_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_applicationdetails_updatedat] DEFAULT (getdate()) NULL,
    [rmname]          VARCHAR (255) NULL,
    [groupdept]       VARCHAR (255) NULL,
    [projectcode]     VARCHAR (50)  NULL,
    [projectcategory] VARCHAR (255) NULL,
    [employeeid]      VARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[axismessengerrequest] (
    [Id]             INT           IDENTITY (1, 1) NOT NULL,
    [requestid]      INT           NULL,
    [mailto]         VARCHAR (255) NULL,
    [mailfrom]       VARCHAR (255) NULL,
    [deptid]         VARCHAR (50)  NULL,
    [currentgroupid] VARCHAR (50)  NULL,
    [requestonquota] INT           NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[checkermaster] (
    [Id]         INT           IDENTITY (1, 1) NOT NULL,
    [groupid]    VARCHAR (255) NULL,
    [employeeid] VARCHAR (50)  NULL,
    [groupmail]  VARCHAR (255) NULL,
    [memotype]   VARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[departmentvertical] (
    [Id]             INT           IDENTITY (1, 1) NOT NULL,
    [deptid]         VARCHAR (50)  NULL,
    [deptname]       VARCHAR (255) NULL,
    [deptapprover]   VARCHAR (255) NULL,
    [quota]          INT           NULL,
    [createdat]      DATETIME      CONSTRAINT [DEFAULT_departmentvertical_createdat] DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME      CONSTRAINT [DEFAULT_departmentvertical_updatedat] DEFAULT (getdate()) NOT NULL,
    [remainingquota] INT           NULL,
    [deptkey]        VARCHAR (50)  NULL,
    [designation]    VARCHAR (255) NULL,
    CONSTRAINT [PK_departmentvertical] PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[deviationappsecvarequest] (
    [Id]                     INT           IDENTITY (1, 1) NOT NULL,
    [requestid]              INT           NULL,
    [subcategory]            VARCHAR (50)  NULL,
    [applicationname]        VARCHAR (255) NULL,
    [applicationversion]     VARCHAR (50)  NULL,
    [applicationcode]        VARCHAR (50)  NULL,
    [applicationcategory]    VARCHAR (50)  NULL,
    [applicationstatus]      VARCHAR (50)  NULL,
    [applicationtype]        VARCHAR (50)  NULL,
    [applicationnetworktype] VARCHAR (50)  NULL,
    [iscustomerdatastore]    BIT           NULL,
    [iscarddatastore]        BIT           NULL,
    [istransactionsstore]    BIT           NULL,
    [requestfor]             VARCHAR (20)  NULL,
    [businessunit]           VARCHAR (255) NULL,
    [itgroup]                VARCHAR (50)  NULL,
    [businessownser]         VARCHAR (50)  NULL,
    [businessemailid]        VARCHAR (50)  NULL,
    [businessusers]          VARCHAR (255) NULL,
    [applicationowner]       VARCHAR (50)  NULL,
    [applicationemailid]     VARCHAR (50)  NULL,
    [vendorcontactname]      VARCHAR (50)  NULL,
    [vendoremailid]          VARCHAR (50)  NULL,
    [browserslist]           VARCHAR (255) NULL,
    [outofscopemodules]      VARCHAR (255) NULL,
    [inscopemodules]         VARCHAR (255) NULL,
    [uatappurl]              VARCHAR (255) NULL,
    [issecuritytesting]      BIT           NULL,
    [uatsignoffdate]         DATETIME      NULL,
    [golivedate]             DATETIME      NULL,
    [applicationhosting]     VARCHAR (255) NULL,
    CONSTRAINT [PK_deviationappsecvarequest] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationappsecvarequest_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[deviationbasicrequest] (
    [Id]                       INT           IDENTITY (1, 1) NOT NULL,
    [requestid]                INT           NULL,
    [subcategory]              VARCHAR (50)  NULL,
    [projectgroup]             VARCHAR (255) NULL,
    [projectid]                VARCHAR (50)  NULL,
    [projectname]              VARCHAR (255) NULL,
    [deviationtype]            VARCHAR (50)  NULL,
    [businessdepartment]       VARCHAR (255) NULL,
    [applicationname]          VARCHAR (255) NULL,
    [applicationstatus]        VARCHAR (50)  NULL,
    [applicationoverview]      VARCHAR (MAX) NULL,
    [existingbusinesscontrols] VARCHAR (MAX) NULL,
    [businessjustification]    VARCHAR (MAX) NULL,
    CONSTRAINT [PK_deviationbasicrequest] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationbasicrequest_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[deviationbasiccaselist] (
    [Id]                  INT           IDENTITY (1, 1) NOT NULL,
    [deviationrequestid]  INT           NULL,
    [requestid]           INT           NULL,
    [worstcasescenario]   VARCHAR (MAX) NULL,
    [financialimpactcase] VARCHAR (MAX) NULL,
    CONSTRAINT [PK_deviationbasiccaselist] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationbasiccaselist_deviationbasicrequest] FOREIGN KEY ([deviationrequestid]) REFERENCES [oas].[deviationbasicrequest] ([Id]),
    CONSTRAINT [FK_deviationbasiccaselist_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[deviationbasicdetaillist] (
    [Id]                   INT           IDENTITY (1, 1) NOT NULL,
    [deviationrequestid]   INT           NULL,
    [requestid]            INT           NULL,
    [deviationstandards]   VARCHAR (255) NULL,
    [deviationdescription] VARCHAR (255) NULL,
    [deviationreason]      VARCHAR (255) NULL,
    [riskdescription]      VARCHAR (255) NULL,
    [compensatorycontrols] VARCHAR (255) NULL,
    [timelines]            VARCHAR (50)  NULL,
    [deviationenddate]     DATETIME2 (7) NULL,
    [risklevel]            VARCHAR (50)  NULL,
    CONSTRAINT [PK_deviationbasicdetaillist] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationbasicdetaillist_deviationbasicrequest] FOREIGN KEY ([deviationrequestid]) REFERENCES [oas].[deviationbasicrequest] ([Id]),
    CONSTRAINT [FK_deviationbasicdetaillist_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[deviationtechnicaldetaillist] (
    [Id]                 INT           IDENTITY (1, 1) NOT NULL,
    [deviationrequestid] INT           NULL,
    [requestid]          INT           NULL,
    [infrastructure]     VARCHAR (255) NULL,
    [platform]           VARCHAR (255) NULL,
    [ipaddress]          VARCHAR (50)  NULL,
    [servicepackinfo]    VARCHAR (255) NULL,
    [noofservers]        VARCHAR (20)  NULL,
    CONSTRAINT [PK_deviationtechnicaldetaillist] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationtechnicaldetaillist_deviationappsecvarequest] FOREIGN KEY ([deviationrequestid]) REFERENCES [oas].[deviationappsecvarequest] ([Id]),
    CONSTRAINT [FK_deviationtechnicaldetaillist_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[deviationuserdetaillist] (
    [Id]                 INT           IDENTITY (1, 1) NOT NULL,
    [deviationrequestid] INT           NULL,
    [requestid]          INT           NULL,
    [userrole]           VARCHAR (50)  NULL,
    [username]           VARCHAR (255) NULL,
    [userpassword]       VARCHAR (50)  NULL,
    CONSTRAINT [PK_deviationuserdetaillist] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_deviationuserdetaillist_deviationappsecvarequest] FOREIGN KEY ([deviationrequestid]) REFERENCES [oas].[deviationappsecvarequest] ([Id]),
    CONSTRAINT [FK_deviationuserdetaillist_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[enduserlicenserequest] (
    [Id]             INT          IDENTITY (1, 1) NOT NULL,
    [requestid]      INT          NULL,
    [costacceptance] BIT          NULL,
    [totalprice]     FLOAT (53)   NULL,
    [currentgroupid] VARCHAR (50) NULL,
    CONSTRAINT [PK_enduserlicenserequest] PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[enduserlicensedetails] (
    [Id]               INT           IDENTITY (1, 1) NOT NULL,
    [enduserrequestid] INT           NULL,
    [requestid]        INT           NULL,
    [userid]           VARCHAR (50)  NULL,
    [username]         VARCHAR (255) NULL,
    [userdepartment]   VARCHAR (255) NULL,
    [licensedate]      DATETIME      DEFAULT (getdate()) NULL,
    [hostname]         VARCHAR (255) NULL,
    [Ipaddress]        VARCHAR (50)  NULL,
    [software]         VARCHAR (255) NULL,
    [unitprice]        FLOAT (53)    NULL,
    CONSTRAINT [PK_enduserlicensedetails] PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([enduserrequestid]) REFERENCES [oas].[enduserlicenserequest] ([Id]),
    CONSTRAINT [FK_enduserlicensedetails_request] FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[groupapprovermaster] (
    [Id]         INT           IDENTITY (1, 1) NOT NULL,
    [memotype]   VARCHAR (50)  NULL,
    [groupid]    VARCHAR (255) NULL,
    [employeeid] VARCHAR (50)  NULL,
    [sequenceid] INT           NULL,
    [actions]    VARCHAR (255) NULL,
    [groupmail]  VARCHAR (255) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[groupapprovers] (
    [Id]               INT           IDENTITY (1, 1) NOT NULL,
    [approvarid]       INT           NULL,
    [groupid]          VARCHAR (255) NULL,
    [approvardeptid]   VARCHAR (255) NULL,
    [sequenceid]       INT           NULL,
    [approvardeptname] VARCHAR (255) NULL,
    [approvarname]     VARCHAR (255) NULL,
    [status]           INT           NULL,
    [requestid]        INT           NULL,
    [isskipped]        INT           NULL,
    [createdat]        DATETIME      DEFAULT (getdate()) NOT NULL,
    [updatedat]        DATETIME      DEFAULT (getdate()) NOT NULL,
    [assigneddate]     DATETIME      NULL,
    [completiondate]   DATETIME      NULL,
    [Grade_Code]       NVARCHAR (50) NULL,
    [domain]           NVARCHAR (50) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[infrarequest] (
    [requestid]           INT           NULL,
    [applicationname]     VARCHAR (255) NULL,
    [projectinitdate]     DATETIME2 (7) NULL,
    [rmname]              VARCHAR (255) NULL,
    [groupdeptname]       VARCHAR (50)  NULL,
    [applicationcode]     VARCHAR (50)  NULL,
    [applicationcategory] VARCHAR (50)  NULL,
    [vendor]              VARCHAR (255) NULL,
    [useraccept]          BIT           NULL,
    [requesttype]         VARCHAR (50)  NULL,
    [environment]         VARCHAR (50)  NULL,
    [requesttimeline]     VARCHAR (50)  NULL,
    [currentgroupid]      VARCHAR (50)  NULL,
    [userconfirmation]    BIT           NULL,
    [Id]                  INT           IDENTITY (1, 1) NOT NULL,
    [temporaryenddate]    DATETIME      NULL,
    CONSTRAINT [PK_infrarequest] PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[infradetails] (
    [Id]                   INT           IDENTITY (1, 1) NOT NULL,
    [requestid]            INT           NOT NULL,
    [tier]                 VARCHAR (255) NULL,
    [rmname]               VARCHAR (255) NULL,
    [deployment]           VARCHAR (255) NULL,
    [timezone]             VARCHAR (255) NULL,
    [templatetype]         VARCHAR (50)  NULL,
    [templatename]         VARCHAR (50)  NULL,
    [userid]               VARCHAR (255) NULL,
    [os]                   VARCHAR (50)  NULL,
    [software]             VARCHAR (50)  NULL,
    [appdisk]              VARCHAR (50)  NULL,
    [memory]               VARCHAR (50)  NULL,
    [core]                 VARCHAR (50)  NULL,
    [appuser]              VARCHAR (50)  NULL,
    [usertype]             VARCHAR (50)  NULL,
    [licensename]          VARCHAR (50)  NULL,
    [expensecategory]      VARCHAR (50)  NULL,
    [servermetric]         VARCHAR (50)  NULL,
    [quantity]             INT           NULL,
    [hostname]             VARCHAR (50)  NULL,
    [ip]                   VARCHAR (50)  NULL,
    [databasename]         VARCHAR (255) NULL,
    [dbcharacterset]       VARCHAR (50)  NULL,
    [nationalcharacterset] VARCHAR (50)  NULL,
    [dbusername]           VARCHAR (255) NULL,
    [dbprovileges]         VARCHAR (255) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[infratemplatedetails] (
    [Id]              INT           IDENTITY (1, 1) NOT NULL,
    [tier]            VARCHAR (255) NULL,
    [templatename]    VARCHAR (255) NULL,
    [softwareversion] VARCHAR (50)  NULL,
    [operatingsystem] VARCHAR (255) NULL,
    [userids]         VARCHAR (255) NULL,
    [disksize]        VARCHAR (50)  NULL,
    [memorysize]      VARCHAR (255) NULL,
    [cores]           VARCHAR (50)  NULL,
    [licensename]     VARCHAR (50)  NULL,
    [expensecategory] VARCHAR (50)  NULL,
    [servermetric]    VARCHAR (50)  NULL,
    [unitprice]       FLOAT (53)    NULL,
    [isactive]        BIT           NULL,
    [software]        VARCHAR (255) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[mailgroup] (
    [Id]         INT           IDENTITY (1, 1) NOT NULL,
    [groupname]  VARCHAR (255) NULL,
    [employeeid] VARCHAR (50)  NULL,
    [mailtype]   VARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[mailtemplate] (
    [Id]          INT           IDENTITY (1, 1) NOT NULL,
    [useraction]  VARCHAR (255) NULL,
    [mailsubject] NTEXT         NULL,
    [mailbody]    NTEXT         NULL,
    CONSTRAINT [PK_mailtemplate] PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[masterdata] (
    [Id]            INT           IDENTITY (1, 1) NOT NULL,
    [categoryid]    VARCHAR (255) NULL,
    [categoryname]  VARCHAR (255) NULL,
    [categoryvalue] VARCHAR (255) NULL,
    [type]          VARCHAR (255) NULL,
    [isskipped]     INT           CONSTRAINT [DEFAULT_masterdata_isskipped] DEFAULT ((0)) NULL,
    [createdat]     DATETIME      NULL,
    [updatedat]     DATETIME      NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[projectattachment] (
    [Id]             INT            IDENTITY (1, 1) NOT NULL,
    [requestid]      INT            NULL,
    [sequence]       INT            NULL,
    [uploadedby]     INT            NULL,
    [filetype]       VARCHAR (64)   NULL,
    [filename]       VARCHAR (255)  NULL,
    [filesize]       VARCHAR (16)   NULL,
    [filecontent]    VARCHAR (MAX)  NULL,
    [createdat]      DATETIME       NULL,
    [updatedat]      DATETIME       NULL,
    [axisrequestid]  VARCHAR (255)  NULL,
    [ip]             VARCHAR (50)   NULL,
    [contentid]      INT            NULL,
    [uploadedbyname] NVARCHAR (100) NULL,
    CONSTRAINT [pk_projectattachment_id] PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[softwaremaster] (
    [Id]           INT           IDENTITY (1, 1) NOT NULL,
    [softwarename] VARCHAR (255) NULL,
    [unitprice]    FLOAT (53)    NULL,
    [modifiedby]   VARCHAR (255) NULL,
    [createdat]    DATETIME      DEFAULT (getdate()) NOT NULL,
    [updatedat]    DATETIME      DEFAULT (getdate()) NOT NULL,
    CONSTRAINT [PK_softwaremaster] PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[useraccessrequest] (
    [Id]               INT           IDENTITY (1, 1) NOT NULL,
    [requestid]        INT           NULL,
    [userid]           VARCHAR (50)  NULL,
    [usercategory]     VARCHAR (50)  NULL,
    [requesttype]      VARCHAR (50)  NULL,
    [businessunit]     VARCHAR (50)  NULL,
    [accesstype]       VARCHAR (50)  NULL,
    [userrole]         VARCHAR (50)  NULL,
    [purpose]          VARCHAR (255) NULL,
    [activationdays]   VARCHAR (50)  NULL,
    [activationmonths] VARCHAR (50)  NULL,
    [activationyears]  VARCHAR (50)  NULL,
    [currentgroupid]   VARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[usersaccessmaster] (
    [Id]         INT          IDENTITY (1, 1) NOT NULL,
    [type]       VARCHAR (50) NULL,
    [employeeid] VARCHAR (50) NULL,
    CONSTRAINT [PK_usersaccessmaster] PRIMARY KEY CLUSTERED ([Id] ASC)
);

/**********************************************Views***********************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[groupapprovedlist] AS 
SELECT request.*,
groupapprovers.approvarname,
groupapprovers.approvarid,
groupapprovers.status as groupapproverstatus,
groupapprovers.groupid,
groupapprovers.isskipped
FROM [oas].[request],[oas].[groupapprovers]
WHERE request.id = groupapprovers.requestid AND 
groupapprovers.status = 4 AND request.requesttype = 'request'
GO


/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
  CREATE VIEW [oas].[groupApproverQueryList] AS 
  SELECT request.*,  groupapprovers.approvarid, groupapprovers.approvarname
  FROM [oas].[request], [oas].[groupapprovers] 
  WHERE request.id = groupapprovers.requestid AND request.currentuserstatus IN (90,94) AND groupapprovers.status = 91 AND request.status = 9;

GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[groupapproverrejectedlist] AS 
SELECT request.*,
groupapprovers.approvarname,
groupapprovers.approvarid,
groupapprovers.status as groupapproverstatus,
groupapprovers.groupid,
groupapprovers.isskipped
FROM [oas].[request],[oas].[groupapprovers] 
WHERE request.id = groupapprovers.requestid AND 
groupapprovers.status = 5 AND 
request.status = 5 AND 
request.requesttype = 'request'
GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
  CREATE VIEW [oas].[myGroupApproverQueryList] AS 
  SELECT request.*,  groupapprovers.approvarid, groupapprovers.approvarname
  FROM [oas].[request], [oas].[groupapprovers] 
  WHERE request.Id = groupapprovers.requestid AND request.requesttype = 'request' AND request.status = 9 AND groupapprovers.status = 91;

GO

/******************************************Procedures***************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [oas].[checkermasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[checkermaster] ( groupid,employeeid,memotype)
    SELECT  [groupid], [employeeid], [memotype]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        memotype NVARCHAR(50)
    );
END
GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[checkermasterUpdateInsert]
    @selectedgroupid NVARCHAR(255),
    @currentList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    -- Delete existing records matching  groupid
    DELETE FROM [oas].[checkermaster]
    WHERE  groupid = @selectedgroupid;

    -- Insert new records from JSON array
    INSERT INTO [oas].[checkermaster] 
        (groupid, employeeid, memotype)
    SELECT [groupid], [employeeid], [memotype]
    FROM OPENJSON(@currentList)
    WITH (
        
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        memotype NVARCHAR(50)
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[DepartmentVerticalMultiInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[departmentvertical] 
    ([deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation])
    SELECT [deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        [deptid]                 VARCHAR (50) , 
        [deptkey]              VARCHAR (50) ,
        [deptname]          VARCHAR (255) ,
        [deptapprover]    VARCHAR (255) ,
        [quota]                   INT ,
        [remainingquota] INT,
        [designation]         VARCHAR (255) 
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[DepartmentVerticalUpdateInsert]
    @selecteddeptid VARCHAR(50),
    @selecteddeptkey VARCHAR(255),
    @currentList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

     -- Delete existing records matching deptid and groupid
    DELETE FROM [oas].[departmentvertical]
    WHERE deptid = @selecteddeptid AND deptkey = @selecteddeptkey;

    -- Insert new records from JSON array
    INSERT INTO [oas].[departmentvertical] 
    ([deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation])
    SELECT [deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation]
    FROM OPENJSON(@currentList)
    WITH (
        [deptid]                 VARCHAR (50) , 
        [deptkey]              VARCHAR (50) ,
        [deptname]          VARCHAR (255) ,
        [deptapprover]    VARCHAR (255) ,
        [quota]                   INT ,
        [remainingquota] INT,
        [designation]         VARCHAR (255) 
    );
END
GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [oas].[GroupApproversMasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[groupapprovermaster] (memotype, groupid,employeeid,sequenceid, actions, groupmail)
    SELECT [memotype], [groupid], [employeeid], [sequenceid], [actions],[groupmail]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255)
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[GroupApproversMasterUpdateInsert]
    @selectedmemotype NVARCHAR(50),
    @selectedgroupid NVARCHAR(255),
    @currentList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    -- Delete existing records matching memotype and groupid
    DELETE FROM [oas].[groupapprovermaster]
    WHERE memotype = @selectedmemotype AND groupid = @selectedgroupid;

    -- Insert new records from JSON array
    INSERT INTO [oas].[groupapprovermaster] 
        (memotype, groupid, employeeid, sequenceid, actions, groupmail)
    SELECT [memotype], [groupid], [employeeid], [sequenceid], [actions],[groupmail]
    FROM OPENJSON(@currentList)
    WITH (
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255)
    );
END
GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[UpdateRemainingQuota]
    @departmentname NVARCHAR(100),
    @remainingquota INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE oas.departmentvertical
    SET remainingquota = @remainingquota
    WHERE deptname = @departmentname;
END;
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[UsersAccessMasterMultiInsert]
    @useraccessList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[usersaccessmaster] 
    ([type] ,[employeeid]  )
    SELECT [type] ,[employeeid]
    FROM OPENJSON(@useraccessList)
    WITH (
        [type]         VARCHAR (50) ,
        [employeeid]        VARCHAR (50) 
    );
END
GO

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[UsersAccessMasterUpdateInsert]
    @selectedtype VARCHAR(50),
    @useraccessList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

     -- Delete existing records matching selectedtype
    DELETE FROM [oas].[usersaccessmaster]
    WHERE type = @selectedtype;

    -- Insert new records from JSON array
    INSERT INTO [oas].[usersaccessmaster] 
    ([type] ,[employeeid]  )
    SELECT [type] ,[employeeid] 
    FROM OPENJSON(@useraccessList)
    WITH (
        [type]         VARCHAR (50) ,
        [employeeid]        VARCHAR (50) 
        
    );
END
GO

/*********************************************************************************************************************/

UPDATE oas.groupapprovermaster
SET memotype = 'Infra Requisition'
WHERE memotype = 'Infrarequisition';


UPDATE oas.groupapprovermaster
SET memotype = 'Axis Messenger'
WHERE memotype = 'AxisMessenger';
/*********************************************************************************************************************/


INSERT INTO [oas].[masterdata](
 [categoryid],[categoryname], [categoryvalue] 
)
VALUES
( 
  '1','deviation_submemo','Basic'
),
( 
  '2','deviation_submemo','App Sec / VA'
);



/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*********************************************************************************************************************/
