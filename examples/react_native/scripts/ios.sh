#!/usr/bin/env bash
set -e

[[ " $* " == *" --open "* || " $* " == *" -o "* ]] &&
    open ios/Face.xcodeproj ||
    npx expo run:ios --device --no-bundler "$@"
