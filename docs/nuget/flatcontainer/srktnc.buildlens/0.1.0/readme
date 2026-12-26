# BuildLens

[![CI](https://github.com/srktnc/buildlens/actions/workflows/ci.yml/badge.svg)](https://github.com/srktnc/buildlens/actions/workflows/ci.yml) · **[Interactive demo](https://srktnc.github.io/buildlens/)** · [Download](https://github.com/srktnc/buildlens/releases/latest) · [MIT](LICENSE)

Compare Unity builds and explore asset size changes in a standalone HTML treemap.

## Compare builds

Download the .nupkg from Releases into packages, then use the .NET 10 SDK.

```sh
dotnet tool install --tool-path ./tools --add-source ./packages Srktnc.BuildLens --version 0.1.0
./tools/buildlens current.log comparison.html previous.log
```

Open the new HTML file offline. Use a .json output for the demo or omit the output argument for JSON on stdout. The previous log is optional. Invalid input and existing output paths return 2.

## Try the included fixture

```sh
dotnet run --project src -- examples/current.log report.html examples/previous.log
```

The example goes from 6 to 8 MiB. Choose **Largest change** to see removed assets alongside additions.

BuildLens reads the last English Unity Editor.log section beginning with “Used Assets and files”, or a plain list of sized Assets/ and Packages/ paths. Keep a copy of each log before the next build. Rows use a size, optional percentage and path. Rounded units are interpreted in powers of 1024. Repeated paths are summed.

These are listed uncompressed asset sizes. A build's final download size includes other costs and compression. File extensions determine categories. The treemap combines entries beyond the largest 100 into one tile and the searchable list shows 50 matches at a time.


## Verification

```sh
dotnet run --project tests -c Release
dotnet pack src -c Release -o build
```

[Examples](examples/) · [Contributing](CONTRIBUTING.md) · [Changes](CHANGELOG.md)
