![AssemblyLens](docs/banner.svg)

[![CI](https://github.com/srktnc/assemblylens/actions/workflows/ci.yml/badge.svg)](https://github.com/srktnc/assemblylens/actions/workflows/ci.yml) · [Download v0.1.0](https://github.com/srktnc/assemblylens/releases/tag/v0.1.0) · [MIT](LICENSE) · [Contributing](CONTRIBUTING.md)

# AssemblyLens

Trace Unity assembly dependencies and detect cycles without launching the editor.

## Try it

Install the .NET 10 SDK. Save the release .nupkg in a local folder named packages, then run

```sh
dotnet tool install --tool-path ./tools --add-source ./packages Srktnc.AssemblyLens --version 0.1.0
./tools/assemblylens analyze Assets --format mermaid > assemblies.mmd
```

Or clone this repository and run `dotnet run --project src -- analyze examples/Cycle`. The example deliberately exits with status 1.

```text
2 assemblies, 2 edges
Cycle: Gameplay -> Inventory -> Gameplay
```

## Reading the results

An arrow points from a consumer to its dependency. Name and GUID references resolve against .asmdef files and adjacent .meta files inside the scanned tree. Use a source directory containing only the definitions you need. Avoid scanning Unity's generated Library directory.

- `--format text` shows problems. `json` includes all nodes and edges. `mermaid` separates diagnostics onto stderr. `html` produces a standalone report.
- **0** means no detected conflicts. **1** means a cycle, duplicate definition, invalid GUID, or a possible dependency on an editor-only assembly. **2** indicates bad input or invocation.
- References outside the scanned tree appear as unresolved. Add `--strict` to fail on them.

The platform check recognizes an exact Editor-only include list. It cannot evaluate conditional defines, installed packages or every target combination. Cycles are reported as DFS back-edge paths. This is a static review aid.


## Build and test

```sh
dotnet run --project tests -c Release
dotnet pack src -c Release -o build
```

See the [examples](examples/) and [release notes](CHANGELOG.md).
