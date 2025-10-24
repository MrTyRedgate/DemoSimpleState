CREATE TABLE [Sales].[Orders]
(
[OrderID] [int] NOT NULL IDENTITY(1, 1),
[CustomerID] [int] NOT NULL,
[FlightID] [int] NOT NULL,
[OrderDate] [datetime] NULL CONSTRAINT [DF__Orders__OrderDat__37A5467C] DEFAULT (getdate()),
[Status] [nvarchar] (20) NULL CONSTRAINT [DF__Orders__Status__38996AB5] DEFAULT ('Pending'),
[TotalAmount] [decimal] (10, 2) NULL,
[TicketQuantity] [int] NULL
)
GO
ALTER TABLE [Sales].[Orders] ADD CONSTRAINT [PK_Orders_OrderID] PRIMARY KEY CLUSTERED ([OrderID])
GO
ALTER TABLE [Sales].[Orders] ADD CONSTRAINT [FK_Orders_CustomerID] FOREIGN KEY ([CustomerID]) REFERENCES [Customers].[Customer] ([CustomerID])
GO
ALTER TABLE [Sales].[Orders] ADD CONSTRAINT [FK_Orders_FlightID] FOREIGN KEY ([FlightID]) REFERENCES [Inventory].[Flight] ([FlightID])
GO
