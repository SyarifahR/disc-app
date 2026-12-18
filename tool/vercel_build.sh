#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION=3.50.3

if [ ! -x flutter/bin/flutter ]; then
  git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git flutter
fi

node -e '
const fs = require("fs");
const keys = Object.keys(JSON.parse(fs.readFileSync("env.example.json", "utf8")));
const values = Object.fromEntries(keys.map((key) => [key, process.env[key] || ""]));
fs.writeFileSync("env.json", JSON.stringify(values));
console.log("env.json:", keys.map((key) => key + (values[key] ? " set" : " empty")).join(", "));
'

flutter/bin/flutter --disable-analytics
flutter/bin/flutter build web --release --dart-define-from-file=env.json
