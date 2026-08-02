@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul
nvcc -o vector_add.exe vector_addition.cu
if %errorlevel%==0 (
    echo BUILD OK - running...
    vector_add.exe
) else (
    echo BUILD FAILED
)
