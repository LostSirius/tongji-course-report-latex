@echo off
setlocal

chcp 65001 >nul

REM Basename of thesis
set THESIS=main

REM Help, viewing and word counting do not require latexmk.
set "TARGET=%~1"
if not defined TARGET set "TARGET=all"
if /i "%TARGET%"=="help" goto :help
if /i "%TARGET%"=="wordcount" goto :wordcount
if /i "%TARGET%"=="view" goto :view
for %%T in (all pvc clean cleanall thesis) do if /i "%TARGET%"=="%%T" goto :configure
echo Unknown target. Run make.bat help to list the supported targets.
exit /b 2

:configure
set "ENGINE=%~2"
if not defined ENGINE set "ENGINE=-xelatex"
if not "%ENGINE%"=="-xelatex" if not "%ENGINE%"=="-lualatex" (
    echo Error: Choose -xelatex or -lualatex.
    exit /b 2
)

REM LaTeXmk options
REM Set EXTRA_LATEXMK_OPT=-shell-escape only when minted=true is required.
set LATEXMK_OPT=-quiet -file-line-error -halt-on-error -interaction=nonstopmode -synctex=1 -recorder %EXTRA_LATEXMK_OPT% %ENGINE%

REM LaTeXmk options for preview continuous mode
set LATEXMK_OPT_PVC=%LATEXMK_OPT% -pvc

REM Check for required programs
where latexmk >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: latexmk not found in PATH
    exit /b 1
)

REM Only validated targets reach this point.
goto :%TARGET%

:all
    call :thesis
    if ERRORLEVEL 1 (
        echo.
        echo Error! Please check the %THESIS%.log for more details...
        exit /b 1
    ) else (
        echo Finished!
    )
    goto :EOF

:thesis
    echo Building %THESIS%.pdf with %ENGINE%...
    latexmk %LATEXMK_OPT% %THESIS%.tex
    exit /b %ERRORLEVEL%

:pvc
    echo Starting preview continuous mode...
    latexmk %LATEXMK_OPT_PVC% %THESIS%
    exit /b %ERRORLEVEL%

:view
    echo Opening %THESIS%.pdf...
    if exist %THESIS%.pdf (
        start "" "%THESIS%.pdf"
    ) else (
        echo Error: %THESIS%.pdf does not exist. Build it first with 'make.bat all'
        exit /b 1
    )
    goto :EOF

:wordcount
    echo Counting words in %THESIS%.tex...
    where texcount >nul 2>&1
    if ERRORLEVEL 1 (
        echo Error: texcount not found in PATH
        exit /b 1
    )
    if not exist "%THESIS%.tex" (
        echo Error: %THESIS%.tex does not exist.
        exit /b 1
    )
    texcount -inc -total -ch-only -template="{ERRORS?INCOMPLETE - check TeXcount messages|Chinese characters in text: {WORD}?ERRORS}\n" "%THESIS%.tex"
    if errorlevel 1 exit /b 1
    texcount -inc -total -chinese -template="{ERRORS?INCOMPLETE - check TeXcount messages|Chinese characters + words in text: {WORD}?ERRORS}\n" "%THESIS%.tex"
    exit /b %ERRORLEVEL%

:clean
    echo Cleaning auxiliary files...
    latexmk -c -bibtex -silent %THESIS%.tex
    if errorlevel 1 exit /b %ERRORLEVEL%
    echo Clean complete.
    goto :EOF

:cleanall
    echo Cleaning all generated files...
    latexmk -C -bibtex -silent %THESIS%.tex
    if errorlevel 1 exit /b %ERRORLEVEL%
    if exist %THESIS%.pdf (
        echo Error: Close '%THESIS%.pdf' and run cleanall again.
        exit /b 1
    )
    echo Clean complete.
    goto :EOF

:help
    echo Available targets:
    echo   all       - Build PDF (default)
    echo   pvc       - Preview continuously
    echo   view      - Open PDF
    echo   wordcount - Estimate Han characters and mixed text size
    echo   clean     - Remove auxiliary files
    echo   cleanall  - Remove all generated files
    echo   help      - Show this help message
    echo   thesis    - Legacy alias for 'all'
    echo.
    echo Available engines (use as second parameter):
    echo   -xelatex (default)
    echo   -lualatex
    echo.
    echo Example usage:
    echo   make
    echo   make all -lualatex
    echo   make pvc
    exit /b 0
