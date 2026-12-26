# srktnc packages

Version 0.1.0 · [Package catalog](https://srktnc.github.io/homebrew-packages/) · [NuGet gallery](https://srktnc.github.io/homebrew-packages/nuget/)

Install only the tools you need. The .NET and Rust tools are on NuGet.org and crates.io. The additional feeds here are hosted by the author on GitHub Pages. Each formula points to the original release or a pinned Git revision.

## Homebrew

```sh
brew tap srktnc/packages
brew trust --formula srktnc/packages/navgrid
brew install srktnc/packages/navgrid
```

| Formula | Project | Purpose |
| --- | --- | --- |
| frametime | [frametime.h](https://github.com/srktnc/frametime.h) | Frame timings |
| navgrid | [navgrid.h](https://github.com/srktnc/navgrid.h) | Four-way pathfinding |
| scopeprofiler | [ScopeProfiler](https://github.com/srktnc/scopeprofiler) | C++17 timeline traces |
| texbudget | [TexBudget](https://github.com/srktnc/texbudget) | Packed texture sizes |
| assetguard | [AssetGuard](https://github.com/srktnc/assetguard) | Tracked asset checks |
| gitpulse | [GitPulse](https://github.com/srktnc/gitpulse) | Offline Git reports |
| assemblylens | [AssemblyLens](https://github.com/srktnc/assemblylens) | Unity assembly graph |
| buildlens | [BuildLens](https://github.com/srktnc/buildlens) | Build comparisons |
| unitydoctor | [UnityDoctor](https://github.com/srktnc/unitydoctor) | Unity project checks |
| aar-doctor | [AAR Doctor](https://github.com/srktnc/aar-doctor) | Duplicate Android classes |
| apkscope | [APKScope](https://github.com/srktnc/apkscope) | APK size breakdown |

On Homebrew versions with trust controls, review the formula you plan to install and use its name in the trust command above. Rust formulae build from source. Header formulae install under the Homebrew include prefix. TexBudget uses `<texbudget/texbudget.hpp>`.

## NuGet · .NET 10 tools

```sh
dotnet tool install --global Srktnc.AssemblyLens --version 0.1.0
dotnet tool install --global Srktnc.UnityDoctor --version 0.1.0
dotnet tool install --global Srktnc.BuildLens --version 0.1.0
```

[AssemblyLens](https://www.nuget.org/packages/Srktnc.AssemblyLens) · [UnityDoctor](https://www.nuget.org/packages/Srktnc.UnityDoctor) · [BuildLens](https://www.nuget.org/packages/Srktnc.BuildLens)

The [author-hosted NuGet v3 source](https://srktnc.github.io/homebrew-packages/nuget/index.json) mirrors the original release packages.

## Java 17 · Gradle Kotlin DSL

```kotlin
repositories {
    maven {
        url = uri("https://srktnc.github.io/homebrew-packages/maven/")
        content { includeGroup("io.github.srktnc") }
    }
}
dependencies {
    implementation("io.github.srktnc:aar-doctor:0.1.0")
    implementation("io.github.srktnc:apkscope:0.1.0")
}
```

Maven users can add the same URL to their project repositories and use the same group, artifact IDs and version.

## Cargo · stable Rust

```sh
cargo install --locked srktnc-assetguard --version 0.1.0
cargo install --locked srktnc-gitpulse --version 0.1.0
```

[AssetGuard](https://crates.io/crates/srktnc-assetguard) · [GitPulse](https://crates.io/crates/srktnc-gitpulse)

The executables are named `assetguard` and `gitpulse`. For the author-hosted mirror add `--index sparse+https://srktnc.github.io/homebrew-packages/cargo/`.
