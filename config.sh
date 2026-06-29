#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# Version : 2.0
#
# Arquivo de configuração principal
#
###############################################################################

##############################################
# Diretórios
##############################################

OUTPUT_DIR="output"

SEARCH_DIR="$OUTPUT_DIR/search"

REPORT_DIR="$OUTPUT_DIR/reports"

GRAPH_DIR="$OUTPUT_DIR/graphs"

TMP_DIR="$OUTPUT_DIR/tmp"

##############################################
# Arquivos principais
##############################################

TREE_FILE="tree.txt"

FILES_FILE="files.txt"

INCLUDES_FILE="includes.txt"

REPORT_FILE="report.md"

ROADMAP_FILE="roadmap.md"

CALLGRAPH_FILE="callgraph.md"

ARCH_FILE="architecture.md"

JNI_FILE="jni.md"

RANDR_FILE="randr.md"

DISPLAY_FILE="display.md"

ANDROID_FILE="android.md"

FRAMEBUFFER_FILE="framebuffer.md"

##############################################
# Extensões analisadas
##############################################

SOURCE_EXTENSIONS=(
c
cc
cpp
h
hpp
java
kt
xml
gradle
mk
aidl
sh
)

##############################################
# Ferramentas utilizadas
##############################################

REQUIRED_COMMANDS=(
tree
find
grep
rg
awk
sed
sort
uniq
ctags
)

##############################################
# Símbolos principais
##############################################

CORE_SYMBOLS=(

Display
Screen
Output
Monitor
Surface
SurfaceView
ANativeWindow
JNI
JavaVM
Framebuffer
Render
Renderer
Window
Pixmap
Drawable

)

##############################################
# XRandR
##############################################

RANDR_SYMBOLS=(

RandR
RRScreenInit
RRScreenSetSize
RRScreenSizeNotify
RRModeCreate
RRModeDestroy
RROutputCreate
RROutputDestroy
RROutputSetConnection
RRCrtcCreate
RRCrtcNotify
RRTellChanged
RRSetChanged

)

##############################################
# JNI
##############################################

JNI_SYMBOLS=(

JNIEXPORT
RegisterNatives
Java_
JNIEnv
JavaVM
nativeInit
nativeStart
nativeStop
nativeResize
nativeRender
nativeSurfaceChanged
nativeClipboard

)

##############################################
# Android
##############################################

ANDROID_SYMBOLS=(

DisplayManager
VirtualDisplay
Surface
SurfaceView
Presentation
Activity
WindowManager
SurfaceControl
MediaProjection
DisplayListener

)

##############################################
# OpenGL / EGL
##############################################

GL_SYMBOLS=(

eglCreateContext
eglCreateWindowSurface
eglSwapBuffers
eglDestroyContext

glViewport
glBindTexture
glTexImage2D
glClear
glDrawArrays
glDrawElements

)

##############################################
# Framebuffer
##############################################

FRAMEBUFFER_SYMBOLS=(

framebuffer
pixmap
drawable
damage
buffer
screen
window

)

##############################################
# Segundo monitor
##############################################

SECOND_MONITOR_SYMBOLS=(

builtin
external
secondary
virtual
monitor
output
DisplayManager
VirtualDisplay
Presentation
RandR
RROutput
RRMode
RRCrtc

)

##############################################
# Opções do ripgrep
##############################################

RG_OPTIONS=(
-n
-S
)

##############################################
# Opções do ctags
##############################################

CTAGS_OPTIONS=(
-R
)

##############################################
# Configuração dos módulos
##############################################

MODULES=(

tree
catalog
symbols
includes
report
roadmap

callgraph

randr
jni
display
framebuffer
android
java

architecture

)

##############################################
# Cores
##############################################

RED="\033[31m"

GREEN="\033[32m"

YELLOW="\033[33m"

BLUE="\033[34m"

RESET="\033[0m"

##############################################
# Banner
##############################################

VERSION="2.0"

PROJECT_NAME="Termux:X11 Analyzer"

###############################################################################
