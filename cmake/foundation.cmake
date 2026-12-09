# VRAD statically links the Source SDK foundation. Every consuming translation
# unit uses the same import declarations and CRT allocation paths.
set(_foundation_src "${CMAKE_CURRENT_LIST_DIR}/../src")
target_compile_definitions(vrad_build_options INTERFACE
    STATIC_TIER0 STATIC_VSTDLIB NO_MALLOC_OVERRIDE VRAD_NO_TELEMETRY VRAD_NO_ETW
)

add_library(tier0 STATIC
    ${_foundation_src}/tier0/assert_dialog.cpp
    ${_foundation_src}/tier0/commandline.cpp
    ${_foundation_src}/tier0/cpu.cpp
    ${_foundation_src}/tier0/cputopology.cpp
    ${_foundation_src}/tier0/dbg.cpp
    ${_foundation_src}/tier0/dynfunction.cpp
    ${_foundation_src}/tier0/fasttimer.cpp
    ${_foundation_src}/tier0/logging.cpp
    ${_foundation_src}/tier0/mem.cpp
    ${_foundation_src}/tier0/minidump.cpp
    ${_foundation_src}/tier0/platform.cpp
    ${_foundation_src}/tier0/platform_independent.cpp
    ${_foundation_src}/tier0/pme.cpp
    ${_foundation_src}/tier0/pmelib.cpp
    ${_foundation_src}/tier0/stacktools.cpp
    ${_foundation_src}/tier0/thread.cpp
    ${_foundation_src}/tier0/threadtools.cpp
    ${_foundation_src}/tier0/tier0_strtools.cpp
    ${_foundation_src}/tier0/tslist.cpp
    ${_foundation_src}/tier0/vcrmode.cpp
    ${_foundation_src}/tier0/vprof.cpp
)
target_link_libraries(tier0 PUBLIC vrad_build_options PRIVATE ws2_32 advapi32 user32 winmm)
target_compile_options(tier0 PRIVATE /EHa)

add_library(vstdlib STATIC
    ${_foundation_src}/vstdlib/cvar.cpp
    ${_foundation_src}/vstdlib/jobthread.cpp
    ${_foundation_src}/vstdlib/keyvaluessystem.cpp
    ${_foundation_src}/vstdlib/processutils.cpp
    ${_foundation_src}/vstdlib/random.cpp
)
target_link_libraries(vstdlib PUBLIC vrad_build_options tier0 PRIVATE tier1)
unset(_foundation_src)
