#!/usr/bin/env bash

###############################################################################
# Termux:X11 Analyzer
# config.sh
###############################################################################

###############################################################################
# Arquivos que serão analisados
###############################################################################

SOURCE_EXTENSIONS=(
    "*.c"
    "*.cc"
    "*.cpp"
    "*.h"
    "*.hpp"
    "*.java"
    "*.kt"
    "*.aidl"
    "*.xml"
    "*.gradle"
    "*.mk"
    "CMakeLists.txt"
)

###############################################################################
# Diretórios ignorados
###############################################################################

IGNORE_DIRS=(
    ".git"
    ".github"
    ".idea"
    "build"
    "out"
    ".gradle"
    ".vscode"
)

###############################################################################
# Símbolos extremamente importantes
###############################################################################

CORE_SYMBOLS=(

builtin

RandR
randr

RROutput
RRScreen
RRProvider
RRCrtc
RRMode

ScreenPtr
ScreenInfo

Pixmap
PixmapPtr

Present
PresentPixmap

Damage

DRI3

GLX

EGL

OpenGL
GLES

Renderer

Render

SwapBuffers

CreateScreen
ScreenInit
InitOutput
InitInput

Surface
SurfaceView
ANativeWindow

JNI
JavaVM

Display

Output

Cursor

Pointer

Keyboard

Xkb

xwl

Android

native_window

framebuffer

buffer

)

###############################################################################
# Termos relacionados ao segundo monitor
###############################################################################

SECOND_MONITOR_SYMBOLS=(

builtin

Output

Display

Screen

Framebuffer

RandR

Provider

Pixmap

Present

Damage

ANativeWindow

Surface

Renderer

SwapBuffers

DRI3

GLX

)

###############################################################################
# Arquivos de saída
###############################################################################

OUTPUT_DIR="analysis"

TREE_FILE="tree.txt"

FILES_FILE="files.txt"

FUNCTIONS_FILE="functions.txt"

INCLUDES_FILE="includes.txt"

REPORT_FILE="report.md"

ROADMAP_FILE="second-monitor.md"
