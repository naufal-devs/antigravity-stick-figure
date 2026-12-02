@echo off
setlocal EnableDelayedExpansion

set "GB="
for %%P in (
  "%ProgramFiles%\Git\bin\bash.exe"
  "%ProgramFiles(x86)%\Git\bin\bash.exe"
  "%LOCALAPPDATA%\Programs\Git\bin\bash.exe"
) do (
  if not defined GB if exist %%P set "GB=%%~P"
)

if not defined GB (
  for /f "delims=" %%G in ('where git 2^>nul') do (
    if not defined GB (
      for %%D in ("%%~dpG..") do (
        if exist "%%~fD\bin\bash.exe" set "GB=%%~fD\bin\bash.exe"
      )
    )
  )
)

if not defined GB (
  echo Git Bash tidak ditemukan. Pasang Git for Windows dari https://git-scm.com/download/win
  exit /b 1
)

"%GB%" "%~dp0make.sh" %*
endlocal
