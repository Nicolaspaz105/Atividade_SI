@echo off
chcp 65001
color 0a

:inicio
cls
set /a numero=(%random% %% 5) + 1
set /p nome=Digite seu nome: 

:jogo
cls
echo  ╔═════════════════════════════════════════════╗
echo  ║┌───────────────────────────────────────────┐║
echo  ║│ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~  │║
echo  ║│ ··BEM VINDO %nome% AO JOKENPÔ ULTIMATE··  │║
echo  ║│ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~  │║
echo  ║│ · OPÇÕES                                  │║
echo  ║│     [1] PEDRA                             │║
echo  ║│     [2] PAPEL                             │║
echo  ║│     [3] TESOURA                           │║
echo  ║│     [4] LAGARTO                           │║
echo  ║│     [5] SPOK                              │║
echo  ║│     [R] REGRAS                            │║
echo  ║│     [E] ENCERRAR PROGAMA                  │║
echo  ║└───────────────────────────────────────────┘║
echo  ╚═════════════════════════════════════════════╝
set /p palpite=Digite seu palpite ou Opcao: 

if /i "%palpite%"=="R" (goto:listar)
if /i "%palpite%"=="E" exit

::=========================================================================
if "%palpite%"=="%numero%" (goto:empate)


if "%palpite%"=="1" if "%numero%"=="3" echo Pedra quebra Tesoura & (goto:venceu)
if "%palpite%"=="1" if "%numero%"=="4" echo Pedra esmaga Lagarto & (goto:venceu)

if "%palpite%"=="2" if "%numero%"=="1" echo Papel cobre Pedra & (goto:venceu)
if "%palpite%"=="2" if "%numero%"=="5" echo Papel refuta Spock & (goto:venceu)

if "%palpite%"=="3" if "%numero%"=="2" echo Tesoura corta Papel & (goto:venceu)
if "%palpite%"=="3" if "%numero%"=="4" echo Tesoura decapita Lagarto & (goto:venceu)

if "%palpite%"=="4" if "%numero%"=="2" echo Lagarto come Papel & (goto:venceu)
if "%palpite%"=="4" if "%numero%"=="5" echo Lagarto envenena Spock & (goto:venceu)

if "%palpite%"=="5" if "%numero%"=="3" echo Spock quebra Tesoura & (goto:venceu)
if "%palpite%"=="5" if "%numero%"=="1" echo Spock vaporiza Pedra & (goto:venceu)

(goto:perdeu)

::=========================================================================

:venceu
echo.
echo =======================================
echo     PARABENS %nome%! VOCE VENCEU!
echo =======================================
echo Computador escolheu: %numero%
pause
(goto:inicio)

:perdeu
echo.
echo =======================================
echo     QUE PENA %nome%! VOCE PERDEU!
echo =======================================
echo Computador escolheu: %numero%
pause
(goto:inicio)

:empate
echo.
echo =======================================
echo     EMPATE!
echo =======================================
echo Computador escolheu: %numero%
pause
(goto:inicio)

::=========================================================================

:listar
echo PEDRA:
echo Empata com pedra; ganha de tesoura e largarto; perde de papel de spock; 
echo.
echo PAPEL:
echo Empata com papel; ganha da pedra e spock; perde de tesoura e largarto;
echo.
echo TESOURA:
echo Empata com tesoura; ganha do largarto e papel; perda de pedra e spock;
echo.
echo LARGARTO:
echo Empata com largarto; ganha do papel e spock; perde da pedra e tesoura;
echo.
echo SPOCK:
echo Empara com spock; ganha da pedra e tesoura; perde do largarto e papel;
pause
(goto:inicio)