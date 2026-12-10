#!/usr/bin/env bash
set -euo pipefail
mkdir -p www
cp index.html game.js icon.svg manifest.webmanifest sw.js www/
npm init -y
npm install --save-exact @capacitor/core@7 @capacitor/cli@7 @capacitor/android@7
printf '%s\n' '{"appId":"com.hameedmath.bayan","appName":"رحلة بيان","webDir":"www"}' > capacitor.config.json
npx cap add android
npx cap sync android
