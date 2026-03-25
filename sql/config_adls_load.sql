CREATE TABLE dbo.config_adls_load (
schema_name VARCHAR(100),
table_name VARCHAR(100)
);
GO

INSERT INTO dbo.config_adls_load (schema_name, table_name)
VALUES
('hospital_a', 'patients'),
('hospital_a', 'providers'),
('hospital_a', 'departments'),
('hospital_a', 'encounters'),
('hospital_a', 'transactions'),
('hospital_b', 'patients'),
('hospital_b', 'providers'),
('hospital_b', 'departments'),
('hospital_b', 'encounters'),
('hospital_b', 'transactions');
GO


SELECT schema_name, table_name FROM dbo.config_adls_load;
GO