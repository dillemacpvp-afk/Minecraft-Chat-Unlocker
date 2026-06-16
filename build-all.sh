#!/usr/bin/env bash
# Builds Chat Unlocker for every supported Minecraft version into ./dist
# Usage: ./build-all.sh
set -euo pipefail

# mc_version | yarn_mappings | loom_version
BUILDS=(
  "1.20.1|1.20.1+build.10|1.9-SNAPSHOT"
  "1.20.4|1.20.4+build.3|1.9-SNAPSHOT"
  "1.21.1|1.21.1+build.3|1.9-SNAPSHOT"
  "1.21.4|1.21.4+build.1|1.9-SNAPSHOT"
  "1.21.5|1.21.5+build.1|1.9-SNAPSHOT"
  "1.21.10|1.21.10+build.3|1.11-SNAPSHOT"
  "1.21.11|1.21.11+build.6|1.11-SNAPSHOT"
)

mkdir -p dist
for entry in "${BUILDS[@]}"; do
  IFS='|' read -r mc yarn loom <<< "$entry"
  echo "==== Building $mc (yarn $yarn, loom $loom) ===="
  cat > gradle.properties <<EOF
org.gradle.jvmargs=-Xmx2G
loom_version=$loom
minecraft_version=$mc
yarn_mappings=$yarn
loader_version=0.16.10
mod_version=1.0.0+mc$mc
maven_group=com.example
archives_base_name=chat-unlocker
EOF
  ./gradlew clean build --console=plain
  cp "build/libs/chat-unlocker-1.0.0+mc$mc.jar" "dist/chat-unlocker-$mc.jar"
done

echo "==== Done. Artifacts in ./dist ===="
ls -1 dist/
