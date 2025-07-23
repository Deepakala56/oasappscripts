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

/*********************************************June 6th 2025************************************************************************/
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
UPDATE [oas].[masterdata]
SET [categoryid] = [categoryname]
WHERE [categoryid] IS NULL;
/*********************************************************************************************************************/
UPDATE [oas].[masterdata]
SET [categoryid] = 'User Access Form'
WHERE [categoryid]  LIKE '%UserAccess%';
/*********************************************************************************************************************/

UPDATE [oas].[masterdata]
SET [categoryid] = 'Deviation'
WHERE [categoryid]  LIKE '%deviation_%';

/*********************************************************************************************************************/
UPDATE [oas].[masterdata]
SET [categoryid] = 'Infra Requisition'
WHERE [categoryid]  LIKE 'Infra%';

/*********************************************************************************************************************/

UPDATE [oas].[departmentvertical]
SET [deptkey] = [deptid]
WHERE [deptkey]  IS NULL;

UPDATE [oas].[departmentvertical]
SET [designation] = 'VP'
WHERE [designation]  IS NULL AND [deptid] = 'ISG';


UPDATE [oas].[departmentvertical]
SET [designation] = 'VC'
WHERE [designation]  IS NULL AND [deptid] = 'ADS';

UPDATE [oas].[departmentvertical]
SET [designation] = 'AM'
WHERE [designation]  IS NULL AND [deptid] = 'ASD';

UPDATE [oas].[departmentvertical]
SET [designation] = 'MGR'
WHERE [designation]  IS NULL AND [deptid] = 'BSD';

UPDATE [oas].[departmentvertical]
SET [designation] = 'MGR'
WHERE [designation]  IS NULL AND [deptid] = 'GSD';

/*********************************************************************************************************************/

INSERT INTO [oas].[groupapprovermaster](
 [memotype], [groupid] ,[employeeid] ,[sequenceid]
)
VALUES
( 
  'cloudportalaccess','Cloud CoE Approver Team','100406','1'
),
( 
  'cloudportalaccess','Cloud CoE Approver Team','100407','1'
),
( 
  'cloudportalaccess','Cloud CoE Approver Team','100408','1'
),
( 
  'cloudportalaccess','Cloud CoE Approver Team','100409','1'
),
( 
  'cloudportalaccess','Cloud CoE Executor Team','100411','2'
),
( 
  'cloudportalaccess','Cloud CoE Executor Team','100412','2'
),
( 
  'cloudportalaccess','Cloud CoE Executor Team','100413','2'
),
( 
  'cloudportalaccess','Cloud CoE Executor Team','100414','2'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Approver','100416','1'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Approver','100417','1'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Approver','100418','1'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Approver','100419','1'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Executor','100421','2'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Executor','100422','2'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Executor','100423','2'
),
( 
  'devopstoolaccess','Dev Ops Tool CoE Team Executor','100424','2'
);
/*********************************************************************************************************************/
/*
ALTER TABLE [oas].[infratemplatedetails]
ADD  [software]   VARCHAR (255)  NULL;

ALTER TABLE [oas].[checkermaster]
ADD  [memotype]   VARCHAR (50)  NULL;
*/
/*********************************************************************************************************************/



INSERT INTO [oas].[roles](
 [rolename] 
)
VALUES
( 
  'admin'
),
( 
  'user'
);

/*********************************************************************************************************************/

SELECT  * FROM [axisoas].[oas].[useractivity];

SELECT  * FROM [axisoas].[oas].[userroles];

/*********************************************************************************************************************/

INSERT INTO [oas].[userroles](
 [empnumber] ,[roleid] 
)
VALUES
( 
  '100200', '1'
),
( 
  '100203', '1'
),
( 
  '100207', '1'
),
( 
  '100290', '1'
);

/*********************************************************************************************************************/

INSERT INTO [oas].[Employee_Master_VOLT] 
(
    [EMPLOYEE_NUMBER], 
    [Display_Name], 
    [Grade], 
    [Grade_Code], 
    [Department], 
    [Job_Post], 
    [EMAIL_ADDRESS],
    [domain]
)
VALUES 
/*******************************************EndUserLicense Employee Data****************************************************/

('100302', 'EUL initiator1', 'EUL_AM', 'AM', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulinit1@hcl.com', 'AXISBANK'),
('100303', 'EUL initiator2', 'EUL_AM', 'AM', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulinit2@hcl.com', 'AXISBANK'),

('100304', 'EUL approver1', 'EUL_AM', 'AM', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover1@hcl.com', 'AXISBANK'),
('100305', 'EUL approver2', 'EUL_MGR', 'MGR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover2@hcl.com', 'AXISBANK'),
('100306', 'EUL approver3', 'EUL_VC', 'VC', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover3@hcl.com', 'AXISBANK'),
('100307', 'EUL approver4', 'EUL_MGR', 'MGR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover4@hcl.com', 'AXISBANK'),
('100308', 'EUL approver5', 'EUL_VC', 'VC', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover5@hcl.com', 'AXISBANK'),
('100309', 'EUL approver6', 'EUL_AM', 'AM', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'eulapprover6@hcl.com', 'AXISBANK');



/*********************************************************************************************************************/

ALTER TABLE [oas].[groupapprovers]
ADD [email] VARCHAR (500) NULL;
/*********************************************************************************************************************/
ALTER TABLE [oas].[approvar]
ADD [email] VARCHAR (500) NULL;


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [oas].[groupapproverpendinglist] AS
SELECT request.*, groupmaster.employeeid
FROM [oas].[request] AS request
JOIN [oas].[groupapprovermaster] AS groupmaster
    ON request.currentusername = groupmaster.groupid
WHERE request.[status] != 4 
  AND request.currentuserstatus = 4 
  AND request.requesttype = 'request'
GO
/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
ALTER FUNCTION [oas].[getcount]
(
    @input VARCHAR(255)
)
RETURNS @result TABLE (functionality varchar(20), count INT)
AS
BEGIN
 
    DECLARE @fyicount INT = 0
    DECLARE @upcomingcount INT = 0
    DECLARE @pendingcount INT = 0
    DECLARE @querycount INT = 0
    DECLARE @pendinggroupapproverscount INT = 0
 
    select @fyicount=count(*) from oas.fyilist where toid=@input
    select @querycount=count(*) from oas.querylist where currentuser=@input
    select @pendingcount=count(*) from oas.request where currentuser=@input and status in (1,9,71) and currentuserstatus!=4
    select @upcomingcount=count(*) from oas.upcominglist where approvarid=@input
    select @pendinggroupapproverscount=count(*) from oas.groupapproverpendinglist where employeeid = @input
 
    INSERT INTO @result
    VALUES ('Pending',@pendingcount+@pendinggroupapproverscount);
    INSERT INTO @result
    VALUES ('Upcoming',@upcomingcount);
    INSERT INTO @result
    VALUES ('Queried',@querycount);
    INSERT INTO @result
    VALUES ('FYI',@fyicount);
 
    RETURN
END
GO

/*********************************************Team1 Advanced Search************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE FUNCTION [oas].[advancedsearch]
 
(
 @loguserp VARCHAR(255),
 @memotypep VARCHAR(2),
 @rolep varchar(10),
 @fromdatep VARCHAR(20),
 @todatep VARCHAR(20),
 @filterp varchar(10),
 @filterconditionp varchar(100)
)
 returns @result TABLE (
    
    [Id] [int]  NOT NULL,
    [initiatorid] [int] NULL,
    [initiatorname] [varchar](255) NULL,
    [description] [text] NULL,
    [initiatorremarks] [text] NULL,
    [requesttype] [varchar](10) NULL,
    [subject] [varchar](5000) NULL,
    [memotypeid] [int] NULL,
    [submemotypeid] [int] NULL,
    [memoname] [varchar](255) NULL,
    [submemoname] [varchar](255) NULL,
    [initiatordept] [varchar](255) NULL,
    [axisrequestid] [varchar](255) NULL,
    [status] [int] NULL,
    [ip] [varchar](50) NULL,
    [currentuser] [varchar](255) NULL,
    [currentuserstatus] [int] NULL,
    [createdat] [datetime] NOT NULL,
    [updatedat] [datetime] NOT NULL,
    [assigneddate] [datetime] NULL,
    [overallcompletiondate] [datetime] NULL,
    [currentusername] [varchar](255) NULL,
    flowtype varchar(10) 
    ) 

as
BEGIN
declare @existscondition nvarchar(max)='';
declare @condition nvarchar(200)='';
declare  @temp TABLE ([Id] [int]  NOT NULL,
                    workflow varchar(10) );

insert into @temp select id,'workflow' as flowtype from oas.request req  where initiatorid=@loguserp and requesttype='request' and req.memotypeid=@memotypep
and  req.updatedat BETWEEN Cast( @fromdatep as datetime) and Cast( @todatep as datetime)
UNION
select req.id,'workflow' as flowtype from oas.request req where  requesttype='request' and req.memotypeid=@memotypep 
and req.updatedat BETWEEN Cast( @fromdatep as datetime) and Cast( @todatep as datetime)
and exists(
    select id from oas.approvar app where app.approvarid=@loguserp and app.status in (4,5,90,94,91,1))
UNION
select req.id,'workflow' as flowtype from oas.request req where  requesttype='request' and req.memotypeid=@memotypep and 
req.updatedat BETWEEN Cast( @fromdatep as datetime) and Cast( @todatep as datetime) and
exists(
    select id from oas.groupapprovers app where app.approvarid=@loguserp and app.status in (4,5,90,94,91,1)
)
UNION
select req.id,'fyi' as flowtype from oas.request req where  requesttype='request' and req.memotypeid=@memotypep and 
req.updatedat BETWEEN Cast( @fromdatep as datetime) and Cast( @todatep as datetime) and
exists(
select id from oas.fyiperson fyi where fyi.requestid=req.id and fyi.toid=@loguserp)

if @filterp in ('oasnumber','subject','initiatedby')
    begin
    if @filterp ='oasnumber'
          
            insert into @result ([Id]
            ,[initiatorid]
            ,[initiatorname]
            ,[description]
            ,[initiatorremarks]
            ,[requesttype]
            ,[subject]
            ,[memotypeid]
            ,[submemotypeid]
            ,[memoname]
            ,[submemoname]
            ,[initiatordept]
            ,[axisrequestid]
            ,[status]
            ,[ip]
            ,[currentuser]
            ,[currentuserstatus]
            ,[createdat]
            ,[updatedat]
            ,[assigneddate]
            ,[overallcompletiondate]
            ,[currentusername],flowtype) select req.*,t.workflow from oas.request req, @temp t where req.Id=t.id and req.axisrequestid like '%' + @filterconditionp + '%'
        else if @filterp ='subject'
          insert into @result ([Id]
            ,[initiatorid]
            ,[initiatorname]
            ,[description]
            ,[initiatorremarks]
            ,[requesttype]
            ,[subject]
            ,[memotypeid]
            ,[submemotypeid]
            ,[memoname]
            ,[submemoname]
            ,[initiatordept]
            ,[axisrequestid]
            ,[status]
            ,[ip]
            ,[currentuser]
            ,[currentuserstatus]
            ,[createdat]
            ,[updatedat]
            ,[assigneddate]
            ,[overallcompletiondate]
            ,[currentusername],flowtype) select req.*,t.workflow from oas.request req, @temp t where req.Id=t.id and req.subject like '%' + @filterconditionp + '%'
        else  if @filterp ='initiatedby'
            insert into @result ([Id]
            ,[initiatorid]
            ,[initiatorname]
            ,[description]
            ,[initiatorremarks]
            ,[requesttype]
            ,[subject]
            ,[memotypeid]
            ,[submemotypeid]
            ,[memoname]
            ,[submemoname]
            ,[initiatordept]
            ,[axisrequestid]
            ,[status]
            ,[ip]
            ,[currentuser]
            ,[currentuserstatus]
            ,[createdat]
            ,[updatedat]
            ,[assigneddate]
            ,[overallcompletiondate]
            ,[currentusername],flowtype) select req.*,t.workflow from oas.request req, @temp t where req.Id=t.id and req.initiatorid = cast( @filterconditionp as int)
    end
else if(@filterp='approvedby')
    begin
        insert into @result ([Id]
            ,[initiatorid]
            ,[initiatorname]
            ,[description]
            ,[initiatorremarks]
            ,[requesttype]
            ,[subject]
            ,[memotypeid]
            ,[submemotypeid]
            ,[memoname]
            ,[submemoname]
            ,[initiatordept]
            ,[axisrequestid]
            ,[status]
            ,[ip]
            ,[currentuser]
            ,[currentuserstatus]
            ,[createdat]
            ,[updatedat]
            ,[assigneddate]
            ,[overallcompletiondate]
            ,[currentusername],flowtype) select req.*,t.workflow from oas.request req, @temp t where req.Id=t.id and exists ( select id from oas.approvar app where app.approvarid= cast( @filterconditionp as int) and app.status=4 
        union 
        select id from oas.groupapprovers app where app.approvarid= cast( @filterconditionp as int) and app.status=4
        )
   end;
   RETURN
END;
GO

/*********************************************************************************************************************/


INSERT INTO [oas].[memotype] 
(
    [Id], 
    [memoname], 
    [submemoref]
)
VALUES 
(
    '3','Axis Messenger',  'axismessenger_submemo'
),
(
    '8','CBO Monitoring',  ''
),
(
    '11','Cloud Portal Access',  ''
),
(
    '12','Dev Ops Tool Access',  ''
),
(
    '17','Deviation',  'deviation_submemo'
),
(
    '20','End User License',  'enduserlicense_submemo'
),
(
    '2','Financial',  'financial_submemo'
),
(
    '9','Infra Requisition',  ''
),
(
    '1','Non - Financial',  'nonfinancial_submemo'
),
(
    '5','Server License',  ''
),
(
    '7','SLBC',  'slbc_submemo'
),
(
    '21','User Access Form',  'useraccessform_submemo'
);


/*********************************************************************************************************************/




INSERT INTO [oas].[Employee_Master_VOLT] 
(
    [EMPLOYEE_NUMBER], 
    [Display_Name], 
    [Grade], 
    [Grade_Code], 
    [Department], 
    [Job_Post], 
    [EMAIL_ADDRESS],
    [domain]
)
VALUES 
/*******************************************EndUserLicense Employee Data****************************************************/
('100310', 'Infra grpapr13', 'TAB', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp13@hcl.com', 'AXISBANK'),
('100311', 'Infra grpapr14', 'TAB', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp14@hcl.com', 'AXISBANK'),
('100312', 'Infra grpapr15', 'TAB', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp15@hcl.com', 'AXISBANK'),
('100313', 'Infra grpapr16', 'TAB', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp16@hcl.com', 'AXISBANK'),

('100314', 'Infra grpapr53', 'HDWP', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp53@hcl.com', 'AXISBANK'),
('100315', 'Infra grpapr54', 'HDWP', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp54@hcl.com', 'AXISBANK'),
('100316', 'Infra grpapr55', 'HDWP', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp55@hcl.com', 'AXISBANK'),
('100317', 'Infra grpapr56', 'HDWP', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp56@hcl.com', 'AXISBANK'),

('100318', 'Infra grpapr103', 'MID', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp103@hcl.com', 'AXISBANK'),
('100319', 'Infra grpapr104', 'MID', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp104@hcl.com', 'AXISBANK'),
('100320', 'Infra grpapr105', 'MID', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp105@hcl.com', 'AXISBANK'),
('100321', 'Infra grpapr106', 'MID', 'IR', 'E153:Dalhousie Square Branch', 'Branch:Teller', 'infragrp106@hcl.com', 'AXISBANK');

/*********************************************************************************************************************/


INSERT INTO [oas].[groupapprovermaster](
 [memotype], 
 [groupid] ,
 [employeeid] ,
 [sequenceid]
)
VALUES
/***************************************Infrarequisition Group Approver Master Data************************************************/
( 'Infra Requisition','Tab Team','100310','1' ),
( 'Infra Requisition','Tab Team','100311','1' ),
( 'Infra Requisition','Tab Team','100312','1' ),
( 'Infra Requisition','Tab Team','100313','1' ),

( 'Infra Requisition','Hardware Provisioning Team','100314','5' ),
( 'Infra Requisition','Hardware Provisioning Team','100315','5' ),
( 'Infra Requisition','Hardware Provisioning Team','100316','5' ),
( 'Infra Requisition','Hardware Provisioning Team','100317','5' ),

( 'Infra Requisition','Middleware Team','100318','10' ),
( 'Infra Requisition','Middleware Team','100319','10' ),
( 'Infra Requisition','Middleware Team','100320','10' ),
( 'Infra Requisition','Middleware Team','100321','10' );

/*********************************************************************************************************************/



UPDATE [axisoas].[oas].[groupapprovermaster]
SET [actions] = 'ALL'
WHERE [groupid] = 'Tab Team';



UPDATE [axisoas].[oas].[groupapprovermaster]
SET [actions] = 'ADDFYI##APPROVE##SAVE'
WHERE [groupid] = 'Hardware Provisioning Team';



UPDATE [axisoas].[oas].[groupapprovermaster]
SET [actions] = 'ADDFYI##APPROVE'
WHERE [groupid] = 'Middleware Team';


/*********************************************************************************************************************/


/*********************************************************************************************************************/


UPDATE [axisoas].[oas].[groupapprovermaster]
SET [groupmail] = 'tabgrp@hcl.com'
WHERE [groupid] = 'Tab Team';



UPDATE [axisoas].[oas].[groupapprovermaster]
SET [groupmail] = 'hardwareprogrp@hcl.com'
WHERE [groupid] = 'Hardware Provisioning Team';



UPDATE [axisoas].[oas].[groupapprovermaster]
SET [groupmail] = 'middlewaregrp@hcl.com'
WHERE [groupid] = 'Middleware Team';

UPDATE [axisoas].[oas].[groupapprovermaster]
SET [groupmail] = 'dbteamgrp@hcl.com'
WHERE [groupid] = 'DB Team';
/*********************************************************************************************************************/



ALTER TABLE [oas].[checkermaster]
ADD [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_checkermaster_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_checkermaster_updatedat] DEFAULT (getdate()) NULL;


/*********************************************************************************************************************/

ALTER TABLE [oas].[groupapprovermaster]
ADD [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_groupapprovermaster_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_groupapprovermaster_updatedat] DEFAULT (getdate()) NULL;

/*********************************************************************************************************************/

ALTER TABLE [oas].[coremaster]
ADD [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_coremaster_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_coremaster_updatedat] DEFAULT (getdate()) NULL;


/*********************************************************************************************************************/
ALTER TABLE [oas].[usersaccessmaster]
ADD [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_usersaccessmaster_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_usersaccessmaster_updatedat] DEFAULT (getdate()) NULL;

/*********************************************************************************************************************/

ALTER TABLE [oas].[infratemplatedetails]
ADD [createdat]       DATETIME2 (7) CONSTRAINT [DEFAULT_infratemplatedetails_createdat] DEFAULT (getdate()) NULL,
    [updatedat]       DATETIME2 (7) CONSTRAINT [DEFAULT_infratemplatedetails_updatedat] DEFAULT (getdate()) NULL;
/*********************************************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 

ALTER view [oas].[fyilist] as
select req.axisrequestid,req.Id as reqid,req.memoname,req.subject,req.currentuser,req.currentusername,
req.assigneddate,req.updatedat, req.status,req.initiatorid, req.currentuserstatus, person.fyiid,person.Id,person.toid,
req.submemoname, req.submemotypeid
from oas.fyiperson person,oas.request req where person.requestid = req.Id
and req.status not in (4,5)
UNION

select req.axisrequestid,req.Id as reqid,req.memoname,req.subject,req.currentuser,req.currentusername,
req.assigneddate,req.updatedat,req.status,req.initiatorid, req.currentuserstatus, person.fyiid,person.Id,person.toid,
req.submemoname, req.submemotypeid
from oas.fyiperson person,oas.request req where person.requestid = req.Id
and req.status in (4,5) and req.updatedat >= GETDATE()-30

 
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER view [oas].[myfyilist] as
select req.axisrequestid,
    req.Id as reqid,
    req.memoname,
    req.subject,
    req.currentuser, req.currentusername,
    req.assigneddate, req.updatedat, req.status, req.initiatorid, req.currentuserstatus,req.submemoname, req.submemotypeid,
    fyi.fromid
from oas.fyi fyi, oas.request req
where fyi.requestid = req.Id and req.status not in (4,5)   group by
req.axisrequestid,
    req.Id,
    req.memoname,
    req.subject,
    req.currentuser, req.currentusername,
    req.assigneddate,req.updatedat, req.status, req.initiatorid, req.currentuserstatus,req.submemoname, req.submemotypeid,
    fyi.fromid
UNION
select req.axisrequestid,req.Id as reqid,req.memoname,req.subject,req.currentuser,req.currentusername,
req.assigneddate,req.updatedat,req.status,req.initiatorid,req.currentuserstatus,req.submemoname, req.submemotypeid, fyi.fromid
from oas.fyi fyi,oas.request req where fyi.requestid = req.Id and req.status  in (4,5) AND req.updatedat >= GETDATE()-30
group by
req.axisrequestid,
    req.Id,
    req.memoname,
    req.subject,
    req.currentuser, req.currentusername,
    req.assigneddate,req.updatedat, req.status, req.initiatorid, req.currentuserstatus,req.submemoname, req.submemotypeid,fyi.fromid
 
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 


ALTER view [oas].[upcominglist] as SELECT req.axisrequestid,

req.memoname,

req.subject,

req.initiatorname,

req.currentuser,

req.id,

req.initiatordept,

req.updatedat,

req.submemoname, 

req.submemotypeid,

appr.approvarid,


(SELECT String_agg(CONVERT (NVARCHAR (max), Concat(approvar.approvarname,

'-',

approvar.approvarid,'-',approvar.[sequence])

), ',') AS apprnames

FROM oas.approvar

WHERE approvar.requestid = req.id

AND approvar.isskipped != 1

AND approvar.[sequence] != 0) AS apprnames

FROM oas.request AS req,

oas.approvar AS appr

WHERE req.[status] NOT IN ( 3, 4, 5 , 10, 11, 12)

AND req.id = appr.requestid

-- AND appr.approvarid = '100202'

AND appr.isskipped != 1

AND appr.[sequence] != 0

AND appr.status = 0

GO

/*********************************************************************************************************************/
ALTER TABLE oas.attachment
ADD [isskipped] INT   CONSTRAINT [DEFAULT_attachment_isskipped] DEFAULT ((0)) NOT NULL;
/*********************************************************************************************************************/
ALTER TABLE oas.projectattachment
ADD [isskipped] INT   CONSTRAINT [DEFAULT_projectattachment_isskipped] DEFAULT ((0)) NOT NULL;
/*********************************************************************************************************************/
CREATE TABLE [oas].[eamilhistory] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [toemail]   VARCHAR (500)  NULL,
    [ccemail]   VARCHAR (500)  NULL,
    [status]    VARCHAR (255)  NULL,
    [requestid] VARCHAR (50)   NULL,
    [subject]   VARCHAR (1024) NULL,
    [body]      TEXT           NULL,
    [createdat] DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


/*********************************************************************************************************************/

DROP TABLE [oas].[cbo]


CREATE TABLE [oas].[cbo] (
    [id]                      INT            IDENTITY (1, 1) NOT NULL,
    [customerid]              NVARCHAR (255) NOT NULL,
    [unitname]                NVARCHAR (255) NULL,
    [borrowername]            NVARCHAR (255) NULL,
    [workid]                  VARCHAR (255)  NULL,
    [quarter]                 VARCHAR (255)  NULL,
    [salesvalue]              VARCHAR (255)  NULL,
    [createdat]               DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]               DATETIME       DEFAULT (getdate()) NOT NULL,
    [requestid]               INT            NULL,
    [matrixflag]              INT            NULL,
    [eventtype]               INT            NULL,
    [finalapproverid]         INT            NULL,
    [finalapprovername]       VARCHAR (255)  NULL,
    [finalapproverresponseid] INT            NULL,
    [finalapproverresponse]   VARCHAR (255)  NULL,
    CONSTRAINT [pk_cbo_id] PRIMARY KEY CLUSTERED ([id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


GO
CREATE NONCLUSTERED INDEX [idx_requestid]
    ON [oas].[cbo]([requestid] ASC);


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [oas].[upcomingusers]
 
(
 @loguser int,
 @topresults int
)
 returns @result TABLE (
    axisrequestid varchar(255),
    memoname varchar(255),
    subject varchar(5000),
    initiatorname varchar(255),
    currentuser varchar(255),
    id int,
    initiatordept varchar(255),
    updatedat DATETIME,
    approvarid int,
    apprnames varchar(5000)
    ) 

as
BEGIN
 if (  @topresults > 0)
    BEGIN
        insert into @result select top (@topresults) * from [oas].[upcominglist] WHERE approvarid=@loguser
    END
  else
    insert into @result select  * from [oas].[upcominglist] WHERE approvarid=@loguser
    RETURN
END;



GO
/*********************************************************************************************************************/
/***************************************************24th June 2025******************************************************************/


CREATE TABLE [oas].[eamilhistory] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [toemail]   VARCHAR (500)  NULL,
    [ccemail]   VARCHAR (500)  NULL,
    [status]    VARCHAR (255)  NULL,
    [requestid] VARCHAR (50)   NULL,
    [subject]   VARCHAR (1024) NULL,
    [body]      TEXT           NULL,
    [createdat] DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);
/*********************************************************************************************************************/


CREATE TABLE [oas].[department] (
    [Id]             INT            IDENTITY (1, 1) NOT NULL,
    [departmenttype] VARCHAR (256)  NULL,
    [departmentname] VARCHAR (1024) NULL,
    [createdat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[deptmemotype] (
    [Id]             INT           IDENTITY (1, 1) NOT NULL,
    [memoname]       VARCHAR (64)  NULL,
    [departmenttype] VARCHAR (256) NULL,
    [createdat]      DATETIME      DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME      DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[reportaccess] (
    [reportid]   INT           IDENTITY (1, 1) NOT NULL,
    [reportname] VARCHAR (500) NOT NULL,
    [createdat]  DATETIME      DEFAULT (getdate()) NOT NULL,
    [updatedat]  DATETIME      DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([reportid] ASC)
);

/*********************************************************************************************************************/
CREATE TABLE [oas].[reportdepartment] (
    [Id]           INT      IDENTITY (1, 1) NOT NULL,
    [reportid]     INT      NOT NULL,
    [departmentid] INT      NOT NULL,
    [createdat]    DATETIME DEFAULT (getdate()) NOT NULL,
    [updatedat]    DATETIME DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([departmentid]) REFERENCES [oas].[department] ([Id]),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[reportmemotypes] (
    [Id]         INT          IDENTITY (1, 1) NOT NULL,
    [reportid]   INT          NOT NULL,
    [memoname]   VARCHAR (50) NOT NULL,
    [memotypeid] INT          NOT NULL,
    [createdat]  DATETIME     DEFAULT (getdate()) NOT NULL,
    [updatedat]  DATETIME     DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([memoname]) REFERENCES [oas].[memotype] ([memoname]),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);


/*********************************************************************************************************************/
CREATE TABLE [oas].[reportspoc] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [reportid]  INT            NOT NULL,
    [spocid]    INT            NOT NULL,
    [spocname]  VARCHAR (1024) NULL,
    [createdat] DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat] DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);

/*********************************************************************************************************************/
DROP TABLE [oas].[submemotype] ;
DROP TABLE [oas].[memotype] ;

CREATE TABLE [oas].[memotype] (
    [Id]         INT           CONSTRAINT [DEFAULT_memotype_Id] DEFAULT ((0)) NULL,
    [memoname]   VARCHAR (50)  NOT NULL,
    [submemoref] VARCHAR (100) NULL,
    [createdat]  DATETIME      DEFAULT (getdate()) NULL,
    [updatedat]  DATETIME      DEFAULT (getdate()) NULL,
    [isdefault]  BIT           DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_memotype] PRIMARY KEY CLUSTERED ([memoname] ASC)
);


CREATE TABLE [oas].[submemotype] (
    [id]        INT          IDENTITY (1, 1) NOT NULL,
    [memoname]  VARCHAR (50) NULL,
    [memoid]    INT          NOT NULL,
    [createdat] DATETIME     DEFAULT (getdate()) NULL,
    [updatedat] DATETIME     DEFAULT (getdate()) NULL,
    CONSTRAINT [pk_submemo] PRIMARY KEY CLUSTERED ([id] ASC)
);

/***************************************************24th June 2025******************************************************************/

INSERT INTO [oas].[memotype](
 [Id], [memoname], [submemoref] 
)
VALUES
( 
  '1','Non - Financial','nonfinancial_submemo'
),

( 
  '2','Financial','financial_submemo'
),

( 
  '3','Axis Messenger','axismessenger_submemo'
),

( 
  '6','Server License',''
),

( 
  '7','SLBC','slbc_submemo'
),

( 
  '8','CBO Monitoring','cbo_eventtype'
),

( 
  '9','Infra Requisition',''
),

( 
  '11','Cloud Portal Access',''
),

( 
  '12','Dev Ops Tool Access',''
),

( 
  '17','Deviation','deviation_submemo'
),

( 
  '20','End User License','enduserlicense_submemo'
),

( 
  '21','User Access Form','useraccessform_submemo'
);

/*********************************************************************************************************************/
    ALTER TABLE [oas].[Employee_Master_VOLT]
    ADD  [domain]           NVARCHAR (50)  NULL;

/*********************************************************************************************************************/



/*********************************************************************************************************************/
/*
DROP TABLE [oas].[department] ;

DROP TABLE [oas].[deptmemotype] ;

DROP TABLE [oas].[reportaccess] ;

DROP TABLE [oas].[reportdepartment] ;

DROP TABLE [oas].[reportmemotypes] ;

DROP TABLE [oas].[reportspoc] ;

DROP TABLE [oas].[submemotype] ;

DROP TABLE [oas].[memotype] ;
*/
/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE FUNCTION [oas].[upcomingusers]
 
(
 @loguser int,
 @topresults int
)
 returns @result TABLE (
    axisrequestid varchar(255),
    memoname varchar(255),
    subject varchar(5000),
    initiatorname varchar(255),
    currentuser varchar(255),
    id int,
    initiatordept varchar(255),
    updatedat DATETIME,
    approvarid int,
    apprnames varchar(5000)
    ) 

as
BEGIN
 if (  @topresults > 0)
    BEGIN
        insert into @result select top (@topresults) * from [oas].[upcominglist] WHERE approvarid=@loguser
    END
  else
    insert into @result select  * from [oas].[upcominglist] WHERE approvarid=@loguser
    RETURN
END;



GO

/*********************************************************************************************************************/
update oas.Employee_Master_VOLT
set Department = 'C002:Information Technology'
where Display_Name Like '%Axis%'

select * from oas.Employee_Master_VOLT where Display_Name Like '%Axis%'

update oas.Employee_Master_VOLT
set Department = 'C002:Information Technology'
where Display_Name Like '%UA%'

select * from oas.Employee_Master_VOLT where Display_Name Like '%UA%'

update oas.Employee_Master_VOLT
set Department = 'C002:Information Technology - Infrastructure'
where Display_Name Like '%Infra%'

select * from oas.Employee_Master_VOLT where Display_Name Like '%Infra%'


update oas.Employee_Master_VOLT
set Department = 'C002:Information Technology'
where Display_Name Like '%eul%'
select * from oas.Employee_Master_VOLT where Display_Name Like '%eul%'
/*********************************************************************************************************************/


update oas.infratemplatedetails
set isactive = 1


update oas.Employee_Master_VOLT
set Grade = 'Executive Director',
Grade_Code = 'ED',
Department = 'C002:Information Technology - Infrastructure'
where EMPLOYEE_NUMBER = '100290';


/**************************************************25th June 2025*******************************************************************/
/**************************************************for Work flow Master*******************************************************************/


ALTER TABLE [oas].[usersaccessmaster]
ADD [departmentname] VARCHAR (1024) NULL;


ALTER TABLE [oas].[groupapprovermaster]
ADD [groupworkflowname] VARCHAR (255) NULL;



ALTER TABLE [oas].[infrarequest]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[axismessengerrequest]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[enduserlicenserequest]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[serverlicenserequest]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[useraccessrequest]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[cloudrequests]
ADD [groupworkflowname] VARCHAR (255) NULL;

ALTER TABLE [oas].[devoprequests]
ADD [groupworkflowname] VARCHAR (255) NULL;

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[checkForValidDepartmentVerticalEmployee]
    @employeeId NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM oas.departmentvertical
    WHERE deptapprover = @employeeId
    AND deptapprover IN (
        SELECT DISTINCT cm.employeeid
        FROM oas.groupapprovermaster AS gam
        JOIN oas.checkermaster AS cm ON gam.groupid = cm.groupid
        WHERE gam.memotype = 'Axis Messenger'
    );
    
END
GO


/*********************************************************************************************************************/

select * from oas.usersaccessmaster

INSERT INTO [oas].[usersaccessmaster]
     ([type], [employeeid]) 
      VALUES 
      ('Axis Messenger Users', '100290');



      INSERT INTO [oas].[usersaccessmaster]
     ([type], [employeeid]) 
      VALUES 
      ('Axis Messenger Users', '100215'),
      ('Axis Messenger Users', '100216'),
      ('Axis Messenger Users', '100217'),
      ('Axis Messenger Users', '100218'),
      ('Axis Messenger Users', '100219'),
      ('Axis Messenger Users', '100220'),
      ('Axis Messenger Users', '100221'),
      ('Axis Messenger Users', '100222'),
      ('Axis Messenger Users', '100223'),
      ('Axis Messenger Users', '100224'),
      ('Axis Messenger Users', '100225'),
      ('Axis Messenger Users', '100226'),
       ('Axis Messenger Users', '100227'),
      ('Axis Messenger Users', '100228'),
      ('Axis Messenger Users', '100229'),
      ('Axis Messenger Users', '100230');

/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


ALTER PROCEDURE [oas].[GroupApproversMasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[groupapprovermaster] (groupworkflowname,memotype, groupid,sequenceid, actions, groupmail,createdat,updatedat)
    SELECT [groupworkflowname],[memotype], [groupid], [sequenceid], [actions],[groupmail],[createdat],[updatedat]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        groupworkflowname NVARCHAR(255),
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255),
        createdat DATETIME2 (7),
        updatedat DATETIME2 (7)
    );
END
GO

/*********************************************************************************************************************/

/*
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[getworkflowmasterdata] AS 

SELECT  DISTINCT cm.employeeid, gam.groupworkflowname, gam.memotype,  gam.groupid, gam.sequenceid, 
gam.actions, gam.groupmail, gam.createdat, gam.updatedat
FROM oas.checkermaster AS cm , oas.groupapprovermaster AS gam
WHERE gam.groupid = cm.groupid AND gam.memotype = cm.memotype

 GO
 */

/*********************************************************************************************************************/
/*
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[getworkflowmasterdata] AS 

SELECT  DISTINCT gam.groupid, gam.groupworkflowname, gam.memotype,  gam.sequenceid, 
gam.actions, gam.groupmail, gam.createdat, gam.updatedat
FROM oas.checkermaster AS cm , oas.groupapprovermaster AS gam
WHERE gam.groupid = cm.groupid AND gam.memotype = cm.memotype

 GO
 */

/*********************************************************************************************************************/

INSERT INTO [oas].[Employee_Master_VOLT]
     ([CREATED_BY], [Group_Flag], [Job_Post], [MODIFIED_BY], [ExistingUser], [ip], [ErrorMsg], [Display_Name], [Grade], [FLAG], [MODIFIED_DATE], [OU_Flag], [Department], [EMAIL_ADDRESS], [SUPER_EMPID],  [EMPLOYEE_NUMBER], [Grade_Code], [CREATED_ON], [Manager_Flag], [UserDetails_Flag]) 
      VALUES 

      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr17', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp17@hcl.com', NULL,  '100336', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr18', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp18@hcl.com', NULL,  '100337', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr19', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp19@hcl.com', NULL,  '100338', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr120', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp120@hcl.com', NULL,  '100339', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr121', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp121@hcl.com', NULL,  '100340', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr122', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp122@hcl.com', NULL , '100341', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr123', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp123@hcl.com', NULL,  '100342', 'IR', NULL, NULL, NULL),
      (NULL, NULL, 'Branch:Teller', NULL, NULL, NULL, NULL, 'Infra grpapr124', 'TAB', NULL, NULL, NULL, 'E153:Dalhousie Square Branch', 'infragrp124@hcl.com', NULL,  '100343', 'IR', NULL, NULL, NULL);
     
/*********************************************************************************************************************/


INSERT INTO [oas].[groupapprovermaster]
     ([groupmail], [groupid], [memotype], [employeeid], [sequenceid], [actions]) 
      VALUES 

      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100336', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100337', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100338', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100339', '1', 'ALL'),

      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100340', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100341', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100342', '1', 'ALL'),
      ('tabgrp@hcl.com', 'Tab Team', 'Infra Requisition', '100343', '1', 'ALL');
/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

 
CREATE VIEW [oas].[getAllGroupIDs] AS 
    SELECT   DISTINCT groupid,      groupmail,  memotype,   createdat,  updatedat 
    FROM [oas].[checkermaster]

GO


/*********************************************************************************************************************/
INSERT INTO [oas].[Employee_Master_VOLT]
     ([Display_Name], [EMPLOYEE_NUMBER], [EMAIL_ADDRESS], [Grade_Code], [Grade], [Department], [Job_Post])
      VALUES 

      ('AppSec deviation', '100346', 'appsec@hcl.com','IT','ITAppsec','C002:Information Technology - Infrastructure', 'Branch:Teller');



/*********************************************************************************************************************/
INSERT INTO [oas].[checkermaster]
     ([memotype], [groupid], [groupmail], [employeeid])
      VALUES 
      ('Deviation','AppSec','appsec@hcl.com', '100346');


/*********************************************************************************************************************/

INSERT INTO [oas].[checkermaster]
     ([memotype], [groupid], [groupmail], [employeeid])
      VALUES 
      ('Deviation','InfoSecFYI','infosecfyi@hcl.com', '100320'),
      ('Deviation','InfoSecFYI','infosecfyi@hcl.com', '100321'),
      ('Deviation','InfoSecFYI','infosecfyi@hcl.com', '100322'),
      ('Deviation','InfoSecFYI','infosecfyi@hcl.com', '100323');
      

/*********************************************************************************************************************/
INSERT INTO [oas].[Employee_Master_VOLT]
     ([Display_Name], [EMPLOYEE_NUMBER], [EMAIL_ADDRESS], [Grade_Code], [Grade], [Department], [Job_Post])
      VALUES 

      ('AppSec deviation', '100346', 'appsec@hcl.com','IT','ITAppsec','C002:Information Technology - Infrastructure', 'Branch:Teller');




/*********************************************************************************************************************/

ALTER TABLE [oas].[grade]
ADD [grade_order]        INT           NULL;

/*********************************************************************************************************************/

INSERT INTO [oas].[grade]
     ([Grade_Code], [Grade],[grade_order])
      VALUES 
      ('MD&CEO', 'Managing Director & CEO',1),
      ('DMD', 'Deputy Managing Director',2),
      ('ED', 'Executive Director',3),
      ('GE', 'Group Executive',4),
      ('P', 'President',5),
      ('EVP', 'Executive Vice President',6),
      ('SVP II', 'Senior Vice President II',7),
      ('SVP I', 'Senior Vice President I',8),
      ('VP', 'Vice President',9),
      ('DVP', 'Deputy Vice President',10),
      ('AVP', 'Assistant Vice President',11),
      ('SM', 'Senior Manager',12),
      ('MGR', 'Manager',13),
      ('DM', 'Deputy Manager',14),
      ('AM', 'Assistant Manager',15),
      ('AMS', 'Assistant Manager - Sales',16),
      ('OS II', 'Officer Sales II',17),
      ('OS I', 'Officer Sales I',18),
      ('O', 'Officer',19),
      ('OS', 'Officer-Sales',20),
      ('BDE', 'Business Development Executive',21);





/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[getsequenceapprovers]
    @selectedmemotype NVARCHAR(50),
    @employeeId NVARCHAR(500),
    @employeeName NVARCHAR(500),
    @departmentName NVARCHAR(500)

AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @gradecodes NVARCHAR(MAX);
    SET @gradecodes = '';
    
    -- Assign gradecodes based on selected memotype
    IF (@selectedmemotype = 'Infra Requisition')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END
    ELSE IF (@selectedmemotype = 'useraccess')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'cloudportalaccess')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'devopstoolaccess')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'ServerLicense')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Deviation')
    BEGIN
        SET @gradecodes = 'InfoSecFYI';
    END

    IF(@selectedmemotype = 'Deviation')
        BEGIN
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype AND groupid = @gradecodes
                    
                )
                AND (
                     @employeeId IS NULL OR @employeeId = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeId + '%'
                )
                AND (
                    @employeeName IS NULL OR @employeeName = '' 
                    OR Display_Name LIKE '%' + @employeeName + '%'
                )
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )
        END
    
    ELSE
        BEGIN
        -- Select eligible employees
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                (
                    --@gradecodes = '' OR
                    Grade_Code IN (SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@gradecodes, ','))
                )
                AND (
                     @employeeId IS NULL OR @employeeId = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeId + '%'
                )
                AND (
                    @employeeName IS NULL OR @employeeName = '' 
                    OR Display_Name LIKE '%' + @employeeName + '%'
                )
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )           
                

                AND EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype
                )
        END
END
GO



/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Vice President',
[Grade_Code] = 'VP'
WHERE EMPLOYEE_NUMBER IN ('100231','100232','100233','100234','100235','100236','100237','100238')



/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Senior Vice President I',
[Grade_Code] = 'SVP I'
WHERE EMPLOYEE_NUMBER IN ('100239','100240','100241','100242')


/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Senior Vice President II',
[Grade_Code] = 'SVP II'
WHERE EMPLOYEE_NUMBER IN ('100243','100244','100245','100246')

/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Executive Vice President',
[Grade_Code] = 'EVP'
WHERE EMPLOYEE_NUMBER IN ('100247','100248','100249','100250')


/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'President',
[Grade_Code] = 'P'
WHERE EMPLOYEE_NUMBER IN ('100251','100252','100253','100254')

/*********************************************************************************************************************/

UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Group Executive',
[Grade_Code] = 'GE'
WHERE EMPLOYEE_NUMBER IN ('100255','100256','100257','100258');

/*********************************************************************************************************************/

UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Executive Director',
[Grade_Code] = 'ED'
WHERE EMPLOYEE_NUMBER IN ('100259','100310','100311','100312')

/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Deputy Managing Director',
[Grade_Code] = 'DMD'
WHERE EMPLOYEE_NUMBER IN ('100313','100314','100315','100316')


/*********************************************************************************************************************/

UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Managing Director & CEO',
[Grade_Code] = 'MD&CEO'
WHERE EMPLOYEE_NUMBER IN ('100317','100318','100319','100320')

/*********************************************************************************************************************/

UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Deputy Vice President',
[Grade_Code] = 'DVP'
WHERE EMPLOYEE_NUMBER IN ('100321','100336','100337','100338')

/*********************************************************************************************************************/
UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Assistant Vice President',
[Grade_Code] = 'AVP'
WHERE EMPLOYEE_NUMBER IN ('100339','100340','100341','100342','100343')
/*********************************************************************************************************************/
/************************************************User Access Form*********************************************************************/




UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Vice President',
[Grade_Code] = 'VP'
WHERE EMPLOYEE_NUMBER IN ('100260','100261','100262')



/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Senior Vice President I',
[Grade_Code] = 'SVP I'
WHERE EMPLOYEE_NUMBER IN ('100263','100264','100265')


/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Senior Vice President II',
[Grade_Code] = 'SVP II'
WHERE EMPLOYEE_NUMBER IN ('100266','100267','100268')

/*********************************************************************************************************************/


UPDATE  [oas].[Employee_Master_VOLT]
SET 
[Grade] = 'Executive Vice President',
[Grade_Code] = 'EVP'
WHERE EMPLOYEE_NUMBER IN ('100269','100270','100288','100289')


/*********************************************************************************************************************/
update oas.groupapprovermaster
set groupworkflowname = 'infraworkflow1'
where memotype = 'Infra requisition'

update oas.groupapprovermaster
set groupworkflowname = 'axisworkflow1'
where memotype = 'Axis Messenger'

update oas.groupapprovermaster
set groupworkflowname = 'cloudworkflow1'
where memotype = 'cloudportalaccess'

update oas.groupapprovermaster
set groupworkflowname = 'enduserworkflow1'
where memotype = 'EndUserLicense'


update oas.groupapprovermaster
set groupworkflowname = 'ServerLicenseWorkflow1'
where memotype = 'ServerLicense'

update oas.groupapprovermaster
set groupworkflowname = 'useraccessWorkflow1'
where memotype = 'useraccess'

update oas.groupapprovermaster
set groupworkflowname = 'devopstoolaccessWorkflow1'
where memotype = 'devopstoolaccess'
/*********************************************************************************************************************/



INSERT INTO [oas].[checkermaster](
 [memotype], 
 [groupid] ,
 [employeeid] ,
 [groupmail]
)
VALUES
/***************************************Infra Requisition Group Approver Master Data************************************************/
( 'Infra Requisition','Tab Team','100238','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100239','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100310','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100311','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100312','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100313','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100336','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100337','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100338','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100339','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100340','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100341','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100342','tabgrp@hcl.com' ),
( 'Infra Requisition','Tab Team','100343','tabgrp@hcl.com' ),

( 'Infra Requisition','DB/IT/Middleware','100240','dbitmiddlewaregrp@hcl.com' ),
( 'Infra Requisition','DB/IT/Middleware','100241','dbitmiddlewaregrp@hcl.com' ),

( 'Infra Requisition','EY License Team','100242','eylicensegrp@hcl.com' ),
( 'Infra Requisition','EY License Team','100243','eylicensegrp@hcl.com' ),

( 'Infra Requisition','Hardware Team','100244','hardwaregrp@hcl.com' ),
( 'Infra Requisition','Hardware Team','100245','hardwaregrp@hcl.com' ),

( 'Infra Requisition','Hardware Provisioning Team','100246','hardwareprogrp@hcl.com' ),
( 'Infra Requisition','Hardware Provisioning Team','100247','hardwareprogrp@hcl.com' ),
( 'Infra Requisition','Hardware Provisioning Team','100314','hardwareprogrp@hcl.com' ),
( 'Infra Requisition','Hardware Provisioning Team','100315','hardwareprogrp@hcl.com' ),
( 'Infra Requisition','Hardware Provisioning Team','100316','hardwareprogrp@hcl.com' ),
( 'Infra Requisition','Hardware Provisioning Team','100317','hardwareprogrp@hcl.com' ),

( 'Infra Requisition','CMDB Team','100248','cmdbgrp@hcl.com' ),
( 'Infra Requisition','CMDB Team','100249','cmdbgrp@hcl.com' ),

( 'Infra Requisition','Acros Team','100250','acrosgrp@hcl.com' ),
( 'Infra Requisition','Acros Team','100251','acrosgrp@hcl.com' ),

( 'Infra Requisition','CAPM Team','100252','capmgrp@hcl.com' ),
( 'Infra Requisition','CAPM Team','100253','capmgrp@hcl.com' ),

( 'Infra Requisition','DCS Team','100254','dcsgrp@hcl.com' ),
( 'Infra Requisition','DCS Team','100255','dcsgrp@hcl.com' ),

( 'Infra Requisition','Middleware Team','100256','middlewaregrp@hcl.com' ),
( 'Infra Requisition','Middleware Team','100257','middlewaregrp@hcl.com' ),
( 'Infra Requisition','Middleware Team','100318','middlewaregrp@hcl.com' ),
( 'Infra Requisition','Middleware Team','100319','middlewaregrp@hcl.com' ),
( 'Infra Requisition','Middleware Team','100320','middlewaregrp@hcl.com' ),
( 'Infra Requisition','Middleware Team','100321','middlewaregrp@hcl.com' ),


( 'Infra Requisition','DB Team','100258','dbteamgrp@hcl.com' ),
( 'Infra Requisition','DB Team','100259','dbteamgrp@hcl.com' );


/*********************************************************************************************************************/

INSERT INTO [oas].[groupapprovermaster](
[groupworkflowname],
 [memotype], 
 [groupid] ,
 [sequenceid],
 [actions],
 [groupmail]
)
VALUES
/***************************************Infra Requisition Group Approver Master Data************************************************/
( 'infraworkflow2','Infra Requisition','Tab Team','1','ALL','tabgrp@hcl.com' ),
( 'infraworkflow2','Infra Requisition','DB/IT/Middleware','2','ALL','dbitmiddlewaregrp@hcl.com' ),
( 'infraworkflow2','Infra Requisition','Hardware Team','3','ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK','hardwaregrp@hcl.com' ),

( 'infraworkflow3','Infra Requisition','Tab Team','1','ALL','tabgrp@hcl.com' ),
( 'infraworkflow3','Infra Requisition','DB/IT/Middleware','2','ALL','dbitmiddlewaregrp@hcl.com' ),
( 'infraworkflow3','Infra Requisition','DB Team','3','ADDFYI##APPROVE','dbteamgrp@hcl.com' ),
( 'infraworkflow3','Infra Requisition','Hardware Team','4','ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK','hardwaregrp@hcl.com' );
/*********************************************************************************************************************/

UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'infraworkflow1'


UPDATE [oas].[groupapprovermaster]
SET groupworkflowname = 'infraworkflow1'
WHERE memotype = 'Infra Requisition'


UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'infraworkflow1'

/*********************************************************************************************************************/



/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [oas].[getdept]
(
    @detptname VARCHAR(500)
)
RETURNS VARCHAR(500)
AS
BEGIN
 declare @count int=0;
 declare @returndept VARCHAR(500);
 
select @count=count(*) from oas.department where departmentname=@detptname;

if @count>0
select @returndept= d.departmenttype from oas.department d where departmentname=@detptname;
else 
set @returndept='others'

return @returndept;
END;

GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[checkForValidDepartmentVerticalEmployee]
    @employeeId NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM oas.departmentvertical
    WHERE deptapprover = @employeeId
    OR deptapprover IN (
        SELECT DISTINCT cm.employeeid
        FROM oas.groupapprovermaster AS gam
        JOIN oas.checkermaster AS cm ON gam.groupid = cm.groupid
        WHERE gam.memotype = 'Axis Messenger'
    );
    
END
GO

/*********************************************************************************************************************/

CREATE TABLE [oas].[reportmaster] (
    [Id]             INT            IDENTITY (1, 1) NOT NULL,
    [reportname]     VARCHAR (500)  NOT NULL,
    [memotype]       VARCHAR (16)   NOT NULL,
    [memoid]         INT            NOT NULL,
    [memoname]       VARCHAR (50)   NOT NULL,
    [departmentid]   INT            NOT NULL,
    [departmentname] VARCHAR (1024) NOT NULL,
    [createdat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER VIEW [oas].[getworkflowmasterdata] AS 

SELECT 
    cm.employeeid,
    gam.groupworkflowname,
    gam.memotype,
    gam.groupid,
    gam.sequenceid,
    COUNT(gam.groupid) AS workflowCount,
    gam.actions,
    gam.groupmail,
    gam.createdat,
    gam.updatedat
FROM 
    oas.groupapprovermaster AS gam
JOIN 
    oas.checkermaster AS cm
    ON gam.groupid = cm.groupid AND gam.memotype = cm.memotype
GROUP BY 
    gam.groupworkflowname,
    gam.memotype,
    gam.groupid,
    gam.sequenceid,
    gam.actions,
    gam.groupmail,
    gam.createdat,
    gam.updatedat,
    cm.employeeid


GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getGroupApproversByMemotype]
    @selectedmemotype NVARCHAR(50),
    @selectedGroupWorkflowName NVARCHAR(255),
    @selectedGroupid NVARCHAR(255)
    
AS
BEGIN
    SET NOCOUNT ON;

    IF (@selectedmemotype IS NULL OR LTRIM(RTRIM(@selectedmemotype)) = '')
        BEGIN
            SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
            FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
            WHERE  gm.groupid = cm.groupid AND gm.memotype = cm.memotype 
        END
    ELSE
        BEGIN
            DECLARE @workflowname NVARCHAR(MAX);
            SET @workflowname = '';

            -- Determine the workflow name
            IF (@selectedGroupWorkflowName IS NULL OR LTRIM(RTRIM(@selectedGroupWorkflowName)) = '')
                BEGIN
                    SELECT TOP 1 @workflowname = groupworkflowname
                    FROM [oas].[groupapprovermaster]
                    WHERE memotype = @selectedmemotype
                    ORDER BY createdat DESC;
                END
            ELSE
                BEGIN
                    SET @workflowname = @selectedGroupWorkflowName;
                END
            
                IF (@selectedGroupid IS NULL OR LTRIM(RTRIM(@selectedGroupid)) = '')
                    BEGIN
                        SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
                        FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
                        WHERE gm.groupworkflowname = @workflowname AND gm.groupid = cm.groupid AND gm.memotype = cm.memotype AND gm.memotype = @selectedmemotype
                    END
                ELSE
                    BEGIN
                        SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
                        FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
                        WHERE gm.groupworkflowname = @workflowname AND gm.groupid = cm.groupid AND  gm.groupid = @selectedGroupid AND gm.memotype = cm.memotype AND gm.memotype = @selectedmemotype
                    END
                
        END

END
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getsequenceapprovers]
    @selectedmemotype NVARCHAR(50),
    @employeeIdorName NVARCHAR(500),
    @departmentName NVARCHAR(500)

AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @gradecodes NVARCHAR(MAX);
    SET @gradecodes = '';
    
    -- Assign gradecodes based on selected memotype
    IF (@selectedmemotype = 'Infra Requisition')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END
    ELSE IF (@selectedmemotype = 'User Access Form')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'End User License')
    BEGIN
        SET @gradecodes = '';
    END

    ELSE IF (@selectedmemotype = 'Cloud Portal Access')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Dev Ops Tool Access')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Server License')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Deviation')
    BEGIN
        SET @gradecodes = 'InfoSecFYI';
    END

    IF(@selectedmemotype = 'Deviation')
        BEGIN
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype AND groupid = @gradecodes
                    
                )
                AND (
                     @employeeIdorName IS NULL OR @employeeIdorName = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeIdorName + '%' OR  Display_Name LIKE '%' + @employeeIdorName + '%'
                )
                
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )
        END
    
    ELSE
        BEGIN
        -- Select eligible employees
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                (
                    @gradecodes = '' OR
                    Grade_Code IN (SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@gradecodes, ','))
                )
                AND (
                     @employeeIdorName IS NULL OR @employeeIdorName = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeIdorName + '%' OR  Display_Name LIKE '%' + @employeeIdorName + '%'
                )
                
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )           
                

                AND EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype
                )
        END
END
GO

/*********************************************************************************************************************/

update oas.groupapprovermaster
set memotype = 'User Access Form'
where memotype = 'useraccess'

/*********************************************************************************************************************/

update oas.groupapprovermaster
set memotype = 'End User License'
where memotype = 'EndUserLicense'
/*********************************************************************************************************************/


INSERT INTO [oas].[checkermaster]
     ([groupmail], [groupid], [memotype], [employeeid]) 
      VALUES 
      (NULL, 'End User', 'End User License', '100302'),


/*********************************************************************************************************************/

INSERT INTO [oas].[checkermaster]
     ([memotype],[groupid], [employeeid]) 
      VALUES 
      ( 'End User License', 'MS License Checker','100296'),
      ( 'End User License', 'MS License Checker','100297'),
      ( 'End User License', 'MS License Approver','100298'),
      ( 'End User License', 'MS License Approver','100299'),
      ( 'End User License', 'MS License Team','100300'),
      ( 'End User License', 'MS License Team','100301'),

    ( 'User Access Form', 'User Access Checker','100267'),
    ( 'User Access Form', 'User Access Checker','100268'),
    ( 'User Access Form', 'User Access Approver','100269'),
    ( 'User Access Form', 'User Access Approver','100270'),
    ( 'User Access Form', 'User Access Execution','100288'),
    ( 'User Access Form', 'User Access Execution','100289');



/*********************************************************************************************************************/



UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'infraworkflow1'

UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'axisworkflow1'


UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'enduserworkflow1'


UPDATE [oas].[groupapprovermaster]
SET createdat = GETDATE(),
updatedat = GETDATE()
WHERE groupworkflowname = 'useraccessWorkflow1'

/*********************************************************************************************************************/

INSERT INTO [oas].[checkermaster]
     ([groupmail], [groupid], [memotype], [employeeid]) 
      VALUES 
      
      (NULL, 'DCC Team', 'Axis Messenger', '100221'),
      (NULL, 'DCC Team', 'Axis Messenger', '100222'),
      (NULL, 'DCC Team', 'Axis Messenger', '100223'),
      (NULL, 'Execution Team', 'Axis Messenger', '100224'),
      (NULL, 'Execution Team', 'Axis Messenger', '100225'),
      (NULL, 'Execution Team', 'Axis Messenger', '100226');

/*********************************************************************************************************************/

INSERT INTO [oas].[userroles](
 [empnumber] ,[roleid] 
)
VALUES
( 
  '100290', '2'
),
( 
  '100290', '3'
),
( 
  '100207', '1'
),
( 
  '100290', '1'
);
/*********************************************************************************************************************/

CREATE TABLE [oas].[autocloseerrorlog] (
    [requestid]    VARCHAR (100)  NULL,
    [ErrorNumber]  VARCHAR (100)  NULL,
    [ErrorMessage] VARCHAR (2000) NULL,
    [ErrorTime]    DATETIME       NULL
);
/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [oas].[autoclose]
        @days1 int 
 AS
 
BEGIN
       
 declare @autoapprovarid int;
declare @autoapprovarname VARCHAR(100)
declare @requestid int;


select @autoapprovarid=CAST(keyvalue as int) , @autoapprovarname= keyname from oas.configurrationmaster where name='auto_approvar'
 print @autoapprovarid
DECLARE res_cur CURSOR
    FOR 
     select req.id from oas.request req WHERE req.requesttype='request' and req.status in (1,9) and DATEDIFF(DAY,req.updatedat,GETDATE())>@days1
   -- union
   -- select req.id from oas.request req  WHERE req.requesttype='draft'  and DATEDIFF(DAY,req.updatedat,GETDATE())>@days1

BEGIN TRY

OPEN res_cur
FETCH NEXT FROM res_cur INTO @requestid;

WHILE @@FETCH_STATUS = 0
    BEGIN
     print @requestid
    INSERT into oas.history (fromid, fromname, fromstatus, requestid, remarks, createdat)
    values
        (@autoapprovarid, @autoapprovarname, 5, @requestid, 'Auto closed',GETDATE());
    UPDATE oas.request set [status]=5, updatedat=GETDATE() where id=@requestid
 FETCH NEXT FROM res_cur INTO @requestid;
END

END TRY
BEGIN CATCH
 print ERROR_MESSAGE()
 INSERT INTO oas.autocloseerrorlog (requestid,ErrorNumber, ErrorMessage, ErrorTime)
    VALUES ( @requestid,  ERROR_NUMBER(), ERROR_MESSAGE(),  GETDATE() );

END CATCH

CLOSE res_cur;
DEALLOCATE res_cur;
END

GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


ALTER PROCEDURE [oas].[GroupApproversMasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[groupapprovermaster] (groupworkflowname,memotype, groupid,sequenceid, actions, groupmail,createdat,updatedat)
    SELECT [groupworkflowname],[memotype], [groupid], [sequenceid], [actions],[groupmail],[createdat],[updatedat]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        groupworkflowname NVARCHAR(255),
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255),
        createdat DATETIME2 (7),
        updatedat DATETIME2 (7)
    );
END
GO
/*********************************************************************************************************************/

INSERT INTO [oas].[Employee_Master_VOLT]
     ([Department], [Job_Post], [EMAIL_ADDRESS], [SUPER_EMPID], [EMPLOYEE_NUMBER], [Grade_Code], [Display_Name], [Grade]) 
      VALUES 

       ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp33@hcl.com', '100200', '100347', 'SVP I', 'Infra grpapr33', 'Senior Vice President I'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp34@hcl.com', '100200', '100348', 'SVP II', 'Infra grpapr34', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp35@hcl.com', '100200', '100349', 'SVP I', 'Infra grpapr35', 'Senior Vice President I'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp36@hcl.com', '100200', '100350', 'SVP II', 'Infra grpapr36', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp37@hcl.com', '100200', '100351', 'SVP I', 'Infra grpapr37', 'Senior Vice President I'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp38@hcl.com', '100200', '100352', 'SVP II', 'Infra grpapr38', 'Senior Vice President II'),


      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp43@hcl.com', '100200', '100353', 'SVP II', 'Infra grpapr43', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp44@hcl.com', '100200', '100354', 'SVP II', 'Infra grpapr44', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp45@hcl.com', '100200', '100355', 'SVP II', 'Infra grpapr45', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp46@hcl.com', '100200', '100356', 'SVP II', 'Infra grpapr46', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp47@hcl.com', '100200', '100357', 'SVP II', 'Infra grpapr47', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp48@hcl.com', '100200', '100358', 'SVP II', 'Infra grpapr48', 'Senior Vice President II'),


      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp53@hcl.com', '100200', '100359', 'SVP II', 'Infra grpapr53', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp54@hcl.com', '100200', '100360', 'EVP', 'Infra grpapr54', 'Executive Vice President'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp55@hcl.com', '100200', '100361', 'SVP II', 'Infra grpapr55', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp56@hcl.com', '100200', '100362', 'EVP', 'Infra grpapr56', 'Executive Vice President'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp57@hcl.com', '100200', '100363', 'SVP II', 'Infra grpapr57', 'Senior Vice President II'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp58@hcl.com', '100200', '100364', 'EVP', 'Infra grpapr58', 'Executive Vice President'),



      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp113@hcl.com', '100200', '100365', 'GE', 'Infra grpapr113', 'Group Executive'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp114@hcl.com', '100200', '100366', 'ED', 'Infra grpapr114', 'Executive Director'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp115@hcl.com', '100200', '100367', 'GE', 'Infra grpapr115', 'Group Executive'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp116@hcl.com', '100200', '100368', 'ED', 'Infra grpapr116', 'Executive Director'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp117@hcl.com', '100200', '100369', 'GE', 'Infra grpapr117', 'Group Executive'),
      ('C002:Information Technology - Infrastructure', 'Branch:Teller', 'infragrp118@hcl.com', '100200', '100370', 'ED', 'Infra grpapr118', 'Executive Director');

/*********************************************************************************************************************/


INSERT INTO [oas].[groupapprovermaster]
     ([groupmail], [groupworkflowname], [groupid], [memotype], [employeeid], [sequenceid], [actions]) 
      VALUES 
     
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100347', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100348', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100349', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100350', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100351', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),
      ('eylicensegrp@hcl.com', 'infraworkflow1', 'EY License Team', 'Infra Requisition', '100352', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE'),


      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100353', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),
      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100354', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),
      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100355', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),
      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100356', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),
      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100357', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),
      ('hardwaregrp@hcl.com', 'infraworkflow1', 'Hardware Team', 'Infra Requisition', '100358', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK'),


      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100359', '5', 'ADDFYI##APPROVE##SAVE'),
      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100360', '5', 'ADDFYI##APPROVE##SAVE'),
      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100361', '5', 'ADDFYI##APPROVE##SAVE'),
      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100362', '5', 'ADDFYI##APPROVE##SAVE'),
      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100363', '5', 'ADDFYI##APPROVE##SAVE'),
      ('hardwareprogrp@hcl.com', 'infraworkflow1', 'Hardware Provisioning Team', 'Infra Requisition', '100364', '5', 'ADDFYI##APPROVE##SAVE'),


      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100365', '11', 'ADDFYI##APPROVE'),
      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100366', '11', 'ADDFYI##APPROVE'),
      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100367', '11', 'ADDFYI##APPROVE'),
      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100368', '11', 'ADDFYI##APPROVE'),
      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100369', '11', 'ADDFYI##APPROVE'),
      ('dbteamgrp@hcl.com', 'infraworkflow1', 'DB Team', 'Infra Requisition', '100370', '11', 'ADDFYI##APPROVE');


/*********************************************************************************************************************/


INSERT INTO [oas].[checkermaster]
     ([groupmail], [groupid], [memotype], [employeeid]) 
      VALUES 
      

      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100347'),
      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100348'),
      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100349'),
      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100350'),
      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100351'),
      ('eylicensegrp@hcl.com', 'EY License Team', 'Infra Requisition', '100352'),

      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100353'),
      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100354'),
      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100355'),
      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100356'),
      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100357'),
      ('hardwaregrp@hcl.com', 'Hardware Team', 'Infra Requisition', '100358'),

      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100359'),
      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100360'),
      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100361'),
      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100362'),
      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100363'),
      ('hardwareprogrp@hcl.com', 'Hardware Provisioning Team', 'Infra Requisition', '100364'),

      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100365'),
      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100366'),
      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100367'),
      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100368'),
      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100369'),
      ('dbteamgrp@hcl.com', 'DB Team', 'Infra Requisition', '100370');

/*********************************************************************************************************************/

CREATE TABLE [oas].[memotype] (
    [Id]         INT           CONSTRAINT [DEFAULT_memotype_Id] DEFAULT ((0)) NULL,
    [memoname]   VARCHAR (50)  NOT NULL,
    [submemoref] VARCHAR (100) NULL,
    [createdat]  DATETIME      DEFAULT (getdate()) NULL,
    [updatedat]  DATETIME      DEFAULT (getdate()) NULL,
    [sortorder]  INT           DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_memotype] PRIMARY KEY CLUSTERED ([memoname] ASC)
);

/*********************************************************************************************************************/

CREATE TABLE [oas].[reportmemotypes] (
    [Id]         INT          IDENTITY (1, 1) NOT NULL,
    [reportid]   INT          NOT NULL,
    [memoname]   VARCHAR (50) NOT NULL,
    [memotypeid] INT          NOT NULL,
    [createdat]  DATETIME     DEFAULT (getdate()) NOT NULL,
    [updatedat]  DATETIME     DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([memoname]) REFERENCES [oas].[memotype] ([memoname]),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[submemotype] (
    [id]        INT          IDENTITY (1, 1) NOT NULL,
    [memoname]  VARCHAR (50) NULL,
    [memoid]    INT          NOT NULL,
    [createdat] DATETIME     DEFAULT (getdate()) NULL,
    [updatedat] DATETIME     DEFAULT (getdate()) NULL,
    CONSTRAINT [pk_submemo] PRIMARY KEY CLUSTERED ([id] ASC)
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[reportaccess] (
    [reportid]   INT           IDENTITY (1, 1) NOT NULL,
    [reportname] VARCHAR (500) NOT NULL,
    [createdat]  DATETIME      DEFAULT (getdate()) NOT NULL,
    [updatedat]  DATETIME      DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([reportid] ASC)
);
/*********************************************************************************************************************/

CREATE TABLE [oas].[reportspoc] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [reportid]  INT            NOT NULL,
    [spocid]    INT            NOT NULL,
    [spocname]  VARCHAR (1024) NULL,
    [createdat] DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat] DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);

DROP TABLE [oas].[reportspoc];


CREATE TABLE [oas].[reportspoc] (
    [Id]           INT            IDENTITY (1, 1) NOT NULL,
    [reportid]     INT            NOT NULL,
    [employeeid]   INT            NOT NULL,
    [employeename] VARCHAR (1024) NULL,
    [createdat]    DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]    DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportmaster] ([Id]) ON DELETE CASCADE
);



/*********************************************************************************************************************/

CREATE TABLE [oas].[reportdepartment] (
    [Id]           INT      IDENTITY (1, 1) NOT NULL,
    [reportid]     INT      NOT NULL,
    [departmentid] INT      NOT NULL,
    [createdat]    DATETIME DEFAULT (getdate()) NOT NULL,
    [updatedat]    DATETIME DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([departmentid]) REFERENCES [oas].[department] ([Id]),
    FOREIGN KEY ([reportid]) REFERENCES [oas].[reportaccess] ([reportid]) ON DELETE CASCADE
);


/*********************************************************************************************************************/

INSERT INTO [oas].[reportspoc]
     ([reportid], [employeeid], [employeename]) 
      VALUES 
      ('1', '100203', 'Sriram There/HR'),
      ('2', '100202', 'Pavithra/OFS'),
      ('3', '100201', 'Manisha/OFS'),
      ('4', '100200', 'Ram M/MGR'),
      ('2', '100203', 'Sriram There/HR'),
      ('3', '100202', 'Pavithra/OFS'),
      ('5', '100203', 'Sriram There/HR'),
      ('6', '100203', 'Sriram There/HR'),
      ('7', '100203', 'Sriram There/HR'),
      ('8', '100203', 'Sriram There/HR'),
      ('9', '100203', 'Sriram There/HR'),
      ('10', '100203', 'Sriram There/HR'),
      ('11', '100203', 'Sriram There/HR'),
      ('5', '100202', 'Pavithra/OFS'),
      ('6', '100202', 'Pavithra/OFS'),
      ('7', '100202', 'Pavithra/OFS'),
      ('8', '100202', 'Pavithra/OFS'),
      ('9', '100202', 'Pavithra/OFS'),
      ('10', '100202', 'Pavithra/OFS'),
      ('11', '100202', 'Pavithra/OFS'),
      ('12', '100200', 'Ram Maringanti/MGR'),
      ('12', '100201', 'Manisha Kadali/OFR_Sales_I'),
      ('13', '100200', 'Ram Maringanti/MGR'),
      ('13', '100201', 'Manisha Kadali/OFR_Sales_I'),
      ('14', '100200', 'Ram Maringanti/MGR'),
      ('14', '100201', 'Manisha Kadali/OFR_Sales_I'),
      ('15', '100290', 'Team2Dev/VP');
/*********************************************************************************************************************/

CREATE TABLE [oas].[reportmaster] (
    [Id]             INT            IDENTITY (1, 1) NOT NULL,
    [reportname]     VARCHAR (500)  NOT NULL,
    [memotype]       VARCHAR (16)   NULL,
    [memoid]         INT            NULL,
    [memoname]       VARCHAR (50)   NULL,
    [departmentid]   INT            NULL,
    [departmentname] VARCHAR (1024) NULL,
    [createdat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


/*********************************************************************************************************************/

CREATE TABLE [oas].[reportmaster] (
    [Id]             INT            IDENTITY (1, 1) NOT NULL,
    [reportname]     VARCHAR (500)  NOT NULL,
    [memotype]       VARCHAR (16)   NULL,
    [memoid]         INT            NULL,
    [memoname]       VARCHAR (50)   NULL,
    [departmentid]   INT            NULL,
    [departmentname] VARCHAR (1024) NULL,
    [createdat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    [updatedat]      DATETIME       DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);
/*********************************************************************************************************************/


INSERT INTO [oas].[reportmaster]
     ([memoname], [reportname], [departmentname], [memoid], [departmentid], [memotype]) 
      VALUES 
      ('All', 'Admin', 'All', '0', '0', 'OAS'),
      ('Non - Financial', 'Admin_IT', 'C002:Information Technology', '1', '1', 'OAS'),
      ('Non - Financial', 'Admin_All', 'All', '1', '0', 'OAS'),
      ('Non - Financial', 'Admin_ServiceRecovery', 'C002:Service Recovery', '1', '28', 'OAS'),
      ('CBO Monitoring', 'CBO Admin', 'All', '8', '0', 'CBO'),
      ('CBO Monitoring', 'CBO Admin', 'S1634:Corporate Banking Branch (CBB), Hyderabad', '8', '10', 'CBO'),
      ('CBO Monitoring', 'CBO Admin', 'S1541:Corporate Banking Branch (CBB), Bangalore', '8', '12', 'CBO'),
      (NULL, 'CRES', 'C002:Corporate Real Estate Services (CRES)', NULL, '27', NULL),
      ('Deviation', 'Deviation', NULL, '17', NULL, 'OAS'),
      (NULL, 'IO', NULL, NULL, NULL, NULL),
      ('Infra Requisition', 'Infra', NULL, '9', NULL, 'OAS'),
      ('Non - Financial', 'Admin', '', '1', NULL, 'OAS'),
      ('Non - Financial', 'Admin', '', '1', NULL, 'OAS'),
      ('CBO Monitoring', 'Admin', 'W1530:Corporate Banking Branch (CBB), Ahmedabad', '8', '7', 'CBO');
/*********************************************************************************************************************/

INSERT INTO [oas].[masterdata]
     ([categoryname], [type], [categoryvalue], [categoryid], [isskipped]) 
      VALUES 
      ('financial_submemo', NULL, 'hi', '10AECBD9-1B2D-4C80-BC75-2EA5C2C373B9', '-1'),
      ('financial_submemo1', NULL, 'Hello World', '95AA363F-D88D-46C0-853F-3BD00AAB369E', '0'),
      ('IOUsers', NULL, '100201', 'A32B7783-0672-44F2-AF67-AFEEBF9BE6CA', '0'),
      ('IOUsers', NULL, '100202', '6D9DE5E2-10C7-456D-855E-4DA934A3F915', '0'),
      ('IOUsers', NULL, '100203', '6D6883B8-C535-4AA8-9657-4D971CE08485', '0');

/*******************************************7th July 2025**************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getGroupApproversByMemotype]
    @selectedmemotype NVARCHAR(50),
    @selectedGroupWorkflowName NVARCHAR(255),
    @selectedGroupid NVARCHAR(255)
    
AS
BEGIN
    SET NOCOUNT ON;

    IF (@selectedmemotype IS NULL OR LTRIM(RTRIM(@selectedmemotype)) = '')
        BEGIN
        /*
            SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
            FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
            WHERE  gm.groupid = cm.groupid AND gm.memotype = cm.memotype 
        */

        SELECT * FROM [oas].[getAllGroupApprovers]

        END
    ELSE
        BEGIN
            DECLARE @workflowname NVARCHAR(MAX);
            SET @workflowname = '';

            -- Determine the workflow name
            IF (@selectedGroupWorkflowName IS NULL OR LTRIM(RTRIM(@selectedGroupWorkflowName)) = '')
                BEGIN
                /*
                    SELECT TOP 1 @workflowname = groupworkflowname
                    FROM [oas].[groupapprovermaster]
                    WHERE memotype = @selectedmemotype
                    ORDER BY createdat DESC;
                */

                SELECT TOP 1 @workflowname = groupworkflowname 
                FROM [oas].[getAllGroupApprovers] 
                WHERE memotype = @selectedmemotype
                ORDER BY createdat DESC;

                END
            ELSE
                BEGIN
                    SET @workflowname = @selectedGroupWorkflowName;
                END
            
                IF (@selectedGroupid IS NULL OR LTRIM(RTRIM(@selectedGroupid)) = '')
                    BEGIN
                    /*
                        SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
                        FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
                        WHERE gm.groupworkflowname = @workflowname AND gm.groupid = cm.groupid AND gm.memotype = cm.memotype AND gm.memotype = @selectedmemotype
                    */

                    SELECT * FROM [oas].[getAllGroupApprovers] 
                    WHERE groupworkflowname = @workflowname AND memotype = @selectedmemotype


                    END
                ELSE
                    BEGIN
                    /*
                        SELECT DISTINCT gm.groupid, gm.groupworkflowname, gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions
                        FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
                        WHERE gm.groupworkflowname = @workflowname AND gm.groupid = cm.groupid AND  gm.groupid = @selectedGroupid AND gm.memotype = cm.memotype AND gm.memotype = @selectedmemotype
                    */

                    SELECT * FROM [oas].[getAllGroupApprovers] 
                    WHERE groupworkflowname = @workflowname AND groupid = @selectedGroupid AND memotype = @selectedmemotype

                    END
                
        END

END
GO



/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[getAllGroupApprovers] AS 

SELECT DISTINCT gm.groupid, gm.groupworkflowname,  gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions, gm.createdat, gm.updatedat
            FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
            WHERE  gm.groupid = cm.groupid AND gm.memotype = cm.memotype


GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER VIEW [oas].[groupapproverpendinglist] AS
SELECT request.*, groupmaster.employeeid
FROM [oas].[request] AS request
/*
JOIN [oas].[groupapprovermaster] AS groupmaster */
JOIN [oas].[getAllGroupApprovers] AS groupmaster
    ON request.currentusername = groupmaster.groupid
WHERE request.[status] != 4 
  AND request.currentuserstatus = 4 
  AND request.requesttype = 'request'
GO

/*********************************************************************************************************************/

CREATE TABLE [oas].[groupapprovermaster] (
    [Id]                INT           IDENTITY (1, 1) NOT NULL,
    [memotype]          VARCHAR (50)  NULL,
    [groupid]           VARCHAR (255) NULL,
    [employeeid]        VARCHAR (50)  NULL,
    [sequenceid]        INT           NULL,
    [actions]           VARCHAR (255) NULL,
    [groupmail]         VARCHAR (255) NULL,
    [createdat]         DATETIME2 (7) CONSTRAINT [DEFAULT_groupapprovermaster_createdat] DEFAULT (getdate()) NULL,
    [updatedat]         DATETIME2 (7) CONSTRAINT [DEFAULT_groupapprovermaster_updatedat] DEFAULT (getdate()) NULL,
    [groupworkflowname] VARCHAR (255) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);



/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [oas].[addMutlipleFYIs]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

    DECLARE @fyiid INT;

    INSERT INTO [oas].[fyi] ( fromid,fromname,requestid,remarks, ip, createdat, updatedat)
    SELECT  [fromid], [fromname], [requestid], [remarks], [ip], [createdat], [updatedat]
    FROM OPENJSON(@inputArrayObj, '$.fyi')
    WITH (
        
        fromid INT,
        fromname NVARCHAR(255),
        requestid INT,
        remarks NVARCHAR(MAX),
        ip NVARCHAR (50),
        createdat  DATETIME,
        updatedat  DATETIME
    );

    SET @fyiid = SCOPE_IDENTITY();

    INSERT INTO [oas].[fyiperson] ( toid,toname,deptid,deptname, fyiid, requestid, createdat, updatedat)
    SELECT  [toid], [toname], [deptid], [deptname], @fyiid, [requestid], [createdat], [updatedat]
    FROM OPENJSON(@inputArrayObj, '$.fyiperson')
    WITH (
        
        toid NVARCHAR(100),
        toname NVARCHAR(100),
        deptid NVARCHAR(100),
        deptname NVARCHAR(100),
        requestid INT,
        createdat  DATETIME,
        updatedat  DATETIME
    );

    COMMIT;
    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH

END
GO


/*********************************************************************************************************************/

DELETE FROM [oas].[usersaccessmaster];

INSERT INTO [oas].[usersaccessmaster]
     ([departmentname], [type], [employeeid]) 
      VALUES 
      (NULL, 'Axis Messenger Users', '100215'),
      (NULL, 'Axis Messenger Users', '100216'),
      (NULL, 'Axis Messenger Users', '100217'),
      (NULL, 'Axis Messenger Users', '100218'),
      (NULL, 'Axis Messenger Users', '100219'),
      (NULL, 'Axis Messenger Users', '100220'),

      (NULL, 'Axis Messenger Users', '100221'),
      (NULL, 'Axis Messenger Users', '100222'),
      (NULL, 'Axis Messenger Users', '100223'),

      (NULL, 'Axis Messenger Users', '100224'),
      (NULL, 'Axis Messenger Users', '100225'),
      (NULL, 'Axis Messenger Users', '100226'),

      (NULL, 'Axis Messenger Users', '100227'),
      (NULL, 'Axis Messenger Users', '100228'),
      (NULL, 'Axis Messenger Users', '100229'),
      (NULL, 'Axis Messenger Users', '100230'),
      (NULL, 'Axis Messenger Users', '100200'),

      (NULL, 'Axis Messenger Users', '100324'),
      (NULL, 'Axis Messenger Users', '100325'),
      (NULL, 'Axis Messenger Users', '100326'),
      (NULL, 'Axis Messenger Users', '100290');


/*********************************************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* JOB Schedular - resetting the remaining quota with actual quota on 1st day of every month */

CREATE PROCEDURE [oas].[resetAxisMessengerQuota]
   
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [oas].[departmentvertical]
    SET remainingquota = quota 


END
GO



/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
ALTER FUNCTION [oas].[getcount]
(
    @input VARCHAR(255)
)
RETURNS @result TABLE (functionality varchar(20), count INT)
AS
BEGIN
 
    DECLARE @fyicount INT = 0
    DECLARE @upcomingcount INT = 0
    DECLARE @pendingcount INT = 0
    DECLARE @querycount INT = 0
    DECLARE @pendinggroupapproverscount INT = 0
 
    select @fyicount=count(*) from oas.fyilist where toid=@input
    select @querycount=count(*) from oas.querylist where currentuser=@input
    select @pendingcount=count(*) from oas.request where currentuser=@input and status in (1,9,71) and currentuserstatus!=4
    select @upcomingcount=count(*) from oas.upcominglist where approvarid=@input
    /*select @pendinggroupapproverscount=count(*) from oas.groupapproverpendinglist where employeeid = @input*/
    select @pendinggroupapproverscount=count(distinct axisrequestid) from oas.groupapproverpendinglist where employeeid = @input
 
    INSERT INTO @result
    VALUES ('Pending',@pendingcount+@pendinggroupapproverscount);
    INSERT INTO @result
    VALUES ('Upcoming',@upcomingcount);
    INSERT INTO @result
    VALUES ('Queried',@querycount);
    INSERT INTO @result
    VALUES ('FYI',@fyicount);
 
    RETURN
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getsequenceapprovers]
    @selectedmemotype NVARCHAR(50),
    @employeeIdorName NVARCHAR(500),
    @departmentName NVARCHAR(500)

AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @gradecodes NVARCHAR(MAX);
    SET @gradecodes = '';
    
    -- Assign gradecodes based on selected memotype
    IF (@selectedmemotype = 'Infra Requisition')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END
    ELSE IF (@selectedmemotype = 'User Access Form')
    BEGIN
        SET @gradecodes = 'VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'End User License')
    BEGIN
        SET @gradecodes = '';
    END

    ELSE IF (@selectedmemotype = 'Cloud Portal Access')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Dev Ops Tool Access')
    BEGIN
        SET @gradecodes = 'AVP,DVP,VP, SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Server License')
    BEGIN
        SET @gradecodes = 'SVP I, SVP II, EVP, P, GE, ED, DMD, MD&CEO';
    END

    ELSE IF (@selectedmemotype = 'Deviation')
    BEGIN
        SET @gradecodes = 'InfoSecFYI';
    END

    IF(@selectedmemotype = 'Deviation')
        BEGIN
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype AND groupid = @gradecodes
                    
                )
                AND (
                     @employeeIdorName IS NULL OR @employeeIdorName = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeIdorName + '%' OR  Display_Name LIKE '%' + @employeeIdorName + '%'
                )
                
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )
        END
    
    ELSE
        BEGIN
        -- Select eligible employees
            SELECT * 
            FROM [oas].[user_view] 
            WHERE 
                (
                    @gradecodes = '' OR
                    Grade_Code IN (SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@gradecodes, ','))
                )
                AND (
                     @employeeIdorName IS NULL OR @employeeIdorName = '' 
                    OR EMPLOYEE_NUMBER LIKE '%' + @employeeIdorName + '%' OR  Display_Name LIKE '%' + @employeeIdorName + '%'
                )
                
                AND (
                    @departmentName IS NULL OR @departmentName = '' 
                    OR Department LIKE '%' + @departmentName + '%'
                )           
                

                AND EMPLOYEE_NUMBER NOT IN 
                (
                    SELECT [employeeid] 
                    FROM [oas].[checkermaster]
                    WHERE memotype = @selectedmemotype
                )
        END
END
GO

/*********************************************************************************************************************/

ALTER TABLE [oas].[checkermaster]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[coremaster]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[departmentvertical]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[groupapprovermaster]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[infratemplatedetails]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[masterdata]
ADD [modifiedby]   VARCHAR (255)   NULL;

ALTER TABLE [oas].[usersaccessmaster]
ADD [modifiedby]   VARCHAR (255)   NULL;
/*********************************************************************************************************************/


INSERT INTO [oas].[checkermaster]
     ([groupid],  [memotype], [employeeid]) 
      VALUES 
      
      ( 'Axis Messenger Admin', 'Axis Messenger', '100290'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100200'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100201'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100323'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100322'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100334'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100335'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100333'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100332'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100328'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100329'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100324'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100325'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100330'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100331'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100205'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100206'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100332'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100328'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100329'),
      ( 'Axis Messenger Admin', 'Axis Messenger', '100324');

/********************************************11th July 2025 *************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


ALTER PROCEDURE [oas].[checkermasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[checkermaster] ( groupid,employeeid,memotype, modifiedby)
    SELECT  [groupid], [employeeid], [memotype], [modifiedby]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        memotype NVARCHAR(50),
        modifiedby NVARCHAR(255)
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[checkermasterUpdateInsert]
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
        (groupid, employeeid, memotype, modifiedby)
    SELECT [groupid], [employeeid], [memotype], [modifiedby]
    FROM OPENJSON(@currentList)
    WITH (
        
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        memotype NVARCHAR(50),
        modifiedby NVARCHAR(255)
    );
END
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[DepartmentVerticalMultiInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[departmentvertical] 
    ([deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation], modifiedby)
    SELECT [deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation], [modifiedby]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        [deptid]                 VARCHAR (50) , 
        [deptkey]              VARCHAR (50) ,
        [deptname]          VARCHAR (255) ,
        [deptapprover]    VARCHAR (255) ,
        [quota]                   INT ,
        [remainingquota] INT,
        [designation]         VARCHAR (255),
        [modifiedby] NVARCHAR(255)
    );
END
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[DepartmentVerticalUpdateInsert]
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
    ([deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation], [modifiedby])
    SELECT [deptid] ,[deptkey] ,[deptname] ,[deptapprover] ,[quota] ,[remainingquota] ,[designation], [modifiedby]
    FROM OPENJSON(@currentList)
    WITH (
        [deptid]                 VARCHAR (50) , 
        [deptkey]              VARCHAR (50) ,
        [deptname]          VARCHAR (255) ,
        [deptapprover]    VARCHAR (255) ,
        [quota]                   INT ,
        [remainingquota] INT,
        [designation]         VARCHAR (255),
        [modifiedby] NVARCHAR(255) 
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


ALTER PROCEDURE [oas].[GroupApproversMasterMultipleInsert]
    @inputArrayObj NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[groupapprovermaster] (groupworkflowname,memotype, groupid,sequenceid, actions, groupmail,createdat,updatedat, modifiedby)
    SELECT [groupworkflowname],[memotype], [groupid], [sequenceid], [actions],[groupmail],[createdat],[updatedat], [modifiedby]
    FROM OPENJSON(@inputArrayObj)
    WITH (
        groupworkflowname NVARCHAR(255),
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255),
        createdat DATETIME2 (7),
        updatedat DATETIME2 (7),
        modifiedby NVARCHAR(255)
    );
END
GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[GroupApproversMasterUpdateInsert]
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
        (memotype, groupid, employeeid, sequenceid, actions, groupmail, modifiedby)
    SELECT [memotype], [groupid], [employeeid], [sequenceid], [actions],[groupmail], [modifiedby]
    FROM OPENJSON(@currentList)
    WITH (
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        employeeid NVARCHAR(50),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255),
        modifiedby NVARCHAR(255)
    );
END
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[UsersAccessMasterMultiInsert]
    @useraccessList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [oas].[usersaccessmaster] 
    ([type] ,[employeeid], [modifiedby]  )
    SELECT [type] ,[employeeid], [modifiedby]
    FROM OPENJSON(@useraccessList)
    WITH (
        [type]         VARCHAR (50) ,
        [employeeid]        VARCHAR (50),
        [modifiedby] NVARCHAR(255) 
    );
END
GO
/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER VIEW [oas].[groupapprovedlist]
AS
SELECT 
    request.Id,
    request.initiatorid,
    request.initiatorname,
    request.requesttype,
    request.subject,
    request.memotypeid,
    request.submemotypeid,
    request.memoname,
    request.submemoname,
    request.initiatordept,
    request.axisrequestid,
    request.status,
    request.ip,
    request.currentuser,
    request.currentuserstatus,
    request.createdat,
    request.updatedat,
    request.assigneddate,
    request.overallcompletiondate,
    request.currentusername, 
    g.approvarname,
    g.approvarid,
    g.status AS groupapproverstatus,
    g.groupid,
    g.isskipped
FROM 
    [oas].[request] 
INNER JOIN 
    [oas].[groupapprovers] g ON request.id = g.requestid
WHERE 
    g.status IN (4, 94)
    AND request.requesttype = 'request'
    AND request.status NOT IN (3, 4, 5, 12)

UNION

SELECT 
    request.Id,
    request.initiatorid,
    request.initiatorname,
    request.requesttype,
    request.subject,
    request.memotypeid,
    request.submemotypeid,
    request.memoname,
    request.submemoname,
    request.initiatordept,
    request.axisrequestid,
    request.status,
    request.ip,
    request.currentuser,
    request.currentuserstatus,
    request.createdat,
    request.updatedat,
    request.assigneddate,
    request.overallcompletiondate,
    request.currentusername, 
    g.approvarname,
    g.approvarid,
    g.status AS groupapproverstatus,
    g.groupid,
    g.isskipped
FROM 
    [oas].[request] 
INNER JOIN 
    [oas].[groupapprovers] g ON request.id = g.requestid
WHERE 
    g.status IN (4, 94)
    AND request.requesttype = 'request'
    AND request.status = 4
    AND request.updatedat >= DATEADD(DAY, -30, GETDATE())
GO


/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER VIEW [oas].[groupapproverpendinglist] AS
SELECT request.*, groupmaster.employeeid
FROM [oas].[request] AS request
/*
JOIN [oas].[groupapprovermaster] AS groupmaster */
JOIN [oas].[getAllGroupApprovers] AS groupmaster
    ON request.currentusername = groupmaster.groupid 
WHERE request.[status] in (1,9,71)
  AND request.currentuserstatus = 4 
  AND request.requesttype = 'request'
GO

/***************************************************14th July 2024******************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [oas].[searchdepartment]
    @departmentName NVARCHAR(1024),
    @isCBO TINYINT
AS
BEGIN
    SET NOCOUNT ON;

    IF (@isCBO = 1)
    BEGIN
        SELECT * FROM oas.department WHERE (departmenttype IS NULL OR departmenttype = 'CBO Departments') AND departmentname LIKE '%' + @departmentName + '%';
    END
    ELSE 
    BEGIN
        SELECT * FROM oas.department WHERE (departmenttype IS NULL OR departmenttype <> 'CBO Departments') AND departmentname LIKE '%' + @departmentName + '%';
    END
END
GO


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [oas].[cresreport]
 
(
 @deptname VARCHAR(255),
 @fromdatep VARCHAR(30),-- 
 @todatep VARCHAR(30)
)
 returns @result TABLE (
    status varchar(50),
    axisrequestid varchar(50),
    initiatorname varchar(100),
    initiatordept varchar(100),
    memoname varchar(50),
    subject text,
    totalcapex varchar(50),
    totalopex varchar(50),
    dopcapex varchar(100),
    dopopex varchar(100),
    updatedat datetime,
    action text,
    actionby text
    ) 
as
BEGIN

    set @todatep = @todatep+' 23:59:58 '
    set @fromdatep= @fromdatep+' 00:00:00'


    insert into @result
    select (select [description]
        from oas.[status]
        where code=req.status) status, 
        req.axisrequestid, 
        req.initiatorname, 
        req.initiatordept, 
        req.memoname,
        req.subject, 
        (select capextotalamt
        from oas.financial
        where requestid=req.id ) totalcapex,
        (select opextotalamt
        from oas.financial
        where requestid=req.id ) totalopex,
        (select capexdelegation
        from oas.financial
        where requestid=req.id ) dopcapex,
        (select opexdelegation
        from oas.financial
        where requestid=req.id ) dopopex,
        req.updatedat,
        (
    SELECT STRING_AGG(a.[state],',')
        from (
select (select [description]
                from oas.[status]
                where code=fromstatus) state
            from oas.history
            where requestid=req.id
) as a
) action,
        (select STRING_AGG(fromname,',')
        from oas.history
        where requestid=req.id) actionby

    from oas.request req
    where requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
        and initiatordept=@deptname
    RETURN
END;



GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [oas].[reportbydeptadmin]
 
(
 @deptname VARCHAR(255),
 @fromdatep VARCHAR(30),-- 
 @todatep VARCHAR(30)
)
 returns @result TABLE (
    status varchar(50),
    axisrequestid varchar(50),
    initiatorname varchar(100),
    initiatordept varchar(100),
    memoname varchar(50),
    subject text,
    totalcapex varchar(50),
    totalopex varchar(50),
    dopcapex varchar(100),
    dopopex varchar(100),
    createdat datetime,
    updatedat datetime
   
    ) 
as
BEGIN

    set @todatep = @todatep+' 23:59:58 '
    set @fromdatep= @fromdatep+' 00:00:00'


    insert into @result
    select (select [description]
        from oas.[status]
        where code=req.status) status, 
        req.axisrequestid, 
        req.initiatorname, 
        req.initiatordept, 
        req.memoname,
        req.subject, 
        (select capextotalamt
        from oas.financial
        where requestid=req.id ) totalcapex,
        (select opextotalamt
        from oas.financial
        where requestid=req.id ) totalopex,
        (select capexdelegation
        from oas.financial
        where requestid=req.id ) dopcapex,
        (select opexdelegation
        from oas.financial
        where requestid=req.id ) dopopex,
        req.createdat,
        req.updatedat
       

    from oas.request req
    where requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
        and initiatordept=@deptname
    RETURN
END;



GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [oas].[reportbyuseradmin]
 
(
 @user VARCHAR(255),
 @fromdatep VARCHAR(30),-- 
 @todatep VARCHAR(30)
)
 returns @result TABLE (
    status varchar(50),
    axisrequestid varchar(50),
    initiatorname varchar(100),
    initiatordept varchar(100),
    memoname varchar(50),
    subject text,
    totalcapex varchar(50),
    totalopex varchar(50),
    dopcapex varchar(100),
    dopopex varchar(100),
    createdat datetime,
    updatedat datetime
   
    ) 
as
BEGIN

    set @todatep = @todatep+' 23:59:58 '
    set @fromdatep= @fromdatep+' 00:00:00'


    insert into @result
    select (select [description]
        from oas.[status]
        where code=req.status) status, 
        req.axisrequestid, 
        req.initiatorname, 
        req.initiatordept, 
        req.memoname,
        req.subject, 
        (select capextotalamt
        from oas.financial
        where requestid=req.id ) totalcapex,
        (select opextotalamt
        from oas.financial
        where requestid=req.id ) totalopex,
        (select capexdelegation
        from oas.financial
        where requestid=req.id ) dopcapex,
        (select opexdelegation
        from oas.financial
        where requestid=req.id ) dopopex,
        req.createdat,
        req.updatedat
       

    from oas.request req
    where requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
        and initiatordept=@user
    RETURN
END;



GO

/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [oas].[userreport]
 
(
 @loguser VARCHAR(255),
 @fromdatep VARCHAR(30),-- 
 @todatep VARCHAR(30)

)
 returns @result TABLE (

    [Id] [int] NOT NULL,
    [initiatorid] [int] NULL,
    [initiatorname] [varchar](255) NULL,
    [description] [text] NULL,
    [initiatorremarks] [text] NULL,
    [requesttype] [varchar](10) NULL,
    [subject] [varchar](5000) NULL,
    [memotypeid] [int] NULL,
    [submemotypeid] [int] NULL,
    [memoname] [varchar](255) NULL,
    [submemoname] [varchar](255) NULL,
    [initiatordept] [varchar](255) NULL,
    [axisrequestid] [varchar](255) NULL,
    [status] [int] NULL,
    [ip] [varchar](50) NULL,
    [currentuser] [varchar](255) NULL,
    [currentuserstatus] [int] NULL,
    [createdat] [datetime] NOT NULL,
    [updatedat] [datetime] NOT NULL,
    [assigneddate] [datetime] NULL,
    [overallcompletiondate] [datetime] NULL,
    [currentusername] [varchar](255) NULL,
    flowtype varchar(10) ,
    statusdesc varchar(100) 
    ) 

as
BEGIN
    declare @existscondition nvarchar(max)='';
    declare @condition nvarchar(200)='';
    declare  @temp TABLE ([Id] [int] NOT NULL,
        workflow varchar(10),status int  );
    set @todatep = @todatep+' 23:59:58 '
    set @fromdatep= @fromdatep+' 00:00:00'


    insert into @temp
                    select id, 'workflow' as flowtype,status
        from oas.request req
        where initiatorid=@loguser and requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
    UNION
        select req.id, 'workflow' as flowtype,status
        from oas.request req
        where  requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
            and exists(
            select id
            from oas.approvar app
            where app.approvarid=@loguser and app.status in (4,5,90,94,91,1) and app.requestid=req.id)
    UNION
        select req.id, 'workflow' as flowtype,status
        from oas.request req
        where  requesttype='request' and Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
            and
            exists(
            select id
            from oas.groupapprovers app
            where app.approvarid=@loguser and app.status in (4,5,90,94,91,1) and app.requestid=req.id
        )
    UNION
        select req.id, 'fyi' as flowtype,status
        from oas.request req
        where  requesttype='request'  and
            Cast( @fromdatep as datetime)<=req.updatedat and Cast( @todatep as datetime)>=req.updatedat
            and
            exists(
        select id
            from oas.fyiperson fyi
            where fyi.requestid=req.id and fyi.toid=@loguser)

    insert into @result
        ([Id]
        ,[initiatorid]
        ,[initiatorname]
        ,[description]
        ,[initiatorremarks]
        ,[requesttype]
        ,[subject]
        ,[memotypeid]
        ,[submemotypeid]
        ,[memoname]
        ,[submemoname]
        ,[initiatordept]
        ,[axisrequestid]
        ,[status]
        ,[ip]
        ,[currentuser]
        ,[currentuserstatus]
        ,[createdat]
        ,[updatedat]
        ,[assigneddate]
        ,[overallcompletiondate]
        ,[currentusername],flowtype
        ,statusdesc)
    select req.*, t.workflow,(select [description] from oas.[status] where code=t.[status])
    from oas.request req, @temp t
    where req.Id=t.id
    RETURN
END;
GO


/*********************************************************************************************************************/

ALTER TABLE [oas].[reportspoc]
DROP COLUMN spocid, spocname;


ALTER TABLE [oas].[reportspoc]
ADD [employeeid]         INT            NOT NULL,
[employeename]       VARCHAR (1024) NULL,
[employeedepartment] VARCHAR (1024) NULL;

/*********************************************************************************************************************/

ALTER TABLE [oas].[status]
    ADD [code] INT NULL;

/*********************************************************************************************************************/



/****************************************[oas].[groupapprovermaster_14thJuly2025] Data Insert Query START****************************************************/
DELETE FROM [oas].[groupapprovermaster];

INSERT INTO [oas].[groupapprovermaster]
     ([groupmail], [createdat], [groupworkflowname], [groupid], [modifiedby], [memotype], [employeeid], [sequenceid], [actions], [updatedat]) 
      VALUES 
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Approver Team', NULL, 'Cloud Portal Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Approver Team', NULL, 'Cloud Portal Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Approver Team', NULL, 'Cloud Portal Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Approver Team', NULL, 'Cloud Portal Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Executor Team', NULL, 'Cloud Portal Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Executor Team', NULL, 'Cloud Portal Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Executor Team', NULL, 'Cloud Portal Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'cloudworkflow1', 'Cloud CoE Executor Team', NULL, 'Cloud Portal Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Approver', NULL, 'Dev Ops Tool Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Approver', NULL, 'Dev Ops Tool Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Approver', NULL, 'Dev Ops Tool Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Approver', NULL, 'Dev Ops Tool Access', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Executor', NULL, 'Dev Ops Tool Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Executor', NULL, 'Dev Ops Tool Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Executor', NULL, 'Dev Ops Tool Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'devopstoolaccessWorkflow1', 'Dev Ops Tool CoE Team Executor', NULL, 'Dev Ops Tool Access', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'DCC Team', NULL, 'Axis Messenger', '', '1', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'DCC Team', NULL, 'Axis Messenger', '', '1', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'DCC Team', NULL, 'Axis Messenger', '', '1', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'Execution Team', NULL, 'Axis Messenger', '', '2', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'Execution Team', NULL, 'Axis Messenger', '', '2', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-09T23:30:12.75', 'axisworkflow1', 'Execution Team', NULL, 'Axis Messenger', '', '2', NULL, '2025-07-09T23:30:12.75'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Checker', NULL, 'User Access Form', '', '1', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Checker', NULL, 'User Access Form', '', '1', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Approver', NULL, 'User Access Form', '', '2', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Approver', NULL, 'User Access Form', '', '2', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Execution', NULL, 'User Access Form', '', '3', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-11T00:30:32.96', 'useraccessWorkflow1', 'User Access Execution', NULL, 'User Access Form', '', '3', NULL, '2025-07-11T00:30:32.96'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Head/DB/Middleware Team', NULL, 'Server License', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Head/DB/Middleware Team', NULL, 'Server License', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'License Advisory Team', NULL, 'Server License', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'License Advisory Team', NULL, 'Server License', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Procurement Team', NULL, 'Server License', '', '3', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Procurement Team', NULL, 'Server License', '', '3', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Infra Head/IT Architect Team', NULL, 'Server License', '', '4', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'Infra Head/IT Architect Team', NULL, 'Server License', '', '4', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'DB/Middleware/Server Team', NULL, 'Server License', '', '5', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'ServerLicenseWorkflow1', 'DB/Middleware/Server Team', NULL, 'Server License', '', '5', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Checker', NULL, 'End User License', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Checker', NULL, 'End User License', '', '1', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Approver', NULL, 'End User License', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Approver', NULL, 'End User License', '', '2', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Team', NULL, 'End User License', '', '3', NULL, '2025-07-02T22:39:28.9066667'),
      (NULL, '2025-07-02T22:39:28.9066667', 'enduserworkflow1', 'MS License Team', NULL, 'End User License', '', '3', NULL, '2025-07-02T22:39:28.9066667'),
     
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('dbitmiddlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB/IT/Middleware', NULL, 'Infra Requisition', '', '2', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('dbitmiddlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB/IT/Middleware', NULL, 'Infra Requisition', '', '2', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('cmdbgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'CMDB Team', NULL, 'Infra Requisition', '', '6', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('cmdbgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'CMDB Team', NULL, 'Infra Requisition', '', '6', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('acrosgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Acros Team', NULL, 'Infra Requisition', '', '7', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('acrosgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Acros Team', NULL, 'Infra Requisition', '', '7', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('capmgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'CAPM Team', NULL, 'Infra Requisition', '', '8', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('capmgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'CAPM Team', NULL, 'Infra Requisition', '', '8', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dcsgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DCS Team', NULL, 'Infra Requisition', '', '9', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dcsgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DCS Team', NULL, 'Infra Requisition', '', '9', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('tabgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Tab Team', NULL, 'Infra Requisition', '', '1', 'ALL', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('middlewaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Middleware Team', NULL, 'Infra Requisition', '', '10', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('eylicensegrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'EY License Team', NULL, 'Infra Requisition', '', '3', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwaregrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Team', NULL, 'Infra Requisition', '', '4', 'ADDFYI##EXPORTPDF##APPROVE##ASKQUERY##SENDBACK', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('hardwareprogrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'Hardware Provisioning Team', NULL, 'Infra Requisition', '', '5', 'ADDFYI##APPROVE##SAVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333'),
      ('dbteamgrp@hcl.com', '2025-07-04T06:19:00.9233333', 'infraworkflow1', 'DB Team', NULL, 'Infra Requisition', '', '11', 'ADDFYI##APPROVE', '2025-07-04T06:19:00.9233333');
      
/****************************************[oas].[groupapprovermaster_14thJuly2025] Data Insert Query END****************************************************/


/*********************************************************************************************************************/


update oas.Employee_Master_VOLT
set Department = 'C002:Information Technology'
where EMPLOYEE_NUMBER in (100271,100272,100273,100274,100275,100276,100277,100278,100279,100280,100281,100282,100283,100284,100285,100286,100287)


/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[GroupApproversMasterUpdateInsert]
    @selectedmemotype NVARCHAR(50),
    @selectedGroupworkflowname NVARCHAR(255),
    @currentList NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Delete existing records matching memotype and groupid
    DELETE FROM [oas].[groupapprovermaster]
    WHERE groupworkflowname = @selectedGroupworkflowname AND memotype = @selectedmemotype;
    

    -- Insert new records from JSON array
    INSERT INTO [oas].[groupapprovermaster] 
        (groupworkflowname,memotype, groupid,  sequenceid, actions, groupmail, [createdat],[updatedat], [modifiedby])
    SELECT [groupworkflowname], [memotype], [groupid],  [sequenceid], [actions],[groupmail], [createdat],[updatedat], [modifiedby]
    FROM OPENJSON(@currentList) 
    WITH (

        groupworkflowname NVARCHAR(255),
        memotype NVARCHAR(50),
        groupid NVARCHAR(255),
        sequenceid INT,
        actions NVARCHAR(255),
        groupmail NVARCHAR(255),
        createdat DATETIME2 (7),
        updatedat DATETIME2 (7),
        modifiedby NVARCHAR(255)
    );
    
    
END
GO


/*********************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER VIEW [oas].[getworkflowmasterdata] AS 

SELECT 
    gam.Id,
    cm.employeeid,
    gam.groupworkflowname,
    gam.memotype,
    gam.groupid,
    gam.sequenceid,
    COUNT(gam.groupid) AS workflowCount,
    gam.actions,
    gam.groupmail,
    gam.createdat,
    gam.updatedat,
    gam.modifiedby
FROM 
    oas.groupapprovermaster AS gam
JOIN 
    oas.checkermaster AS cm
    ON gam.groupid = cm.groupid AND gam.memotype = cm.memotype
GROUP BY 
    gam.Id,
    gam.groupworkflowname,
    gam.memotype,
    gam.groupid,
    gam.sequenceid,
    gam.actions,
    gam.groupmail,
    gam.createdat,
    gam.updatedat,
    cm.employeeid,
    gam.modifiedby


GO


/*********************************************************************************************************************/

ALTER TABLE [oas].[memotype]
ADD  [sortorder]  INT           DEFAULT ((0)) NOT NULL;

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
    [email]            VARCHAR (500) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC),
    FOREIGN KEY ([requestid]) REFERENCES [oas].[request] ([Id]) ON DELETE CASCADE
);


GO
CREATE NONCLUSTERED INDEX [idx_requestid]
    ON [oas].[groupapprovers]([requestid] ASC);


    
/*********************************************************************************************************************/



update oas.groupapprovermaster
set groupmail = 'sreenathreddi.11@gmail.com'
where groupid = 'User Access Checker'


update oas.groupapprovermaster
set groupmail = 'vijayakumar.thumula2@hcl.com'
where groupid = 'User Access Approver'



update oas.groupapprovermaster
set groupmail = 'vijayakumar.thumula2@hcl.com'
where groupid = 'User Access Execution'


/*********************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getGroupApproverRequestDetails]
    @loguser NVARCHAR(500),
    @reqid NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *  FROM [oas].[request] AS req, [oas].[getAllGroupApprovers] AS gm
    WHERE req.Id = @reqid AND (req.currentusername = gm.groupid AND gm.employeeid = @loguser)
      
END
GO





/*********************************************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [oas].[getGroupApproverRequestDetails]
    @loguser NVARCHAR(500),
    @reqid NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

                        IF EXISTS (
                            SELECT 1 
                            FROM [oas].[request] AS req 
                            JOIN [oas].[getAllGroupApprovers] AS gm 
                                ON req.currentusername = gm.groupid
                            WHERE req.Id = @reqid AND gm.employeeid = @loguser
                        )
                        BEGIN
                            -- First case logic
                            SELECT req.*, gm.* 
                            FROM [oas].[request] req 
                            JOIN [oas].[getAllGroupApprovers] gm 
                                ON req.currentusername = gm.groupid
                            WHERE req.Id = @reqid AND gm.employeeid = @loguser
                        END
                        ELSE
                        BEGIN
                            -- Second case logic
                            SELECT req.*, ga.approvarid, 
                                ga.status as groupapproverstatus, 
                                ga.groupid,
                                ga.approvarid, 
                                ga.approvardeptid,
                                ga.approvardeptname,
                                ga.approvarname,
                                ga.requestid,
                                ga.isskipped,
                                ga.completiondate,
                                ga.Grade_Code,
                                ga.domain,
                                ga.email
                            FROM [oas].[request] req, [oas].[getAllGroupApprovers] gm
                            JOIN  [oas].[groupapprovers] AS ga 
                                ON gm.groupid = ga.groupid AND ga.requestid = @reqid
                            WHERE req.Id = @reqid AND gm.employeeid = @loguser

                        END

      
END
GO


/*********************************************************************************************************************/

/*********************************************************************************************************************/







