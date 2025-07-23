
/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[getAllGroupApprovers] AS 

SELECT DISTINCT gm.groupid, gm.groupworkflowname,  gm.memotype, gm.sequenceid, gm.groupmail, cm.employeeid,  gm.actions, gm.createdat, gm.updatedat
            FROM [oas].[groupapprovermaster] AS gm, [oas].[checkermaster] AS cm 
            WHERE  gm.groupid = cm.groupid AND gm.memotype = cm.memotype


GO

/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

 
CREATE VIEW [oas].[getAllGroupIDs] AS 
    SELECT   DISTINCT groupid,      groupmail,  memotype,   createdat,  updatedat 
    FROM [oas].[checkermaster]

GO

/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [oas].[getworkflowmasterdata] AS 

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

/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [oas].[groupapprovedlist]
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

/*************************************************************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [oas].[groupapproverpendinglist] AS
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


/*************************************************************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
  CREATE VIEW [oas].[groupApproverQueryList] AS 
  SELECT request.*,  groupapprovers.approvarid, groupapprovers.approvarname
  FROM [oas].[request], [oas].[groupapprovers] 
  WHERE request.id = groupapprovers.requestid AND request.currentuserstatus IN (90,94) AND groupapprovers.status = 91 AND request.status = 9;
GO


/*************************************************************************************************************************************************************/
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

/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
  CREATE VIEW [oas].[myGroupApproverQueryList] AS 
  SELECT request.*,  groupapprovers.approvarid, groupapprovers.approvarname
  FROM [oas].[request], [oas].[groupapprovers] 
  WHERE request.Id = groupapprovers.requestid AND request.requesttype = 'request' AND request.status = 9 AND groupapprovers.status = 91;
GO

/******************************************************************Functions*******************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE FUNCTION [oas].[getcount]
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


/***********************************************************************Stored Procedures**************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [oas].[checkermasterMultipleInsert]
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

/*************************************************************************************************************************************************************/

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

/*************************************************************************************************************************************************************/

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


/*************************************************************************************************************************************************************/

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


/*************************************************************************************************************************************************************/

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


/*************************************************************************************************************************************************************/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[getGroupApproversByMemotype]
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

/*************************************************************************************************************************************************************/


SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[getsequenceapprovers]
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


/*************************************************************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [oas].[GroupApproversMasterMultipleInsert]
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


/*************************************************************************************************************************************************************/

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [oas].[GroupApproversMasterUpdateInsert]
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


/*************************************************************************************************************************************************************/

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


/*************************************************************************************************************************************************************/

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

/*************************************************************************************************************************************************************/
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


/*************************************************************************************************************************************************************/

/*************************************************************************************************************************************************************/