CREATE TABLE [Customers].[CustomerFeedback]
(
[FeedbackID] [int] NOT NULL IDENTITY(1, 1),
[CustomerID] [int] NOT NULL,
[FeedbackDate] [datetime] NULL CONSTRAINT [DF__CustomerF__Feedb__2A4B4B5E] DEFAULT (getdate()),
[Rating] [int] NOT NULL,
[Comments] [nvarchar] (500) NULL
)
GO
ALTER TABLE [Customers].[CustomerFeedback] ADD CONSTRAINT [CK_CustomerFeedback_Rating] CHECK (([Rating]>=(1) AND [Rating]<=(5)))
GO
ALTER TABLE [Customers].[CustomerFeedback] ADD CONSTRAINT [PK_CustomerFeedback_FeedbackID] PRIMARY KEY CLUSTERED ([FeedbackID])
GO
ALTER TABLE [Customers].[CustomerFeedback] ADD CONSTRAINT [FK_CustomerFeedback_CustomerID] FOREIGN KEY ([CustomerID]) REFERENCES [Customers].[Customer] ([CustomerID])
GO
