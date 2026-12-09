add_library(vrad_math STATIC
    ${SOURCE_ROOT}/mathlib/almostequal.cpp
    ${SOURCE_ROOT}/mathlib/anorms.cpp
    ${SOURCE_ROOT}/mathlib/bumpvects.cpp
    ${SOURCE_ROOT}/mathlib/color_conversion.cpp
    ${SOURCE_ROOT}/mathlib/halton.cpp
    ${SOURCE_ROOT}/mathlib/lightdesc.cpp
    ${SOURCE_ROOT}/mathlib/mathlib_base.cpp
    ${SOURCE_ROOT}/mathlib/powsse.cpp
    ${SOURCE_ROOT}/mathlib/randsse.cpp
    ${SOURCE_ROOT}/mathlib/simdvectormatrix.cpp
    ${SOURCE_ROOT}/mathlib/sse.cpp
    ${SOURCE_ROOT}/mathlib/sseconst.cpp
    ${SOURCE_ROOT}/mathlib/ssenoise.cpp
    ${SOURCE_ROOT}/mathlib/vmatrix.cpp
)
target_include_directories(vrad_math PRIVATE ${SOURCE_ROOT}/public/mathlib)
target_link_libraries(vrad_math PUBLIC vrad_build_options)

add_library(vrad_raytrace STATIC
    ${SOURCE_ROOT}/raytrace/raytrace.cpp
    ${SOURCE_ROOT}/raytrace/trace2.cpp
    ${SOURCE_ROOT}/raytrace/trace3.cpp
)
target_link_libraries(vrad_raytrace PUBLIC vrad_build_options vrad_math)
