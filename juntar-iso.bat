@echo off
chcp 65001 >nul
title MuseOS - juntar a ISO
cd /d "%~dp0"
echo Juntando as 4 partes do MuseOS 0.1.0...
copy /b museos-leandro-0.1.0-x86_64.iso.part0+museos-leandro-0.1.0-x86_64.iso.part1+museos-leandro-0.1.0-x86_64.iso.part2+museos-leandro-0.1.0-x86_64.iso.part3 museos-leandro-0.1.0-x86_64.iso >nul
if errorlevel 1 (
  echo ERRO ao juntar. Confere se as 4 partes estao nesta mesma pasta.
  pause
  exit /b 1
)
echo Conferindo o SHA-256 (leva um pouco)...
certutil -hashfile museos-leandro-0.1.0-x86_64.iso SHA256 | findstr /i "79ee8bc7d99365f0211b8c3e7c487f18847eb36c4aab23c4625daae8e377dca1" >nul
if errorlevel 1 (
  echo ATENCAO: o hash nao bateu. Baixa as partes de novo.
  pause
  exit /b 1
)
echo.
echo PRONTO! museos-leandro-0.1.0-x86_64.iso criada e conferida.
echo Agora grava no pendrive com Rufus em modo DD ou Ventoy.
echo Boot UEFI, Secure Boot desligado, entrada padrao do driver beta.
echo Se der tela preta: reinicia e escolhe FALLBACK SEGURO.
pause
