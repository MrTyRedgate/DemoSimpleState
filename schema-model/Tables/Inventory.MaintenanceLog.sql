CREATE TABLE [Inventory].[MaintenanceLog]
(
[LogID] [int] NOT NULL IDENTITY(1, 1),
[FlightID] [int] NOT NULL,
[MaintenanceDate] [datetime] NULL CONSTRAINT [DF__Maintenan__Maint__32E0915F] DEFAULT (getdate()),
[Description] [nvarchar] (500) NULL,
[MaintenanceStatus] [nvarchar] (20) NULL CONSTRAINT [DF__Maintenan__Maint__33D4B598] DEFAULT ('Pending')
)
GO
ALTER TABLE [Inventory].[MaintenanceLog] ADD CONSTRAINT [PK_MaintenanceLog_LogID] PRIMARY KEY CLUSTERED ([LogID])
GO
ALTER TABLE [Inventory].[MaintenanceLog] ADD CONSTRAINT [FK_MaintenanceLog_FlightID] FOREIGN KEY ([FlightID]) REFERENCES [Inventory].[Flight] ([FlightID])
GO
