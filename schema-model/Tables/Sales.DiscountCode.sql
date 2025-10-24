CREATE TABLE [Sales].[DiscountCode]
(
[DiscountID] [int] NOT NULL IDENTITY(1, 1),
[Code] [nvarchar] (20) NOT NULL,
[DiscountPercentage] [decimal] (4, 2) NOT NULL,
[ExpiryDate] [datetime] NULL
)
GO
ALTER TABLE [Sales].[DiscountCode] ADD CONSTRAINT [CK_DiscountCode_Percentage] CHECK (([DiscountPercentage]>=(0) AND [DiscountPercentage]<=(100)))
GO
ALTER TABLE [Sales].[DiscountCode] ADD CONSTRAINT [PK_DiscountCode_DiscountID] PRIMARY KEY CLUSTERED ([DiscountID])
GO
ALTER TABLE [Sales].[DiscountCode] ADD CONSTRAINT [UQ_DiscountCode_Code] UNIQUE NONCLUSTERED ([Code])
GO
