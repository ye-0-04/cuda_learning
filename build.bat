@echo off
setlocal
call "C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul

set OPENCV_DIR=D:\opencv\build
set OPENCV_INCLUDE=%OPENCV_DIR%\include
set OPENCV_LIB=%OPENCV_DIR%\x64\vc16\lib
set OPENCV_BIN=%OPENCV_DIR%\x64\vc16\bin

rem add OpenCV DLLs to PATH for this session
set "PATH=%OPENCV_BIN%;%PATH%"

if "%~1"=="" (
    set TARGET=greyscale_image_convertor.cu
) else (
    set TARGET=%1
)

nvcc -o "%~n1.exe" "%TARGET%" -I"%OPENCV_INCLUDE%" -L"%OPENCV_LIB%" -lopencv_world4140
if %errorlevel%==0 (
    echo BUILD OK - running...
    "%~n1.exe"
) else (
    echo BUILD FAILED
)
endlocal
