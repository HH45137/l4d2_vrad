# Build the zlib API used by VMPI's distributed filesystem from pinned upstream source.
add_library(vrad_zlib STATIC
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/adler32.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/compress.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/crc32.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/deflate.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/gzclose.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/gzlib.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/gzread.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/gzwrite.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/infback.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/inffast.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/inflate.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/inftrees.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/trees.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/uncompr.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib/zutil.c"
)
target_include_directories(vrad_zlib PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/zlib")
set_property(TARGET vrad_zlib PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded")

# VMPI network transport and distributed-work implementations used by vrad.
# Filesystem initialization and filesystem_tools remain owned by the executable.
add_library(vrad_vmpi STATIC
    "${SOURCE_ROOT}/utils/vmpi/iphelpers.cpp"
    "${SOURCE_ROOT}/utils/vmpi/loopback_channel.cpp"
    "${SOURCE_ROOT}/utils/vmpi/messbuf.cpp"
    "${SOURCE_ROOT}/utils/vmpi/threadedtcpsocket.cpp"
    "${SOURCE_ROOT}/utils/vmpi/threadedtcpsocketemu.cpp"
    "${SOURCE_ROOT}/utils/vmpi/threadhelpers.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_distribute_tracker.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_distribute_work.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_distribute_work_default.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_distribute_work_sdk.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_filesystem.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_filesystem_master.cpp"
    "${SOURCE_ROOT}/utils/vmpi/vmpi_filesystem_worker.cpp"
)
set_property(TARGET vrad_vmpi PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded")
target_include_directories(vrad_vmpi PRIVATE "${SOURCE_ROOT}/public/tier1" "${SOURCE_ROOT}/public/tier2")
target_compile_definitions(vrad_vmpi PRIVATE MPI PROTECTED_THINGS_DISABLE)
target_link_libraries(vrad_vmpi PUBLIC vrad_build_options PRIVATE tier0 vstdlib tier1 tier2 vrad_zlib ws2_32)




