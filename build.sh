#!/bin/sh
# Usage: sh build.sh 3   -> builds chapter_3/KS.cpp into chapter_3/KS
LLVM_CONFIG=/opt/homebrew/opt/llvm/bin/llvm-config
c++ -g -O1 $($LLVM_CONFIG --cxxflags) "chapter_$1/KS.cpp" \
  -Wl,-export_dynamic $($LLVM_CONFIG --ldflags --system-libs --libs all) \
  -Wl,-rpath,$($LLVM_CONFIG --libdir) -o "chapter_$1/KS"
