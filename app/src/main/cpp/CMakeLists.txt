cmake_minimum_required(VERSION 3.22.1)
project(ministerofwar LANGUAGES C CXX)

add_library(ministerofwar SHARED
    src/EngineBridge.cpp
)

target_include_directories(ministerofwar PRIVATE include)
target_compile_features(ministerofwar PRIVATE cxx_std_20)
target_compile_options(ministerofwar PRIVATE
    -O3 -ffast-math -fno-exceptions -fno-rtti
    -fvisibility=hidden -ffunction-sections -fdata-sections
    -Wall -Wextra
)
target_link_options(ministerofwar PRIVATE -Wl,--gc-sections)

find_library(log-lib log)
find_library(android-lib android)
find_library(gles-lib GLESv3)
find_library(egl-lib EGL)

target_link_libraries(ministerofwar PRIVATE
    ${log-lib}
    ${android-lib}
    ${gles-lib}
    ${egl-lib}
)
