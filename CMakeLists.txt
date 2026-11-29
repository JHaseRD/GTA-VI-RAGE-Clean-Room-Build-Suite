cmake_minimum_required(VERSION 3.20)
project(gta_vi_build_reconstructor VERSION 0.4.2 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Python3 COMPONENTS Interpreter QUIET)

add_custom_target(security_notice ALL
    COMMAND ${Python3_EXECUTABLE} "${CMAKE_CURRENT_SOURCE_DIR}/scripts/bootstrap_env.py" --from-cmake
    COMMENT "Validating build environment and toolchain prerequisites..."
)

add_executable(reconstructor_stub src/main_reconstructor.cpp)
target_include_directories(reconstructor_stub PRIVATE include)
add_dependencies(reconstructor_stub security_notice)
