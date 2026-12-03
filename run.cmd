@echo off
setlocal
rem Repository root entry point. Forwards to windows\run.cmd; no arguments means "update".
rem Keep this file ASCII only: cmd reads it with the OEM code page.

set "ARGS=%*"
if not defined ARGS set "ARGS=update"
call "%~dp0windows\run.cmd" %ARGS%
exit /b %ERRORLEVEL%
