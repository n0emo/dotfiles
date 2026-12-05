@echo off
{{#if dotter.packages.git}}
setlocal EnableExtensions DisableDelayedExpansion

rem Keep automatic git config --global writes out of the versioned XDG config.
set "git_home=%HOME%"
if not defined git_home set "git_home=%USERPROFILE%"
if not defined git_home exit /b 1
if not exist "%git_home%\.config\git\config" exit /b 0
if exist "%git_home%\.gitconfig" exit /b 0
rem Also preserve dangling symbolic links and junctions.
dir /a:l "%git_home%\.gitconfig" >nul 2>&1 && exit /b 0

> "%git_home%\.gitconfig" echo # Local Git settings; tools may edit this file with git config --global.
exit /b %errorlevel%
{{/if}}
exit /b 0
