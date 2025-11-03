-- Este código NO puede ir en un script normal del proyecto, 
-- solo en el Post-Deployment
-- Crear el login a nivel de servidor si no existe
IF NOT EXISTS (SELECT name FROM sys.server_principals WHERE name = 'AppLogin')
BEGIN
    CREATE LOGIN [AppLogin] WITH PASSWORD=N'Password123', CHECK_EXPIRATION=OFF, CHECK_POLICY=ON;
END
GO
-- Crear el usuario en la base de datos y asignarle un rol
IF NOT EXISTS (SELECT name FROM sys.database_principals WHERE name = 'AppUser')
BEGIN
    CREATE USER [AppUser] FOR LOGIN [AppLogin];
    ALTER ROLE [db_datareader] ADD MEMBER [AppUser];
END
GO