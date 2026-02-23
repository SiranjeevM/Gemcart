INSERT INTO [User] (Name, Email, PasswordHash, Role)
VALUES
('Admin User', 'admin@gemcart.com', 'hashedpassword1', 'ADMIN'),
('John Doe', 'john@gemcart.com', 'hashedpassword2', 'USER');

INSERT INTO Item 
(Sku, Name, ItemType, Karat, PurityFactor, WeightGrams, 
 MakingChargeType, MakingChargeValue, TaxRate, StockQty)
VALUES
('RING22K01', '22K Gold Ring', 'Ring', 22, 0.9167, 10.50, 'Percentage', 8.00, 3.00, 50),

('CHAIN18K01', '18K Gold Chain', 'Chain', 18, 0.7500, 25.00, 'Percentage', 10.00, 3.00, 30),

('BRACE24K01', '24K Gold Bracelet', 'Bracelet', 24, 0.9999, 15.00, 'Fixed', 2500.00, 3.00, 20);


INSERT INTO PriceSnapshot
(ItemId, ComputedPrice, SpotPriceUsed, ComputedAt)
VALUES
(1, 62000.00, 6000.00, GETUTCDATE()),
(2, 115000.00, 6000.00, GETUTCDATE()),
(3, 95000.00, 6000.00, GETUTCDATE());


INSERT INTO Cart (UserId, Status)
VALUES
(2, 'ACTIVE');


INSERT INTO CartLine
(CartId, ItemId, PriceSnapshotId, Quantity, UnitPrice)
VALUES
(1, 1, 1, 2, 62000.00),
(1, 2, 2, 1, 115000.00);


INSERT INTO [Order]
(UserId, Status, TotalAmount, PlacedAt)
VALUES
(2, 'PLACED', 239000.00, GETUTCDATE());


INSERT INTO OrderLine
(OrderId, ItemId, Quantity, UnitPrice, LineTotal)
VALUES
(1, 1, 2, 62000.00, 124000.00),
(1, 2, 1, 115000.00, 115000.00);


INSERT INTO Certificate
(ItemId, FilePath, UploadedAt)
VALUES
(1, '/certificates/ring22k_cert.pdf', GETUTCDATE()),
(2, '/certificates/chain18k_cert.pdf', GETUTCDATE());


DELETE FROM OrderLine;
DELETE FROM [Order];
DELETE FROM CartLine;
DELETE FROM Cart;
DELETE FROM PriceSnapshot;
DELETE FROM Certificate;
DELETE FROM Item;
DELETE FROM [User];


SELECT * FROM OrderLine;
SELECT * FROM [Order];
SELECT * FROM CartLine;
SELECT * FROM Cart;
SELECT * FROM PriceSnapshot;
SELECT * FROM Certificate;
SELECT * FROM Item;
SELECT * FROM [User];

DROP DATABASE GemCartDB;


USE master;
GO

ALTER DATABASE GemCartDB 
SET SINGLE_USER 
WITH ROLLBACK IMMEDIATE;
GO

DROP DATABASE GemCartDB;
GO
