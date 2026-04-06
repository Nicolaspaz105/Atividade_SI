::criar um jogo ode o objeto é acertar um número sorteado
::se tem 5 tentativas
::usa gtr, lss, número randomico, condicionais, et...
::quando algum jogador acertar o número o nome e o número acertado devem aparecer em uma lista 
@echo off 
chcp 65001
color 0a
cls

:inicio
set /a cont=5
set /a number=(%random% %%50) +1
set /p nome=Digite seu nome de jogador: 

:main
cls
echo.
echo ===========================
echo     Bem vindo %nome% ao
echo     adivinhe o número
echo        %number%
echo ===========================
echo     chances: %cont%
echo ===========================
echo [P] Pontuação de Vencedores
echo [E] Encerrar Programa
echo ===========================
echo.
set /p op=Digite seu Palpite: 
if /i %op% == p (goto:pontos)
if /i %op% == e (exit)


if %op% == %number% (goto:win)

set /a cont=%cont% -1

if %op% lss %number% (goto:menor)

if %op% gtr %number% (goto:maior) else (
    echo. 
    echo ================================
    echo.
    echo        OPÇÃO INVÁLIDA
    echo.
    echo =================================
    goto:inicio
)

:pontos
cls
echo.
echo ============================
echo       Lista de Pontos 
echo        dos Vencedores
type numeros.txt
echo ============================
set /p opt=Deseja voltar ao início? [S/N]
if /i %opt% == s (goto:main) else (exit)

:win
cls
echo.
echo =====================================
echo              Parabéns!!!
echo          Você acertou o número
echo ------número sorteado:%number%------
echo Tentativas: %cont%   Nome: %nome% >> numeros.txt
echo =====================================
pause
set /p opt=Deseja continuar jogando?[S/N]
if /i %opt% == s (goto:inicio) else ( goto:inicio )

:menor 
cls
echo.
echo ==========================================
echo.
echo         Chances restantes: %cont%
echo  O Palpite é menor que o número sorteado
echo             Palpite: %op%
if %cont% == 0 (goto:loss)
echo.
echo ==========================================
pause
goto:main

:maior
cls
echo.
echo ==========================================
echo.
echo         Chances restantes: %cont%
echo  O Palpite é maior que o número sorteado
echo              Palpite: %op%
if %cont% == 0 (goto:loss)
echo.
echo ==========================================
pause
goto:main

:loss
cls
echo ==========================================
echo.
echo           Acabou suas Chances
echo. 
echo ==========================================
set /p opt=Deseja continuar jogando?[S/N]
set /a cont=5
if /i %opt% == s (goto:inicio) else (exit)
