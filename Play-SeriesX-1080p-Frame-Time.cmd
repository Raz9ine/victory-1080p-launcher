@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem Edit these three paths if your existing files are elsewhere.
set "candidate=%~dp0victory-1080p-frame-time.exe"
set "game_folder=%~dp0Game"
set "dlss_folder=%LOCALAPPDATA%\VIctory\nvidia-sdk\Streamline\bin\x64"

set "game_exe=%game_folder%\game_scarlett_master.exe"
set "menu_file=%~dp0victory-settings-1080p-frame-time.txt"
set "drain_setting=--set VICTORY_SCOPED_DRAINS=1"
set "timing_setting="
if /i "%~1"=="--timings" set "timing_setting=--set VICTORY_SAMPLE_CARD_PASSES=1"
set "check_flag="
if /i "%~1"=="--check" set "check_flag=--help"

if not exist "%candidate%" (
    echo The VIctory Frame-Time executable is missing at "%candidate%".
    goto :failed
)
if not exist "%game_exe%" (
    echo Game executable missing at "%game_exe%".
    goto :failed
)
if not exist "%dlss_folder%\sl.interposer.dll" (
    echo DLSS runtime missing at "%dlss_folder%".
    goto :failed
)

pushd "%game_folder%" || goto :failed
set "VICTORY_LOG=info"
set "VICTORY_STREAMLINE_DIR=%dlss_folder%"
"%candidate%" play "%game_exe%" --res 1080 --dlss match-1440p-balanced --framegen 2 --fps 30 ^
    --set "VICTORY_MENU_FILE=%menu_file%" ^
    --set "VICTORY_CONSOLE_HOST=1" ^
    --set "VICTORY_MNK=1" ^
    --set "VICTORY_FULLSCREEN=1" ^
    --set "VICTORY_TEXTURE_POOL=1" ^
    --set "VICTORY_TEXTURE_ROOM_PERCENT=80" ^
    --set "VICTORY_CARD_ROOM_FOR_TARGETS_MB=1024" ^
    --set "VICTORY_TEXSPK_PASS_MS=8" ^
    --set "VICTORY_PASSES_HOT=1" ^
    --set "VICTORY_HELPER_PRIORITY=1" ^
    --set "VICTORY_PORT_CONSTANTS=0" ^
    --set "VICTORY_SLOT_EVICT=1" ^
    --set "VICTORY_SLOT_EVICT_PERCENT=78" ^
    --set "VICTORY_SLOT_EVICT_LOW_PERCENT=70" ^
    --set "VICTORY_SLOT_EVICT_MB=256" ^
    --set "VICTORY_ALLOCATOR_TRIM=1" ^
    --set "VICTORY_BUDGET_PACK=1" ^
    --set "VICTORY_POOL_GATE=1" ^
    --set "VICTORY_AMBIENT=0.8" ^
    --set "VICTORY_AMBIENT_LEAST=0.08" ^
    --set "VICTORY_AMBIENT_SHADE=0.5,0.4" ^
    --set "VICTORY_AMBIENT_AIR=1.5" ^
    --set "VICTORY_AMBIENT_SPECULAR=1" ^
    --set "VICTORY_AMBIENT_SPECULAR_ALPHA=bound:1.0" ^
    --set "VICTORY_AMBIENT_SPECULAR_NO_DEPTH=1.0" ^
    --set "VICTORY_ACTIVATE_RAYS=1" ^
    --set "VICTORY_LEAVE_OUT=731a39171b568298" ^
    --set "VICTORY_FENCE_PRECISE=1" ^
    --set "VICTORY_PLACED_ORDER=1" %drain_setting% %timing_setting% %check_flag%
set "result=%ERRORLEVEL%"
popd
if not "%result%"=="0" if not defined check_flag pause
exit /b %result%

:failed
if not defined check_flag pause
exit /b 1

