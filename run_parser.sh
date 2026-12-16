#!/bin/bash
set -e

FLEX_BIN="./tools/flex.exe"
BISON_BIN="./tools/win_bison.exe"
GPP_BIN="/c/msys64/mingw64/bin/g++.exe"
export PATH="/c/msys64/mingw64/bin:$PATH"

LEXER_SRC="lexer.l"
PARSER_SRC="parser.ypp"
INPUT_FILE="code.m"

"$BISON_BIN" -d -Wcounterexamples --defines=parser.tab.h -o parser.tab.cpp "$PARSER_SRC"
"$FLEX_BIN" -o lexer.cpp "$LEXER_SRC"
"$GPP_BIN" -std=c++17 parser.tab.cpp lexer.cpp -o my_parser.exe

./my_parser.exe "$INPUT_FILE" > result.txt 2> errors.txt

echo "Done"
start notepad result.txt
start notepad errors.txt
