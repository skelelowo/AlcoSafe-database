CREATE DATABASE AlcoSafe;
GO

USE AlcoSafe;
GO

CREATE TABLE user_
(
  id_user  int           NOT NULL IDENTITY(1,1),
  email    nvarchar(100) NOT NULL,
  password varchar(100)  NOT NULL,
  CONSTRAINT PK_user PRIMARY KEY (id_user)
)
GO

ALTER TABLE user_
  ADD CONSTRAINT UQ_email UNIQUE (email)
GO

CREATE TABLE drink_type
(
  id_drink_type int           NOT NULL IDENTITY(1,1),
  name          nvarchar(50)  NOT NULL,
  description   nvarchar(200),
  CONSTRAINT PK_drink_type PRIMARY KEY (id_drink_type)
)
GO

CREATE TABLE drink
(
  id_drink      int          NOT NULL IDENTITY(1,1),
  name          nvarchar(50) NOT NULL,
  alcohol_level float        NOT NULL,
  id_drink_type int          NOT NULL,
  CONSTRAINT PK_drink PRIMARY KEY (id_drink)
)
GO

CREATE TABLE consumption_session
(
  id_consumption_session int      NOT NULL IDENTITY(1,1),
  start_time             datetime,
  end_time               datetime,
  id_user                int      NOT NULL,
  CONSTRAINT PK_consumption_session PRIMARY KEY (id_consumption_session)
)
GO

CREATE TABLE consumption_record
(
  id_consumption_record  int   NOT NULL IDENTITY(1,1),
  quantity               float DEFAULT 1,
  date_time              datetime DEFAULT GETDATE(),
  estimated_bac          float,
  id_consumption_session int   NOT NULL,
  id_drink               int   NOT NULL,
  CONSTRAINT PK_consumption_record PRIMARY KEY (id_consumption_record)
)
GO

CREATE TABLE alert
(
  id_alert              int           NOT NULL IDENTITY(1,1),
  message               nvarchar(200),
  risk_level            varchar(50)  ,
  date_time             datetime      DEFAULT GETDATE(),
  id_consumption_record int           NOT NULL,
  CONSTRAINT PK_alert PRIMARY KEY (id_alert)
)
GO

CREATE TABLE consumption_log
(
  id_consumption_log int          NOT NULL IDENTITY(1,1),
  date               date         DEFAULT CAST(GETDATE() AS DATE),
  observation        nvarchar(50),
  id_user            int          NOT NULL,
  CONSTRAINT PK_consumption_log PRIMARY KEY (id_consumption_log)
)
GO

CREATE TABLE consumption_detail
(
  id_consumption_detail int  NOT NULL IDENTITY(1,1),
  quantity              int  DEFAULT 1,
  consumption_time      datetime,
  id_consumption_log    int  NOT NULL,
  id_drink              int  NOT NULL,
  CONSTRAINT PK_consumption_detail PRIMARY KEY (id_consumption_detail)
)
GO

CREATE TABLE consumption_goal
(
  id_consumption_goal int           NOT NULL IDENTITY(1,1),
  description         nvarchar(200),
  start_date          date          DEFAULT CAST(GETDATE() AS DATE),
  end_date            date         ,
  status              varchar(50)   DEFAULT 'active',
  id_user             int           NOT NULL,
  CONSTRAINT PK_consumption_goal PRIMARY KEY (id_consumption_goal)
)
GO

CREATE TABLE emotional_state
(
  id_emotional_state     int           NOT NULL IDENTITY(1,1),
  name                   nvarchar(50) ,
  description            nvarchar(100),
  moment                 varchar(50)  ,
  id_consumption_session int           NOT NULL,
  CONSTRAINT PK_emotional_state PRIMARY KEY (id_emotional_state)
)
GO

CREATE TABLE profile
(
  id_profile int           NOT NULL IDENTITY(1,1),
  name       nvarchar(100) NOT NULL,
  last_name  nvarchar(100) NOT NULL,
  birth_date date          NOT NULL,
  weight     float         NOT NULL,
  height     float         NOT NULL,
  gender     varchar(50)   NOT NULL,
  id_user    int           NOT NULL,
  CONSTRAINT PK_profile PRIMARY KEY (id_profile)
)
GO

CREATE TABLE recommendation
(
  id_recommendation int           NOT NULL IDENTITY(1,1),
  message           nvarchar(200),
  date              date          DEFAULT CAST(GETDATE() AS DATE),
  id_user           int           NOT NULL,
  CONSTRAINT PK_recommendation PRIMARY KEY (id_recommendation)
)
GO

ALTER TABLE drink
  ADD CONSTRAINT FK_drink_type_TO_drink
    FOREIGN KEY (id_drink_type)
    REFERENCES drink_type (id_drink_type)
GO

ALTER TABLE consumption_session
  ADD CONSTRAINT FK_user_TO_consumption_session
    FOREIGN KEY (id_user)
    REFERENCES user_ (id_user)
GO

ALTER TABLE consumption_record
  ADD CONSTRAINT FK_consumption_session_TO_consumption_record
    FOREIGN KEY (id_consumption_session)
    REFERENCES consumption_session (id_consumption_session)
GO

ALTER TABLE alert
  ADD CONSTRAINT FK_consumption_record_TO_alert
    FOREIGN KEY (id_consumption_record)
    REFERENCES consumption_record (id_consumption_record)
GO

ALTER TABLE emotional_state
  ADD CONSTRAINT FK_consumption_session_TO_emotional_state
    FOREIGN KEY (id_consumption_session)
    REFERENCES consumption_session (id_consumption_session)
GO

ALTER TABLE recommendation
  ADD CONSTRAINT FK_user_TO_recommendation
    FOREIGN KEY (id_user)
    REFERENCES user_ (id_user)
GO

ALTER TABLE consumption_goal
  ADD CONSTRAINT FK_user_TO_consumption_goal
    FOREIGN KEY (id_user)
    REFERENCES user_ (id_user)
GO

ALTER TABLE profile
  ADD CONSTRAINT FK_user_TO_profile
    FOREIGN KEY (id_user)
    REFERENCES user_ (id_user)
GO

ALTER TABLE consumption_log
  ADD CONSTRAINT FK_user_TO_consumption_log
    FOREIGN KEY (id_user)
    REFERENCES user_ (id_user)
GO

ALTER TABLE consumption_detail
  ADD CONSTRAINT FK_consumption_log_TO_consumption_detail
    FOREIGN KEY (id_consumption_log)
    REFERENCES consumption_log (id_consumption_log)
GO

ALTER TABLE consumption_detail
  ADD CONSTRAINT FK_drink_TO_consumption_detail
    FOREIGN KEY (id_drink)
    REFERENCES drink (id_drink)
GO

ALTER TABLE consumption_record
  ADD CONSTRAINT FK_drink_TO_consumption_record
    FOREIGN KEY (id_drink)
    REFERENCES drink (id_drink)
GO