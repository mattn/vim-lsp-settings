@echo off

call "%~dp0\npm_install.cmd" tailwindcss-language-server @tailwindcss/language-server
ren tailwindcss-language-server.cmd tailwindcss-intellisense.cmd
