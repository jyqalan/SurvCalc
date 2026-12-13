
rem Configure and build into the build folder (MinGW)
cmake -G "MinGW Makefiles" -S . -B build
IF "%1"=="" (cmake --build build) ELSE (cmake --build build --target %1)
IF ERRORLEVEL 1 exit /b 1

rem Strip the executable
strip build\SurvCalc.exe

rem make R libraries
cd R-libraries
call build.bat > build.log
cd ..


build\SurvCalc -h

