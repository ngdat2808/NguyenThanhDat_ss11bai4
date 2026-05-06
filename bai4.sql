
DROP TABLE IF EXISTS Pharmacy_Inventory;

CREATE TABLE Pharmacy_Inventory (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);


INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2025-12-01', 100),
('Paracetamol', 'B002', '2026-01-15', 200),
('Aspirin', 'B003', '2025-10-10', 150),
('Aspirin', 'B004', '2026-05-20', 300),
('Vitamin C', 'B005', '2025-09-01', 500),
('Penicillin', 'B006', '2024-12-30', 80);


CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);


EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';


EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';


EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%';


ALTER TABLE Pharmacy_Inventory 
ADD FULLTEXT idx_fulltext_drug_name (Drug_Name);

SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('para');