@echo off

cd "%~dp0"
cd "src"

rd /q /s "bin"
rd /q /s "obj"

md "bin"
md "obj"

windres.exe -i "Resources\Library.rc" -o "obj\Library.o"
cc.exe -O3 -s -Wl,--gc-sections,--exclude-all-symbols,--wrap=memset -shared -nostdlib -e DllMain "Library.c" "obj\Library.o" -DWIN32_LEAN_AND_MEAN -lntdll -lkernel32 -luser32 -lwtsapi32 -o "bin\gamelaunchhelper.dll"