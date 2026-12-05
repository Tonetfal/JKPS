cmake_minimum_required(VERSION 3.16)
set(CMAKE_CXX_STANDARD 17)

project(JKPS CXX)

file(GLOB PROJECT_SOURCE_DIR "Source")
include_directories(${PROJECT_SOURCE_DIR})

file(GLOB_RECURSE SRC_SOURCES "Source/*.cpp")
file(GLOB_RECURSE SRC_HEADERS "Headers/*.hpp")

if(APPLE)
    file(GLOB_RECURSE OBJC_SOURCES "Source/*.mm")
else()
    list(REMOVE_ITEM SRC_HEADERS "Headers/PinToTop.hpp")
endif()

add_executable(${PROJECT_NAME} ${SRC_SOURCES} ${SRC_HEADERS} ${OBJC_SOURCES})

target_compile_options(
	${PROJECT_NAME} PRIVATE
    -Wall
    -Wextra
    -Wpedantic
    
    -Wcast-align
    -Wcast-qual
    -Wconversion
    -Wctor-dtor-privacy
    -Wenum-compare
    -Wnon-virtual-dtor
    -Wold-style-cast
    -Woverloaded-virtual
    -Wredundant-decls
    -Wsign-conversion
    -Wsign-promo
)



target_compile_definitions(${PROJECT_NAME} PRIVATE COMPILE_FLAGS)
target_compile_definitions(${PROJECT_NAME} PUBLIC PROGRAM_VERSION="0.3")

find_package(Threads)
find_package(SFML 2.5 COMPONENTS system window graphics REQUIRED)

target_link_libraries(${PROJECT_NAME} sfml-system sfml-window sfml-graphics ${CMAKE_THREAD_LIBS_INIT})

if(APPLE)
    find_library(APPKIT AppKit REQUIRED)
    target_link_libraries(${PROJECT_NAME} ${APPKIT})
endif()