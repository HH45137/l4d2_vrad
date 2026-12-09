# Tier objects used by the Win32 VRAD executable and its tool dependencies.
add_library(tier1 STATIC
    "${SOURCE_ROOT}/tier1/bitbuf.cpp"
    "${SOURCE_ROOT}/tier1/byteswap.cpp"
    "${SOURCE_ROOT}/tier1/characterset.cpp"
    "${SOURCE_ROOT}/tier1/checksum_crc.cpp"
    "${SOURCE_ROOT}/tier1/checksum_md5.cpp"
    "${SOURCE_ROOT}/tier1/convar.cpp"
    "${SOURCE_ROOT}/tier1/exprevaluator.cpp"
    "${SOURCE_ROOT}/tier1/generichash.cpp"
    "${SOURCE_ROOT}/tier1/interface.cpp"
    "${SOURCE_ROOT}/tier1/keyvalues.cpp"
    "${SOURCE_ROOT}/tier1/lzmadecoder.cpp"
    "${SOURCE_ROOT}/tier1/mempool.cpp"
    "${SOURCE_ROOT}/tier1/memstack.cpp"
    "${SOURCE_ROOT}/tier1/newbitbuf.cpp"
    "${SOURCE_ROOT}/tier1/splitstring.cpp"
    "${SOURCE_ROOT}/tier1/stringpool.cpp"
    "${SOURCE_ROOT}/tier1/strtools.cpp"
    "${SOURCE_ROOT}/tier1/tier1.cpp"
    "${SOURCE_ROOT}/tier1/utlbuffer.cpp"
    "${SOURCE_ROOT}/tier1/utlsoacontainer.cpp"
    "${SOURCE_ROOT}/tier1/utlstring.cpp"
    "${SOURCE_ROOT}/tier1/utlsymbol.cpp"
)
set_property(TARGET tier1 PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded")
target_compile_definitions(tier1 PRIVATE TIER1_STATIC_LIB)
target_compile_options(tier1 PRIVATE /Gy)
target_link_libraries(tier1 PRIVATE vrad_build_options tier0 vstdlib)

add_library(tier2 STATIC
    "${SOURCE_ROOT}/tier2/map_utils.cpp"
    "${SOURCE_ROOT}/tier2/resourceprecacher.cpp"
    "${SOURCE_ROOT}/tier2/tier2.cpp"
    "${SOURCE_ROOT}/tier2/tokenreader.cpp"
    "${SOURCE_ROOT}/tier2/utlstreambuffer.cpp"
)
set_property(TARGET tier2 PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded")
target_compile_options(tier2 PRIVATE /Gy)
target_include_directories(tier2 PRIVATE
    "${SOURCE_ROOT}/public/tier2"
    "${SOURCE_ROOT}/common"
)
target_link_libraries(tier2 PRIVATE vrad_build_options tier1)
