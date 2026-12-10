cmake_minimum_required(VERSION 3.21)
project(vrad LANGUAGES C CXX)

# VRAD builds two ways: 32-bit with MSVC and 64-bit with clang-cl. Both are
# supported so their output can be compared.
if(NOT WIN32)
    message(FATAL_ERROR "VRAD requires Windows.")
endif()
if(NOT CMAKE_CXX_COMPILER_ID MATCHES "MSVC|Clang")
    message(FATAL_ERROR "VRAD requires MSVC or clang-cl.")
endif()

set(SOURCE_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/src")
set(CMAKE_MSVC_RUNTIME_LIBRARY MultiThreaded)
option(VRAD_USE_VPHYSICS "Allow loading a compatible VPhysics DLL for original collision meshes" OFF)

add_library(vrad_build_options INTERFACE)
target_include_directories(vrad_build_options INTERFACE
    ${SOURCE_ROOT}/utils/common
    ${SOURCE_ROOT}/utils/vmpi
    ${SOURCE_ROOT}/public
    ${SOURCE_ROOT}/public/tier0
    ${SOURCE_ROOT}/public/tier1
)
target_compile_definitions(vrad_build_options INTERFACE
    WIN32 COMPILER_MSVC
    _DLL_EXT=".dll"
    _CRT_SECURE_NO_WARNINGS _CRT_NONSTDC_NO_WARNINGS
    PROTECTED_THINGS_DISABLE
)
target_compile_options(vrad_build_options INTERFACE /fp:fast)

# Options that only make sense on one of the two targets.
if(CMAKE_SIZEOF_VOID_P EQUAL 4)
    target_compile_definitions(vrad_build_options INTERFACE COMPILER_MSVC32)
    # SSE2 is already the default on x64, and clang-cl rejects the flag there.
    target_compile_options(vrad_build_options INTERFACE /arch:SSE2)
endif()
if(CMAKE_CXX_COMPILER_ID STREQUAL "MSVC")
    # clang-cl has no multi file compilation.
    target_compile_options(vrad_build_options INTERFACE /MP)
endif()
include(cmake/foundation.cmake)
include(cmake/math.cmake)
include(cmake/tiers.cmake)
include(cmake/textures.cmake)
include(cmake/filesystem.cmake)
include(cmake/vmpi.cmake)

add_executable(vrad
    ${SOURCE_ROOT}/utils/vrad/vrad_main.cpp
    ${SOURCE_ROOT}/utils/vrad/disp_vrad.cpp
    ${SOURCE_ROOT}/utils/vrad/imagepacker.cpp
    ${SOURCE_ROOT}/utils/vrad/incremental.cpp
    ${SOURCE_ROOT}/utils/vrad/leaf_ambient_lighting.cpp
    ${SOURCE_ROOT}/utils/vrad/lightmap.cpp
    ${SOURCE_ROOT}/utils/vrad/macro_texture.cpp
    ${SOURCE_ROOT}/utils/vrad/mpivrad.cpp
    ${SOURCE_ROOT}/utils/vrad/radial.cpp
    ${SOURCE_ROOT}/utils/vrad/samplehash.cpp
    ${SOURCE_ROOT}/utils/vrad/trace.cpp
    ${SOURCE_ROOT}/utils/vrad/vismat.cpp
    ${SOURCE_ROOT}/utils/vrad/vrad.cpp
    ${SOURCE_ROOT}/utils/vrad/vrad_dispcoll.cpp
    ${SOURCE_ROOT}/utils/vrad/vraddetailprops.cpp
    ${SOURCE_ROOT}/utils/vrad/vraddisps.cpp
    ${SOURCE_ROOT}/utils/vrad/vradstaticprops.cpp
    ${SOURCE_ROOT}/utils/common/bsplib.cpp
    ${SOURCE_ROOT}/utils/common/cmdlib.cpp
    ${SOURCE_ROOT}/utils/common/datalinker.cpp
    ${SOURCE_ROOT}/utils/common/filesystem_tools.cpp
    ${SOURCE_ROOT}/public/filesystem_init.cpp
    ${SOURCE_ROOT}/utils/common/map_shared.cpp
    ${SOURCE_ROOT}/utils/common/mpi_stats.cpp
    ${SOURCE_ROOT}/utils/common/mysqldatabase.cpp
    ${SOURCE_ROOT}/utils/common/pacifier.cpp
    ${SOURCE_ROOT}/utils/common/physdll.cpp
    ${SOURCE_ROOT}/utils/common/polylib.cpp
    ${SOURCE_ROOT}/utils/common/scriplib.cpp
    ${SOURCE_ROOT}/utils/common/threads.cpp
    ${SOURCE_ROOT}/utils/common/tools_minidump.cpp
    ${SOURCE_ROOT}/utils/common/vmpi_tools_shared.cpp
    ${SOURCE_ROOT}/public/bsptreedata.cpp
    ${SOURCE_ROOT}/public/builddisp.cpp
    ${SOURCE_ROOT}/public/chunkfile.cpp
    ${SOURCE_ROOT}/public/collisionutils.cpp
    ${SOURCE_ROOT}/public/disp_common.cpp
    ${SOURCE_ROOT}/public/disp_powerinfo.cpp
    ${SOURCE_ROOT}/public/dispcoll_common.cpp
    ${SOURCE_ROOT}/public/filesystem_helpers.cpp
    ${SOURCE_ROOT}/public/loadcmdline.cpp
    ${SOURCE_ROOT}/public/lumpfiles.cpp
    ${SOURCE_ROOT}/public/scratchpad3d.cpp
    ${SOURCE_ROOT}/public/scratchpadutils.cpp
)

target_compile_definitions(vrad PRIVATE _CONSOLE MPI VRAD $<$<BOOL:${VRAD_USE_VPHYSICS}>:VRAD_USE_VPHYSICS>)
target_link_libraries(vrad PRIVATE
    vrad_build_options vrad_raytrace vrad_math vrad_vtf vrad_bitmap
    vrad_filesystem vrad_vmpi tier2 tier1 tier0 vstdlib
    ws2_32 shell32 user32 advapi32 gdi32 comdlg32 ole32
)

include(CTest)
if(BUILD_TESTING)
    add_test(NAME vrad_help COMMAND vrad --help)
    set_tests_properties(vrad_help PROPERTIES PASS_REGULAR_EXPRESSION "usage  : vrad")
endif()


