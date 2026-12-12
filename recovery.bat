@echo off
setlocal enabledelayedexpansion
title RECOVERY FILTER & ZIP - RIFAT TSABITA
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
mkdir "%tujuan%"

echo Folder Recovery: %tujuan%
echo.

:: Hitung jumlah file PDF dan DOCX
set count=0
for /r "%sumber%" %%f in (*.pdf *.docx) do (
    set /a count+=1
)

echo Total file ditemukan: %count%
echo.

:: Proses Recovery
set num=0
for /r "%sumber%" %%f in (*.pdf *.docx) do (
    set /a num+=1
    echo [!num!/%count%] Menyalin: %%~nxf

    :: Buat struktur folder tujuan sama dengan sumber
    set "rel=%%~dpf"
    set "rel=!rel:%sumber%=!"
    if not exist "%tujuan%!rel!" mkdir "%tujuan%!rel!"

    :: Salin file
    xcopy "%%f" "%tujuan%!rel!" >nul 2>&1

    :: Verifikasi ukuran file
    for %%A in ("%%f") do set size1=%%~zA
    for %%B in ("%tujuan%!rel!%%~nxf") do set size2=%%~zB

    if "!size1!"=="!size2!" (
        echo Verifikasi: OK
    ) else (
        echo Verifikasi: Gagal
    )
)

echo.
echo Membuat File ZIP...
set "zipfile=%root%\HasilRecovery_%yr%%mo%%dy%_%hr%%mn%.zip"
echo Membuat zip: %zipfile%

powershell -command "Compress-Archive -Path '%tujuan%\*' -DestinationPath '%zipfile%'"

echo Hasil ZIP: %zipfile%
echo.
pause