@echo off
chcp 1254 >nul
title SURPRIZ KUTUSU
color 0A
cls

echo.
echo    #############################
echo    #                           #
echo    #   SURPRIZ KUTUSU 1.0     #
echo    #                           #
echo    #############################
echo.
echo    HOSGELDIN! BU PROGRAMDA:
echo    - Bilinmeyen oyunlar
echo    - Gizli ozellikler
echo    - Rasgele surprizler
echo    - Ve daha fazlasi var!
echo.
echo    HAZIR MISIN?
pause >nul

:MAIN
cls
set /a rnd=%random%%%8+1
echo.
echo  SURPRIZ SECILIYOR: %rnd%
echo.
timeout /t 2 >nul

if %rnd% equ 1 goto SURPRISE_1
if %rnd% equ 2 goto SURPRISE_2
if %rnd% equ 3 goto SURPRISE_3
if %rnd% equ 4 goto SURPRISE_4
if %rnd% equ 5 goto SURPRISE_5
if %rnd% equ 6 goto SURPRISE_6
if %rnd% equ 7 goto SURPRISE_7
if %rnd% equ 8 goto SURPRISE_8

:SURPRISE_1
cls
echo.
echo  SURPRIZ 1: YILDIZ HARITASI
echo.
setlocal enabledelayedexpansion
for /l %%i in (1,1,100) do (
    set "line="
    for /l %%j in (1,1,50) do (
        set /a star=!random! %% 5
        if !star! equ 0 (
            set "line=!line!*"
        ) else (
            set "line=!line! "
        )
    )
    echo !line!
    timeout /t 0.1 >nul
)
echo.
echo  Uzayda kayboldun! :)
pause
goto MAIN

:SURPRISE_2
cls
echo.
echo  SURPRIZ 2: RASTGELE HIKAYE
echo.
set /a story=%random%%%5+1

if %story% equ 1 (
    echo Bir varmis, bir yokmus...
    echo Batch diyarinda bir programci varmis.
    echo Bu programci her gun yeni surprizler yaparmis.
)
if %story% equ 2 (
    echo Gizemli bir dosya buldun!
    echo Icerisinde kayip kodlar var...
    echo Acaba ne ise yariyor?
)
if %story% equ 3 (
    echo Matrix icinde kayboldun!
    echo Yesil kod yagmuru basliyor...
    echo Gercek mi, ruya mi?
)
if %story% equ 4 (
    echo Zamanda yolculuk basliyor!
    echo 1980'lere gidiyorsun...
    echo MS-DOS dunyasina hosgeldin!
)
if %story% equ 5 (
    echo Yapay zeka uyandi!
    echo Seninle konusmak istiyor...
    echo Merhaba, ben Batch-Bot!
)

echo.
pause
goto MAIN

:SURPRISE_3
cls
echo.
echo  SURPRIZ 3: SAYI FIRTINASI
echo.
set /a count=%random%%%50+20
echo  %count% tane rasgele sayi uretiliyor...
echo.
for /l %%i in (1,1,%count%) do (
    set /a num=!random! %% 1000
    set /a delay=!random! %% 3 + 1
    echo Sayi %%i: !num!
    timeout /t !delay! >nul
)
echo.
echo  Sayi firtinasi bitti!
pause
goto MAIN

:SURPRISE_4
cls
echo.
echo  SURPRIZ 4: RENKLI DANS
echo.
set /a dances=%random%%%10+5
echo  %dances% renk degisimi basliyor!
echo.
for /l %%i in (1,1,%dances%) do (
    set /a col=!random! %% 16
    set /a bg=!random! %% 16
    color !col!!bg!
    echo  Dans %%i: Renk !col! - Arkaplan !bg!
    timeout /t 1 >nul
)
color 0A
echo.
echo  Dans sona erdi!
pause
goto MAIN

:SURPRISE_5
cls
echo.
echo  SURPRIZ 5: BILMEce DUNYASI
echo.
set /a puzzle=%random%%%6+1

if %puzzle% equ 1 (
    echo BILMECe: Ben giderim, o kalir. Ben dururum, o gider. Nedir ben?
    timeout /t 5 >nul
    echo CEVAP: Saat!
)
if %puzzle% equ 2 (
    echo BILMECe: Uzerime basma, kirilirim. Acma, okuma. Ben neyim?
    timeout /t 5 >nul
    echo CEVAP: Ant!
)
if %puzzle% equ 3 (
    echo BILMECe: Bir kutu icinde, binlerce yazi. Dokununca acilir. Nedir?
    timeout /t 5 >nul
    echo CEVAP: Kitap!
)
if %puzzle% equ 4 (
    echo BILMECe: Gunduz acilir, gece kapanir. Rengarenktir, kokuludur. Nedir?
    timeout /t 5 >nul
    echo CEVAP: Cicek!
)
if %puzzle% equ 5 (
    echo BILMECe: Klavyesi var, faresi var. Ekrani var, beyni var. Nedir?
    timeout /t 5 >nul
    echo CEVAP: Bilgisayar!
)
if %puzzle% equ 6 (
    echo BILMECe: Komut alir, is yapar. Dosya calistirir, programdir. Nedir?
    timeout /t 5 >nul
    echo CEVAP: Batch!
)

echo.
pause
goto MAIN

:SURPRISE_6
cls
echo.
echo  SURPRIZ 6: ANiMASYON GOSTERISI
echo.
echo  [                    ] Basliyor...
timeout /t 1 >nul
cls
echo.
echo  [==                  ] %25%
timeout /t 1 >nul
cls
echo.
echo  [====                ] %50%
timeout /t 1 >nul
cls
echo.
echo  [========            ] %75%
timeout /t 1 >nul
cls
echo.
echo  [====================] %100%
echo.
echo  ANiMASYON TAMAMLANDI!
echo  IZLEDIGINIZ ICIN TESEKKURLER!
pause
goto MAIN

:SURPRISE_7
cls
echo.
echo  SURPRIZ 7: SIFRE OLUSTURUCU
echo.
set /a length=%random%%%10+5
echo  %length% haneli sifre olusturuluyor...
echo.
set "chars=ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$"
set "password="

for /l %%i in (1,1,%length%) do (
    set /a pos=!random! %% 66
    call set "char=%%chars:~!pos!,1%%"
    set "password=!password!!char!"
)

echo  YENI SIFREN: %password%
echo.
echo  Bu sifreyi guvenli bir yere kaydet!
pause
goto MAIN

:SURPRISE_8
cls
echo.
echo  SURPRIZ 8: MINI LABIRENT
echo.
echo  Labirente hosgeldin!
echo  Yon tuslari ile hareket et...
echo.
set "playerX=5"
set "playerY=3"
set "exitX=15"
set "exitY=8"

:MAZE_LOOP
cls
echo  LABIRENT - Cikis: [%exitX%,%exitY%]
echo.
for /l %%y in (1,1,10) do (
    set "line="
    for /l %%x in (1,1,20) do (
        if %%x equ !playerX! if %%y equ !playerY! (
            set "line=!line!@"
        ) else if %%x equ !exitX! if %%y equ !exitY! (
            set "line=!line!X"
        ) else (
            set /a wall=!random! %% 4
            if !wall! equ 0 (
                set "line=!line!#"
            ) else (
                set "line=!line!."
            )
        )
    )
    echo !line!
)

if !playerX! equ !exitX! if !playerY! equ !exitY! (
    echo.
    echo  TEBRIKLER! CIKISI BULDUN!
    pause
    goto MAIN
)

echo.
echo  W:Yukari A:Sol S:Asagi D:Sag Q:Cikis
choice /c WASDQ /n >nul

if %errorlevel% equ 1 set /a playerY-=1
if %errorlevel% equ 2 set /a playerX-=1
if %errorlevel% equ 3 set /a playerY+=1
if %errorlevel% equ 4 set /a playerX+=1
if %errorlevel% equ 5 goto MAIN

if !playerX! lss 1 set playerX=1
if !playerX! gtr 20 set playerX=20
if !playerY! lss 1 set playerY=1
if !playerY! gtr 10 set playerY=10

goto MAZE_LOOP