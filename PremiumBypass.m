name: Build
on: [push]
jobs:
  build:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - run: clang -shared -o PremiumBypass.dylib PremiumBypass.m -framework Foundation -arch arm64
      - uses: actions/upload-artifact@v4
        with:
          name: dylib
          path: PremiumBypass.dylib
