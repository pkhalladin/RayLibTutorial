cmake_minimum_required(VERSION 3.24)
project(RayLibTutorial C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# raylib is pinned for the whole series, so every tutorial builds and looks the same.
include(FetchContent)
FetchContent_Declare(raylib
    GIT_REPOSITORY https://github.com/raysan5/raylib.git
    GIT_TAG 6.2
    GIT_SHALLOW TRUE)
set(BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(raylib)

# One tutorial = one folder named NN-slug with main.cpp.
# The web build writes site/<folder>/index.html (+ .js, .wasm), ready for GitHub Pages.
function(add_tutorial dir)
    add_executable(${dir} ${dir}/main.cpp)
    target_link_libraries(${dir} PRIVATE raylib)
    if (EMSCRIPTEN)
        set_target_properties(${dir} PROPERTIES
            OUTPUT_NAME index
            SUFFIX ".html"
            RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/site/${dir})
        target_link_options(${dir} PRIVATE
            -sUSE_GLFW=3
            -sASYNCIFY
            --shell-file ${CMAKE_SOURCE_DIR}/web/shell.html)
        set_property(TARGET ${dir} APPEND PROPERTY LINK_DEPENDS ${CMAKE_SOURCE_DIR}/web/shell.html)
    endif()
endfunction()

file(GLOB tutorials RELATIVE ${CMAKE_SOURCE_DIR} CONFIGURE_DEPENDS ${CMAKE_SOURCE_DIR}/[0-9][0-9]-*)
foreach(t IN LISTS tutorials)
    if (IS_DIRECTORY ${CMAKE_SOURCE_DIR}/${t})
        add_tutorial(${t})
    endif()
endforeach()
