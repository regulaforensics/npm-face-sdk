#!/usr/bin/env bash
set -e

npm install
npx expo prebuild

license=android/app/src/main/res/raw/regula.license
if [[ -f $license ]]; then
  mkdir -p android/app/src/main/assets
  mv $license android/app/src/main/assets/
fi

# Add aaptOptions for offline match
if ! grep -q faceSdkResource android/app/build.gradle && grep -q face-core-match package.json; then
  sed -i '' "s/androidResources/aaptOptions {\n\t\tnoCompress 'Regula\/faceSdkResource.dat'\n\t}\n\tandroidResources/" android/app/build.gradle
fi
