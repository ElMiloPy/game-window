set(GAMEWINDOW_SYSTEM_DEFAULT EGLUT)
if (APPLE)
    set(GAMEWINDOW_SYSTEM_DEFAULT GLFW)
elseif (WIN32)
    # EGLUT and GLFW-fallback pull in Linux-only helpers (linux-gamepad,
    # X11/Wayland). SDL3 is the portable backend and pairs with ANGLE
    # (libEGL.dll / libGLESv2.dll) on Windows.
    set(GAMEWINDOW_SYSTEM_DEFAULT SDL3)
endif()

set(GAMEWINDOW_SYSTEM ${GAMEWINDOW_SYSTEM_DEFAULT} CACHE STRING "The implementation to use for windows - EGLUT or GLFW")