# Mako6Launcher — User guide

[Home](../README.md) · [Downloads and release notes](https://github.com/Veyshade/Mako6Launcher-Release/releases)

This guide describes the public 1.0.39 release. Later releases may change the interface, supported projects and prerequisites. All runtime compatibility claims should be checked against their exact revision and actual test results.

## 1. Installation and requirements

Use a supported 64-bit Windows installation. A Direct3D 12-capable GPU and current official GPU drivers are recommended for the Xbox compatibility projects. There is no validated universal CPU, RAM or VRAM minimum for every project. Experimental runtimes and their source builds can require substantial disk space, RAM and GPU memory.

Download the launcher executable and checksum file from the official public [release page](https://github.com/Veyshade/Mako6Launcher-Release/releases/latest). Do not obtain it from unknown mirrors. The launcher is published as a self-contained Windows x64 executable; it does not include a game or every emulator dependency. Use a writable, dedicated folder rather than a protected system directory.

Verify the download in PowerShell:

```powershell
$launcher = Read-Host 'Enter the path to the downloaded launcher executable'
Get-FileHash -LiteralPath $launcher -Algorithm SHA256
Get-Content -LiteralPath '.\SHA256SUMS.txt'
```

Compare the entire digest. Do not run the executable if it differs. A matching digest proves that the file matches the published bytes; it does not independently prove that software is safe or code-signed. Inspect unexpected security warnings rather than disabling Windows protections.

Source-build prerequisites may include Git for Windows, Rust/Cargo, Microsoft C++ build tools, Windows SDK and Visual C++ x64 runtime. The launcher can check and install known prerequisites with approval. Third-party GPU drivers, firmware, keys, commercial SDKs and unknown dependencies are not automatically installed.

## 2. First launch

- Select your authorized local game executable using the game-path controls. Keep the original game files untouched.
- In Emulators, open the Xbox runtime library or the appropriate console section. Choose an installed, compatible runtime.
- For a new runtime, follow the build or download action, review the repository identity, and approve dependencies or source compilation only if you trust the project.
- Return to Home and press Play. The selected runtime determines how the game launches. Some third-party packages instead open their own interface.
- Use the Home artwork carousel and Settings to customize the launcher.

## 3. Navigation

| Page | Purpose |
| --- | --- |
| Home | Game selection, selected-runtime status, Play, artwork carousel and optional Mako PreCache. |
| Map | Explore locations and available map categories; some content may require connectivity. |
| Stats | Review supported session, save and achievement information. Availability varies by game and runtime. |
| Emulators | Browse installed runtimes, discover projects, check progress, manage supported builds and tune supported performance settings. |
| Changelog | Read the bundled recent launcher release history even when offline. |
| Settings | Configure appearance, motion, profile, storage, updates and local checkpoint tools. |

The Home screenshot illustrates a selected experimental runtime and a themed background; it is not a gameplay compatibility demonstration.

## 4. Xbox runtime library

The managed integrations in 1.0.39 include:

| Runtime | Upstream project / notes |
| --- | --- |
| XCL, Alternate XCL, XCL NVIDIA | [xcl-dev/xcl](https://github.com/xcl-dev/xcl); branches and profiles differ. |
| VIctory | [Marvisak/VIctory](https://github.com/Marvisak/VIctory). |
| VIctory fork (fxceless) | [fxceless/victory-fork](https://github.com/fxceless/victory-fork). |
| VIctory AMD (Belobug) | [Belobug/VIctory-Belobug-AMD](https://github.com/Belobug/VIctory-Belobug-AMD). |
| VIctory NVIDIA 8 GB | [soldsawn/victory-nvidia-8gb](https://github.com/soldsawn/victory-nvidia-8gb). |
| VItoriaBr | [uiliannn/VItoriaBr](https://github.com/uiliannn/VItoriaBr). |
| cool_fox | [Check-mj/cool_fox](https://github.com/Check-mj/cool_fox). |
| Flamingo | [realblastex/flamingo](https://github.com/realblastex/flamingo). |
| VI-BR-PORT | [edsuuu/VI-BR-PORT](https://github.com/edsuuu/VI-BR-PORT). |
| KLBF Lab | [PastiiJay/klbf-lab](https://github.com/PastiiJay/klbf-lab), configured beta branch. |
| victory-unified | [Itsbatt/victory-unified](https://github.com/Itsbatt/victory-unified). |
| Vice-Tay | [TaynanGT/Vice-Tay](https://github.com/TaynanGT/Vice-Tay). |
| LNX-victory | [Linox-IDK/LNX-victory](https://github.com/Linox-IDK/LNX-victory). |
| victory-corgi | [Corgansm/victory-corgi](https://github.com/Corgansm/victory-corgi). |
| AnyXboxX | [LooperSalty/AnyXboxX](https://github.com/LooperSalty/AnyXboxX); managed build uses its vendored VIctory engine. |

Links identify projects, not a guarantee of current availability, authenticity or compatibility. The managed runtime installer verifies recorded repository identities and source revisions where supported. The newer NVIDIA-oriented launch profiles are experimental.

The library and Discover provide GPU filtering and different sorts for reported progress, visuals and FPS. These are upstream/tracker estimates, not equivalent local benchmarks or completion percentages. Prefer repeatable tests on your own PC.

## 5. Discover and community downloads

Managed projects have their own build/install workflow. Source-only repositories may not publish Windows binaries; use the managed installer when available rather than searching for an unrelated executable.

For eligible community packages, Mako checks repository identity, release metadata, Windows x64 ZIP size and published SHA-256. Review the selected release and prerelease status. A package without a supported archive or checksum cannot be installed by this workflow. Unknown versions may open only in their own GUI rather than launch the game directly.

A project transfer or rename does not automatically authorize an unrelated repository. Some upstream listings are separate projects and are identified as such.

ScarlettPort and Kelvaroq have specific reviewed integration paths. The reviewed ScarlettPort launcher controls its own game selection and World/Classic profiles. New versions may revert to standalone mode until reviewed. AnyXboxX's optional upstream GUI is distinct from its managed native engine. Mako does not assume arbitrary standalone programs use the same arguments or saves.

## 6. PS5 projects

The PS5 section contains experimental research projects, source references and supported Windows portable release workflows. A listing is not a claim that any particular title runs. Follow each project's own requirements and only use authorized files. Some projects are source-only or not conventional emulators; they may require manual setup.

## 7. Updates and rollback

Launcher updates and emulator updates are separate. The default public launcher update channel is this repository. Startup can check for a verified stable launcher update; the installer stages the replacement, verifies its hash and version, retains a previous executable, and restarts the application. Offline or unsuccessful checks leave the existing launcher available.

In Emulators, select a managed runtime and use its update action. Source installers compile a verified upstream revision; progress can be an estimate of completed packages, not elapsed-time percentage. Large final Rust crates may continue compiling while the estimate barely changes. Check the build log before assuming the process has frozen. Avoid concurrent games and heavy builds on memory-constrained systems.

Where available, use the previous-build action to roll back an emulator. The selected runtime can be updated separately, or the supported batch update workflow can be used. Installed-only idle updates respect existing settings and busy conditions. Updating the launcher does not itself update game files or emulator saves.

Do not force a rollback while a game or installer is running. If the launcher itself needs manual recovery, close it, retain a copy of the current executable, and restore the corresponding `.previous.exe` backup if present. Automatic update settings may need adjustment to prevent immediately reinstalling the newer release.

## 8. Performance and shader preparation

Start with the upstream-reviewed profile, then make one change at a time. NVIDIA and AMD profiles are not interchangeable. Lowering texture quality may reduce memory pressure but can affect visual fidelity. A reported FPS peak is not a sustained frame rate.

Mako PreCache can prepare shaders and, where supported, known pipelines. In 1.0.39 the managed preparation routes cover the XCL variants, VIctory fork (fxceless), NVIDIA 8 GB, Flamingo, cool_fox and KLBF. Other runtime integrations may not support it. Preparation can take time and consume memory. A cache is specific to the runtime and its compatible configuration; do not copy or clear caches indiscriminately.

For a fair comparison, use the same scene, save, resolution, graphics settings, and comparable cache state. Compare frame times, stutters, RAM and VRAM pressure, not just the highest FPS. Persistent shaders, correct resource handling and stable game timing are more important than artificial frame-rate gains.

## 9. Saves and checkpoints

Save providers are normally isolated by runtime. Never assume different runtimes store compatible saves in identical formats.

Storage & Updates contains checkpoint tools for scanning, importing, backing up and restoring known VIctory-format providers. Close games and other emulator sessions before making changes. Select the intended source and destination, review the warning, and keep the backup. The temporary shared test checkpoint is separate from the personal default mechanism.

The personal-default mechanism introduced in 1.0.39 can seed an empty supported story provider from an explicitly prepared, verified local snapshot, including supported XCL named-blob conversion. It does not reset later progress. Existing profiles and non-story data should be preserved by that mechanism. In this release the local personal snapshot must already exist; the public launcher does not ship or automatically create someone's personal checkpoint. The Storage & Updates controls can disable that default and open its backup folder. Unknown layouts are not guessed, and a copied save is not proof of in-game compatibility.

No save files are included in the public release. Keep independent backups of your own game progress.

## 10. Appearance and local information

Use the artwork carousel, theme and motion controls to customize the interface. Reduced motion is supported by launcher-owned transitions and scrolling. The Mako display name is a local profile setting, not an Xbox or Rockstar account login. Available map, session and achievement features depend on the runtime and local data. Research milestones and proposed mods are not necessarily implemented gameplay features.

## 11. Troubleshooting

| Symptom | Suggested check |
| --- | --- |
| Play is unavailable | Confirm the selected local executable, compatible runtime and valid installation. |
| No eligible Windows ZIP | Check whether it is a managed source project or only publishes archives without a SHA-256. Do not download an arbitrary replacement. |
| Repository API quota exhausted | Supported lookups have identity-checked fallback paths; retry later if verification cannot complete. |
| Build looks stuck near 95% | Inspect logs and Cargo/rustc activity; package progress is estimated. Check free RAM and disk space. |
| Runtime missing a DLL | Use the known dependency repair workflow; do not download DLLs from random sites. |
| Crash or device loss | Retain the runtime log and crash report, check memory pressure, try a reviewed profile or roll back. |
| Pink/missing textures or broken physics | Report the exact revision, scene and logs. These may be engine bugs, not launcher settings. |
| Stuttering | Compare warm/cold cache runs and inspect memory, compilation and streaming telemetry. |
| Save not visible | Check the selected runtime, provider layout and destination. Restore a backup if necessary. |
| Update unavailable | Verify the release channel and published asset; avoid forcing an unverified replacement. |

## 12. Local files and privacy

The default launcher data root is `%LOCALAPPDATA%\LeonidaLauncher`. It may contain settings, separate runtime roots, `EmulatorUpdates`, `Dependencies`, `DiscoveredPackages`, `PreCacheLogs`, checkpoint archives and crash reports. The launcher's own installation folder can contain update logs and the previous executable. Use the app's folder shortcuts rather than guessing a third-party runtime's path.

Do not publish saves, account identifiers, credentials, private file paths, game executables, crash dumps or full unreviewed logs. Inspect and redact reports before sharing.

## 13. Known limitations and roadmap

This is experimental compatibility tooling, not a guarantee of game completion or console-equivalent rendering. Actual FPS, loading times, memory use, graphics, physics, audio, mission progression and save compatibility can differ substantially between projects and source revisions.

Mako 6, the proposed custom Vice-Tay-based emulator, is a separate future development effort. Its stable 15 FPS, Series S accuracy and full gameplay compatibility goals are not claims about the current release.

## 14. Credits

Mako6Launcher is an independent community project. Character render in the Home artwork is credited to Melloshi. Third-party runtimes retain their own authorship and licenses. Product names and logos belong to their respective owners; no affiliation or endorsement is implied. Only use files you are authorized to use.
