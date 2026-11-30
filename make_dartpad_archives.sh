#!/usr/bin/env sh
# 各サンプルの pubspec.yaml と lib/ を、DartPad の url= で開ける tar.gz にまとめる。
set -eu
cd "$(dirname "$0")"
mkdir -p dartpad
for dir in [0-9][0-9]_*/; do
  name="${dir%/}"
  tar -czf "dartpad/${name}.tar.gz" -C "$name" pubspec.yaml lib
  echo "dartpad/${name}.tar.gz"
done
