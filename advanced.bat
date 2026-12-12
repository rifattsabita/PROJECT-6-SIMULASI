@echo off
setlocal enabledelayedexpansion
title ADVANCED BACKUP - RIFAT TSABITA

:: Direktori backup tujuan di folder PROJECT 6 RECOVERY
set "BACKUP_DIR=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\Arsip_Backup"
set "LOG_FILE=%BACKUP_DIR%\riwayat_backup.txt"

:: Konfigurasi notifikasi email (opsional)
set "SMTP_SERVER=smtp.gmail.com"
set "SMTP_PORT=587"
set "EMAIL_FROM=rifattsabita@gmail.com"
set "EMAIL_TO=rifattsabita@gmail.com"
set "EMAIL_USER=rifattsabita@gmail.com"
set "EMAIL_PASS=GANTI_APP_PASSWORD_KAMU"

:: Pilihan folder backup (Selective Backup)
echo Pilih folder sesi yang akan di-backup:
echo 1. Sesi_1
echo 2. Sesi_2
echo 3. Sesi_3
echo 4. Sesi_4
echo 5. Sesi_5
echo 6. Sesi_6
echo 7. Sesi_7
echo 8. Sesi_8
echo 9. Sesi_9
echo 10. Sesi_10
set /p folderChoice=Masukkan nomor pilihan (1-10): 

if "%folderChoice%"=="1" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_1"
if "%folderChoice%"=="2" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_2"
if "%folderChoice%"=="3" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_3"
if "%folderChoice%"=="4" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_4"
if "%folderChoice%"=="5" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_5"
if "%folderChoice%"=="6" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_6"
if "%folderChoice%"=="7" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_7"
if "%folderChoice%"=="8" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_8"
if "%folderChoice%"=="9" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_9"
if "%folderChoice%"=="10" set "SOURCE=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D\Sesi_10"

if not defined SOURCE (
    echo Pilihan tidak valid.
    exit /b 1
)

:: Pengaturan interval jadwal backup
set /p INTERVAL=Masukkan interval backup (menit): 
if "%INTERVAL%"=="" set INTERVAL=10

if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

:backup_loop
set TIMESTAMP=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%_%TIME:~0,2%%TIME:~3,2%%TIME:~6,2%
set TIMESTAMP=%TIMESTAMP: =0%
set "CURRENT_BACKUP=%BACKUP_DIR%\cadangan_%TIMESTAMP%"

echo Memulai backup incremental...
mkdir "%CURRENT_BACKUP%"

robocopy "%SOURCE%" "%CURRENT_BACKUP%" /MIR /R:1 /W:1 /LOG:"%LOG_FILE%" /NJH /NJS

echo Backup selesai pada %DATE% %TIME% >> "%LOG_FILE%"
echo Backup selesai pada %DATE% %TIME%
echo.

:: Kirim email jika blat sudah terpasang dan dikonfigurasi
blat -to %EMAIL_TO% -subject "Backup Selesai - Rifat Tsabita" -body "Backup sudah selesai pada %DATE% %TIME%." -server %SMTP_SERVER%:%SMTP_PORT% -f %EMAIL_FROM% -u %EMAIL_USER% -pw "%EMAIL_PASS%" > temp_blat.log 2>&1
if %errorlevel%==0 (
    echo Email berhasil dikirim ke %EMAIL_TO%. >> "%LOG_FILE%"
    echo Email berhasil dikirim!
) else (
    echo Email tidak terkirim atau blat belum dikonfigurasi. >> "%LOG_FILE%"
    echo Email gagal dikirim! Error code: %errorlevel%
)
if exist temp_blat.log del temp_blat.log

set /a SECONDS=%INTERVAL%*60
echo Menunggu %INTERVAL% menit (%SECONDS% detik) sebelum backup berikutnya...
timeout /t %SECONDS% /nobreak >nul

goto backup_loop
pause