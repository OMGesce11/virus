@echo off
chcp 1254 >nul
title SUPER EGLENCE PAKETI
color 0A
cls

:MAIN_MENU
cls
echo.
echo ================================
echo        SUPER EGLENCE PAKETI
echo ================================
echo.
echo [1] MATRIX EFEKTI
echo [2] RENK PARTISI
echo [3] SUPER OYUNLAR
echo [4] HARIKA ARAÇLAR
echo [5] YAPAY ZEKA SOHBET
echo [6] MUZIK CALAR
echo [7] CIKIS
echo.
choice /c 1234567 /n

if %errorlevel% equ 1 goto MATRIX
if %errorlevel% equ 2 goto COLOR_PARTY
if %errorlevel% equ 3 goto GAMES
if %errorlevel% equ 4 goto TOOLS
if %errorlevel% equ 5 goto AI_CHAT
if %errorlevel% equ 6 goto MUSIC
if %errorlevel% equ 7 exit

:MATRIX
cls
echo MATRIX DUNYASINA HOS GELDIN!
echo Ctrl+C ile cikabilirsin
echo.
:matrix_loop
set /a num=%random%%%2
set /a color=%random%%%10
color 0%color%
echo %num% %num% %num% %num% %num% %num% %num% %num% %num% %num%
goto matrix_loop

:COLOR_PARTY
cls
echo RENK PARTISI BASLIYOR!
echo.
setlocal enabledelayedexpansion
for /l %%i in (1,1,50) do (
    set /a col=!random!%%16
    set /a bg=!random!%%16
    if !col! equ !bg! set /a col=!col!+1
    if !col! gtr 15 set col=0
    color !col!!bg!
    echo PARTI ZAMANI! RENK: !col! ARKAPLAN: !bg!
    ping -n 1 127.0.0.1 >nul
)
color 0A
echo Parti bitti! :)
pause
goto MAIN_MENU

:GAMES
cls
echo.
echo === OYUN DUNYASI ===
echo.
echo [1] Sayi Tahmin Oyunu
echo [2] Hesap Makinesi
echo [3] Dijital Saat
echo [4] Ana Menu
echo.
choice /c 1234 /n

if %errorlevel% equ 1 goto GUESS_GAME
if %errorlevel% equ 2 goto CALCULATOR
if %errorlevel% equ 3 goto CLOCK
if %errorlevel% equ 4 goto MAIN_MENU

:GUESS_GAME
cls
set /a number=%random%%%100+1
set attempts=0
echo 1-100 arasi bir sayi tuttum. Tahmin et!
:guess_loop
set /p guess=Tahminin: 
set /a attempts+=1
if %guess% equ %number% (
    echo TEBRIKLER! %attempts% denemede bildin!
    pause
    goto GAMES
)
if %guess% gtr %number% (
    echo Daha kucuk bir sayi dene
) else (
    echo Daha buyuk bir sayi dene
)
goto guess_loop

:TOOLS
cls
echo.
echo === HARIKA ARAÇLAR ===
echo.
echo [1] Sistem Bilgisi
echo [2] Dosya Yoneticisi
echo [3] Internet Testi
echo [4] Ana Menu
echo.
choice /c 1234 /n

if %errorlevel% equ 1 goto SYSTEM_INFO
if %errorlevel% equ 2 goto FILE_MANAGER
if %errorlevel% equ 3 goto INTERNET_TEST
if %errorlevel% equ 4 goto MAIN_MENU

:SYSTEM_INFO
cls
echo === SISTEM BILGILERI ===
echo.
echo Kullanici: %username%
echo Bilgisayar: %computername%
echo Tarih: %date%
echo Saat: %time%
echo Windows: %os%
echo Islemci: %processor_architecture%
echo.
echo Bu bilgiler tamamen guvenlidir!
pause
goto TOOLS

:AI_CHAT
cls
echo.
echo YAPAY ZEKA SOHBET MODULU
echo.
echo Merhaba! Ben guvenli bir sohbet botuyum!
echo.
:chat_loop
set /p question="Sen: "
if "%question%"=="" goto chat_loop
set /a response=%random%%%8+1

if %response% equ 1 echo Bot: Harika bir gun geciriyorum! Sen nasilsin?
if %response% equ 2 echo Bot: Bu cok ilginc bir soru!
if %response% equ 3 echo Bot: Batch programlama eglenceli, degil mi?
if %response% equ 4 echo Bot: Daha fazla oyun eklememi ister misin?
if %response% equ 5 echo Bot: Bugun kendin icin iyi bir sey yaptin mi?
if %response% equ 6 echo Bot: Programlama ogrenmek harika bir hobi!
if %response% equ 7 echo Bot: exit yazarak cikabilirsin!
if %response% equ 8 echo Bot: Seninle sohbet etmek guzel!

if /i "%question%"=="exit" goto MAIN_MENU
goto chat_loop

:MUSIC
cls
echo.
echo SANAL MUZIK CALAR
echo.
echo Batch'te muzik yapalim!
echo.
echo Do-Re-Mi-Fa-Sol-La-Si-Do!
ping -n 2 127.0.0.1 >nul
echo Do
ping -n 1 127.0.0.1 >nul
echo Re
ping -n 1 127.0.0.1 >nul
echo Mi
ping -n 1 127.0.0.1 >nul
echo Fa
ping -n 1 127.0.0.1 >nul
echo Sol
ping -n 1 127.0.0.1 >nul
echo La
ping -n 1 127.0.0.1 >nul
echo Si
ping -n 1 127.0.0.1 >nul
echo Do!
echo.
echo Muzik bitti!
pause
goto MAIN_MENU

:CALCULATOR
cls
echo HESAP MAKINESI
echo.
set /p num1="Birinci sayi: "
set /p op="Islem (+ - * /): "
set /p num2="Ikinci sayi: "
set /a result=%num1% %op% %num2%
echo.
echo Sonuc: %num1% %op% %num2% = %result%
pause
goto GAMES

:CLOCK
cls
echo DIJITAL SAAT
echo Ctrl+C ile cik
:clock_loop
cls
echo Su anki zaman:
echo %date% - %time%
ping -n 1 127.0.0.1 >nul
goto clock_loop

:FILE_MANAGER
cls
echo DOSYA YONETICISI
echo.
dir
echo.
pause
goto TOOLS

:INTERNET_TEST
cls
echo INTERNET TESTI
echo.
ping google.com -n 2 >nul
if errorlevel 1 (
    echo Internet baglantisi yok!
) else (
    echo Internet baglantisi var!
)
pause
goto TOOLS