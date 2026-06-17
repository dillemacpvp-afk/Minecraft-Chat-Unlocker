#!/usr/bin/env bash
# Builds Chat Unlocker for every supported unobfuscated (26.x) Minecraft version into ./dist
# Requires JDK 25 (set JAVA_HOME) and uses Loom 1.15 + Gradle 9.4.0.
# Usage: JAVA_HOME=/path/to/jdk-25 ./build-all.sh
set -euo pipefail

# Minecraft 26.1+ is unobfuscated: no yarn/mappings, no remapping.
BUILDS=(
  "26.1"
  "26.1.1"
  "26.1.2"
  "26.2"
)

mkdir -p dist
for mc in "${BUILDS[@]}"; do
  echo "==== Building $mc (unobfuscated, loom 1.15) ===="
  cat > gradle.properties <<EOF
org.gradle.jvmargs=-Xmx2G
loom_version=1.15-SNAPSHOT
minecraft_version=$mc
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
