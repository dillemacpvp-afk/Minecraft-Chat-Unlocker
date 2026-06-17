# Minecraft Chat Unlocker

A lightweight client-side **Fabric** mod that re-enables chat and commands when Minecraft blocks them with:

> **Chat is not allowed by account settings. Cannot send or view messages.**

This message comes from the multiplayer-chat privilege attached to your Microsoft/Mojang account (the "chat" toggle in account / parental-control settings). The Minecraft client fetches that flag at launch and disables chat **locally**. Because the enforcement is entirely client-side, a small mod can restore it.

## What it does

On **1.20.1–1.21.11**, Minecraft decides whether chat is allowed through `MinecraftClient.getChatRestriction()`, which returns a `ChatRestriction` enum. When chat is blocked by your account it returns `DISABLED_BY_PROFILE`. This mod injects a single mixin that forces it to always return `ENABLED`, which restores both **sending** (chat + commands) and **viewing** incoming messages.

On **26.x** the API was redesigned: `Minecraft.computeChatAbilities()` returns a `ChatAbilities` object. The mod's 26.x mixin forces it to return `ChatAbilities.NO_RESTRICTIONS`, achieving the same result. Because Minecraft 26.1+ ships **unobfuscated**, the 26.x build uses Mojang's real class names directly with no mappings/remapping — see the [`26x/`](26x/) project.

## What it does NOT do

- It does **not** bypass a **server-side mute** (EssentialsX, LiteBans, etc.). That is enforced on the server after your packet arrives — no client mod can defeat it.
- It does **not** change anything on your account or on Mojang's servers. The fix is local to your game client only.
- It is **not** a chat-report bypass. For that, use [No Chat Reports](https://modrinth.com/mod/no-chat-reports).

## Supported versions

Each Minecraft version needs its own build (mixins are remapped per version).

| Minecraft | Status |
|-----------|--------|
| 1.20.1    | ✅ |
| 1.20.4    | ✅ |
| 1.21.1    | ✅ |
| 1.21.4    | ✅ |
| 1.21.5    | ✅ |
| 1.21.10   | ✅ |
| 1.21.11   | ✅ |
| 26.1      | ✅ (unobfuscated build, see `26x/`) |
| 26.1.1    | ✅ (unobfuscated build, see `26x/`) |
| 26.1.2    | ✅ (unobfuscated build, see `26x/`) |
| 26.2      | ✅ (unobfuscated build, see `26x/`) |

> Requires **Fabric Loader**. Fabric API is **not** required.
> This is a Fabric mod — it does not run on Forge/NeoForge.

## Installation

1. Install [Fabric Loader](https://fabricmc.net/use/) for your Minecraft version.
2. Download the jar matching your exact Minecraft version from the [Releases](https://github.com/dillemacpvp-afk/Minecraft-Chat-Unlocker/releases) page.
3. Drop it into your `mods` folder.
4. Launch — the log will show `Chat Unlocker loaded` and chat will work.

## Building from source

Build a single version (edit `gradle.properties` for the target), or build all supported versions at once:

```bash
./build-all.sh
```

Artifacts are written to `dist/chat-unlocker-<version>.jar`.

Notes:
- 1.21.10 and 1.21.11 require **Loom 1.11** (and Gradle 8.14, already configured in the wrapper); older versions build fine with Loom 1.9. `build-all.sh` selects the right Loom per version automatically.
- Compiled targeting **Java 17** so a single class format runs on both the Java 17 (1.20.x) and Java 21 (1.21.x) runtimes.

### 26.x (unobfuscated)

Minecraft 26.1+ is shipped **unobfuscated**, so Fabric discontinued Yarn for it and mods reference Mojang's real names directly with no remapping. This needs a different toolchain, so it lives in its own [`26x/`](26x/) project:

- **Loom 1.15** + **Gradle 9.4.0** + **JDK 25**
- Loom plugin id is `net.fabricmc.fabric-loom` (not `fabric-loom`), the `mappings` dependency is removed, deps use plain `implementation`/`compileOnly`, and `jar` replaces `remapJar`.

```bash
cd 26x
JAVA_HOME=/path/to/jdk-25 ./build-all.sh
```

Artifacts are written to `26x/dist/chat-unlocker-<version>.jar`.

## License

[MIT](LICENSE)
