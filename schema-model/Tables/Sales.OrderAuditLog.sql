CREATE TABLE [Sales].[OrderAuditLog]
(
[AuditID] [int] NOT NULL IDENTITY(1, 1),
[OrderID] [int] NOT NULL,
[ChangeDate] [datetime] NULL CONSTRAINT [DF__OrderAudi__Chang__412EB0B6] DEFAULT (getdate()),
[ChangeDescription] [nvarchar] (500) NULL
)
GO
ALTER TABLE [Sales].[OrderAuditLog] ADD CONSTRAINT [PK_OrderAuditLog_AuditID] PRIMARY KEY CLUSTERED ([AuditID])
GO
ALTER TABLE [Sales].[OrderAuditLog] ADD CONSTRAINT [FK_OrderAuditLog_OrderID] FOREIGN KEY ([OrderID]) REFERENCES [Sales].[Orders] ([OrderID])
GO
