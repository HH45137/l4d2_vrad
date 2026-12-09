# Win32 texture I/O for VRAD. Block compression encoders are unsupported.
add_library(vrad_bitmap STATIC
    "${SOURCE_ROOT}/bitmap/colorconversion.cpp"
    "${SOURCE_ROOT}/bitmap/imagebyteswap.cpp"
    "${SOURCE_ROOT}/bitmap/imageformat.cpp"
    "${SOURCE_ROOT}/bitmap/resample.cpp"
    "${SOURCE_ROOT}/bitmap/tgawriter.cpp"
)
target_link_libraries(vrad_bitmap PUBLIC vrad_build_options PRIVATE vrad_math tier1 tier2)

add_library(vrad_vtf STATIC
    "${SOURCE_ROOT}/vtf/s3tc_decode.cpp"
    "${SOURCE_ROOT}/vtf/vtf.cpp"
)
target_link_libraries(vrad_vtf PUBLIC vrad_build_options PRIVATE vrad_bitmap vrad_math tier1)
