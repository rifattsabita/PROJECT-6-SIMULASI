@echo off
title SETUP SIMULASI DATA RECOVERY - RIFAT TSABITA
echo ===========================================
echo         MEMBUAT SIMULASI DRIVE D
echo ===========================================
echo.

:: Lokasi di folder PROJECT 6 RECOVERY
set "base=C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D"

:: Membuat folder utama SimulasiDrive_D
echo Membuat folder utama SimulasiDrive_D...
mkdir "%base%" >nul 2>&1

echo Membuat struktur folder dan file...
echo.

for /l %%i in (1,1,10) do (

    echo Membuat Sesi_%%i ...
    mkdir "%base%\Sesi_%%i\Bagian_1"
    mkdir "%base%\Sesi_%%i\Bagian_2"
    mkdir "%base%\Sesi_%%i\Bagian_3"

    :: ========== BAGIAN 1 ==========
    echo PDF dummy file > "%base%\Sesi_%%i\Bagian_1\materi_%%i_B1.pdf"
    echo CSV dummy file > "%base%\Sesi_%%i\Bagian_1\rekap_%%i_B1.csv"
    echo TXT dummy file > "%base%\Sesi_%%i\Bagian_1\ringkasan_%%i_B1.txt"
    echo DOCX dummy file > "%base%\Sesi_%%i\Bagian_1\tugas_%%i_B1.docx"
    echo BAT dummy file > "%base%\Sesi_%%i\Bagian_1\skrip_%%i_B1.bat"

    :: ========== BAGIAN 2 ==========
    echo file B2-1 > "%base%\Sesi_%%i\Bagian_2\berkas_1_%%i.txt"
    echo file B2-2 > "%base%\Sesi_%%i\Bagian_2\berkas_2_%%i.csv"
    echo file B2-3 > "%base%\Sesi_%%i\Bagian_2\berkas_3_%%i.docx"
    echo file B2-4 > "%base%\Sesi_%%i\Bagian_2\berkas_4_%%i.py"
    echo file B2-5 > "%base%\Sesi_%%i\Bagian_2\berkas_5_%%i.jpg"

    :: ========== BAGIAN 3 ==========
    echo file B3-1 > "%base%\Sesi_%%i\Bagian_3\arsip_1_%%i.txt"
    echo file B3-2 > "%base%\Sesi_%%i\Bagian_3\arsip_2_%%i.ini"
    echo file B3-3 > "%base%\Sesi_%%i\Bagian_3\arsip_3_%%i.pdf"
    echo file B3-4 > "%base%\Sesi_%%i\Bagian_3\arsip_4_%%i.xml"
    echo file B3-5 > "%base%\Sesi_%%i\Bagian_3\arsip_5_%%i.csv"
    echo file B3-6 > "%base%\Sesi_%%i\Bagian_3\arsip_6_%%i.py"

    :: ========== FILE LUAR SUBFOLDER ==========
    echo database dummy file > "%base%\Sesi_%%i\basisdata_%%i.db"
    echo config dummy file > "%base%\Sesi_%%i\pengaturan_%%i.ini"
)

echo.
echo ===========================================
echo       SETUP SELESAI ! DATA DIBUAT
echo ===========================================
echo Lihat di C:\Users\Advan\OneDrive\Desktop\PROJECT 6 RECOVERY\SimulasiDrive_D
echo.
pause