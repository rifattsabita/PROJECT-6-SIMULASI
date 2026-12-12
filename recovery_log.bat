@echo off
title RECOVERY FULL & LOG - RIFAT TSABITA
echo ===============================================
echo               PROCESS RECOVERY DATA
echo ===============================================
echo.

:: Lokasi sumber dan tujuan di folder PROJECT 6 RECOVERY
set "sumber=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D"
set "root=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_C"

if not exist "%root%" mkdir "%root%"

:: Format tanggal dan waktu
set yr=%date:~10,4%
set mo=%date:~4,2%
set dy=%date:~7,2%
set hr=%time:~0,2%
set mn=%time:~3,2%
set hr=%hr: =0%

set "tujuan=%root%\HasilRecovery_%yr%%mo%%dy%_%hr%%mn%"
set "logfile=%root%\catatan_recovery.txt"

mkdir "%tujuan%" >nul 2>&1

echo Menyalin file dari:
echo %sumber%
echo ke:
echo %tujuan%
echo.

echo Membuat file log...
echo CATATAN RECOVERY - RIFAT TSABITA > "%logfile%"
echo Tanggal: %date%  Waktu: %time% >> "%logfile%"
echo Sumber: %sumber% >> "%logfile%"
echo Tujuan: %tujuan% >> "%logfile%"
echo ---------------------------------------- >> "%logfile%"

:: Salin seluruh isi folder dan subfolder
xcopy "%sumber%\*" "%tujuan%\" /E /H /C /I /Y >> "%logfile%"

echo ---------------------------------------- >> "%logfile%"
echo Recovery selesai >> "%logfile%"

echo.
echo ===============================================
echo            RECOVERY SELESAI !!!
echo ===============================================
echo Log File: %logfile%
echo.

pause