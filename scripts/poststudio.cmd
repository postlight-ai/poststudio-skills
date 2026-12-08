@echo off
rem Windows twin of the poststudio sh script beside it, whose wheel= line is the
rem release. Claude Code reaches this file through PATHEXT when .mcp.json names
rem that script, and the hooks call it from PowerShell.
setlocal
rem Python reads every file as UTF-8, not the cp1252 locale, in this process and
rem its children.
set "PYTHONUTF8=1"
if defined POSTSTUDIO_PYTHON (
  "%POSTSTUDIO_PYTHON%" -m bim_bench.bim_mcp.local %*
  exit /b
)
for /f "usebackq tokens=1* delims==" %%a in (`findstr /b "wheel=" "%~dp0poststudio"`) do set "wheel=%%b"
rem Only uv's own Python, so a missing or broken system Python never matters.
set "UV_PYTHON_PREFERENCE=only-managed"
rem Claude Desktop redirects writes under AppData\Roaming into its own folder, so
rem the Python link uv keeps there leads nowhere outside the app.
if not defined UV_PYTHON_INSTALL_DIR set "UV_PYTHON_INSTALL_DIR=%USERPROFILE%\.uv-python"
set "PATH=%PATH%;%USERPROFILE%\.local\bin"
rem stdout is the MCP channel, so the installer talks on stderr; the user's PATH
rem stays as it was.
where uvx >nul 2>nul || (
  echo poststudio  installing uv, once 1>&2
  set "UV_INSTALL_DIR=%USERPROFILE%\.local\bin"
  set "UV_NO_MODIFY_PATH=1"
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "irm https://astral.sh/uv/install.ps1 | iex" 1>&2
)
where uvx >nul 2>nul || (
  echo poststudio  could not install uv from astral.sh; check the internet and start a new session 1>&2
  exit /b 1
)
uvx --python 3.13 --from "poststudio @ %wheel%" poststudio %*
