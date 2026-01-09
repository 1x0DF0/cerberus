cmake_minimum_required(VERSION 3.20)

# Enable ASM before project() declaration
project(cerberus C ASM)

set(CMAKE_C_STANDARD 11)

# Static linking for standalone executable
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -static")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -static")

# Windows-specific settings when cross-compiling
if(WIN32 OR CMAKE_SYSTEM_NAME STREQUAL "Windows")
    # Subsystem: console (use -mwindows for GUI with no console)
    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -mconsole")

    # Link Windows libraries
    set(WIN_LIBS ws2_32 wininet ntdll)
endif()

include_directories(.)
include_directories(config)
include_directories(loader)

# Source files
set(SOURCES
    loader/HellsHall.c
    loader/main.c
    loader/network.c
)

# Assembly file (GAS syntax for MinGW)
set(ASM_SOURCES
    loader/HellsAsm.S
)

# Header files (for IDE visibility)
set(HEADERS
    config/common.h
    loader/HellsHall.h
    loader/Structs.h
)

add_executable(cerberus
    ${SOURCES}
    ${ASM_SOURCES}
    ${HEADERS}
)

# Link Windows libraries if targeting Windows
if(WIN32 OR CMAKE_SYSTEM_NAME STREQUAL "Windows")
    target_link_libraries(cerberus ${WIN_LIBS})
endif()
