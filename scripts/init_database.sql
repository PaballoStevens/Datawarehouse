
/*What does it do?

First, it checks whether a database named DataWarehouse already exists.
- IF EXISTS: Checks whether the database exists.
- sys.databases: SQL Server's system catalog containing information about databases.
- SELECT 1: Checks for a matching record without retrieving unnecessary database details.
- BEGIN ... END: Executes the SQL statements if the database exists.
- SINGLE_USER: Restricts the database to one connection.
- ROLLBACK IMMEDIATE: Disconnects other users and rolls back their unfinished transactions.
- DROP DATABASE: Completely deletes the database.
- GO: Separates SQL Server batches.
Example:

If DataWarehouse already exists, SQL Server deletes it before proceeding.

Warning
 This permanently deletes the database and all its tables, records and other objects. Do not run this against a database containing data you need.
 */

 --- Drop and recreate the 'DataWarehouse' database
IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

Use DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
