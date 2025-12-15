#!/usr/bin/env bash
# Fetch the latest version of the library
fetch() {
if [ -d "agnes" ]; then return; fi
URL="https://github.com/kgabis/agnes/archive/refs/heads/master.zip"
ZIP="${URL##*/}"
DIR="agnes-master"
mkdir -p .build
cd .build

# Download the release
if [ ! -f "$ZIP" ]; then
  echo "Downloading $ZIP from $URL ..."
  curl -L "$URL" -o "$ZIP"
  echo ""
fi

# Unzip the release
if [ ! -d "$DIR" ]; then
  echo "Unzipping $ZIP to .build/$DIR ..."
  cp "$ZIP" "$ZIP.bak"
  unzip -q "$ZIP"
  rm "$ZIP"
  mv "$ZIP.bak" "$ZIP"
  echo ""
fi
cd ..

# Copy the libs to the package directory
echo "Copying libs to agnes/ ..."
rm -rf agnes
mkdir -p agnes
cp -f ".build/$DIR/agnes.c" agnes/
cp -f ".build/$DIR/agnes.h" agnes/
echo ""
}


# Test the project
test() {
echo "Running 01-simple.c ..."
clang -I. -o 01.exe examples/01-simple.c   && ./01.exe && echo -e "\n"
echo "Running 02-pipeline.c ..."
clang -I. -o 02.exe examples/02-pipeline.c && ./02.exe && echo -e "\n"
}


# Main script
if [[ "$1" == "test" ]]; then test
elif [[ "$1" == "fetch" ]]; then fetch
else echo "Usage: $0 {fetch|test}"; fi
