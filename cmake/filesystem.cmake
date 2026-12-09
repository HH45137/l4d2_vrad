# Source stdio filesystem and its desktop archive readers, linked into VRAD.
add_library(vrad_filesystem STATIC
    "${SOURCE_ROOT}/filesystem/basefilesystem.cpp"
    "${SOURCE_ROOT}/filesystem/filesystem_async.cpp"
    "${SOURCE_ROOT}/filesystem/filesystem_stdio.cpp"
    "${SOURCE_ROOT}/filesystem/filetracker.cpp"
    "${SOURCE_ROOT}/filesystem/vpklib/packedstore.cpp"
    "${SOURCE_ROOT}/public/zip_utils.cpp"
)
target_include_directories(vrad_filesystem PRIVATE "${SOURCE_ROOT}/filesystem")
target_compile_definitions(vrad_filesystem PRIVATE DONT_PROTECT_FILEIO_FUNCTIONS SUPPORT_PACKED_STORE)
target_link_libraries(vrad_filesystem PRIVATE vrad_build_options tier2 tier1 tier0 vstdlib shell32)
