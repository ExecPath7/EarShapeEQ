@echo off
rem Makes out\EarShapeEQ.zip: the file to attach to a GitHub Release.
rem Keep the name EarShapeEQ.zip. The README's Download link always points to
rem releases/latest/download/EarShapeEQ.zip, so it only works with that exact name.
setlocal
cd /d "%~dp0"
if not exist "src\Program.cs" (echo Run this from the EarShape EQ folder.& exit /b 1)

rem Check that it builds before packing it up.
call build.cmd || (echo Build failed, no zip made.& exit /b 1)

set "STAGE=out\release\EarShape EQ"
if exist out\release rmdir /s /q out\release
if exist out\EarShapeEQ.zip del /q out\EarShapeEQ.zip
mkdir "%STAGE%"

rem Only what a user needs: the installer, the source it builds from, the font, the icon and the papers.
xcopy /y /q /i /e src "%STAGE%\src" >nul
xcopy /y /q /i /e fonts "%STAGE%\fonts" >nul
for %%f in ("Install EarShape EQ.cmd" EarShapeEQ.ico INSTALL.md README.txt LICENSE.txt PRIVACY.txt SECURITY.md THIRD-PARTY-NOTICES.txt) do copy /y %%f "%STAGE%\" >nul

powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path 'out\release\EarShape EQ' -DestinationPath 'out\EarShapeEQ.zip' -Force"
if errorlevel 1 (echo Could not make the zip.& exit /b 1)
rmdir /s /q out\release

echo.
echo Made out\EarShapeEQ.zip
echo Attach it to the GitHub Release (drag it into "Attach binaries") without renaming it.
