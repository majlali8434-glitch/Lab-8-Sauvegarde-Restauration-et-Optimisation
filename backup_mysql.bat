@echo off
set DB_USER=root
set DB_PASS=mot_de_passe
set DB_NAME=shop_db
set BACKUP_DIR=C:\backups\mysql
set DATE=%date:~6,4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%
set DATE=%DATE: =0%

"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe" -u %DB_USER% -p%DB_PASS% --single-transaction %DB_NAME% > "%BACKUP_DIR%\%DB_NAME%_%DATE%.sql"

if %errorlevel% equ 0 (
    echo Sauvegarde reussie : %BACKUP_DIR%\%DB_NAME%_%DATE%.sql
) else (
    echo Echec de la sauvegarde
)
pause
