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

