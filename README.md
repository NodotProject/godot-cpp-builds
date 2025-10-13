# godot-cpp Prebuilt Binaries

Automated mirror of [godotengine/godot-cpp](https://github.com/godotengine/godot-cpp) with prebuilt binaries for all platforms, plus a GitHub Action for easy integration into your GDExtension projects.

## What is this?

This repository provides two ways to speed up your GDExtension development:

1. **Prebuilt Binaries**: Download precompiled godot-cpp libraries for all platforms
2. **GitHub Action**: Automatically integrate prebuilt binaries into your CI/CD pipeline

Building godot-cpp from source can take significant time. This repository automatically mirrors stable releases and provides precompiled binaries, saving you compilation time when developing Godot extensions.

## Available Platforms

Each release includes prebuilt artifacts for:

- **Linux** (x86_64)
- **Windows** (x86_64)
- **macOS** (Universal)
- **Android** (arm64)
- **iOS** (arm64)
- **Web** (WebAssembly)

Both regular and CMake variants are included for each platform.

## Quick Start

### Option 1: Use the GitHub Action (Recommended)

Add this to your workflow to automatically download and cache prebuilt binaries:

```yaml
- name: Setup GDExtension Build Environment
  uses: NodotProject/godot-cpp-builds@v1
  with:
    godot-version: '4.5-stable'
    godot-cpp-path: './godot-cpp'

- name: Build GDExtension
  run: |
    scons platform=linux target=template_release
```

See the [GitHub Action Usage](#github-action-usage) section for more details.

### Option 2: Manual Download

1. Go to the [Releases](../../releases) page
2. Download the prebuilt binary for your target platform
3. Extract and use in your Godot extension project

## GitHub Action Usage

### Basic Example

```yaml
name: Build GDExtension

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          submodules: recursive

      - name: Setup GDExtension Build Environment
        uses: NodotProject/godot-cpp-builds@v1
        with:
          godot-version: '4.5-stable'
          godot-cpp-path: './godot-cpp'

      - name: Build GDExtension
        run: |
          scons platform=linux target=template_release
```

### Advanced Example with Multiple Platforms

```yaml
name: Build GDExtension (Multi-platform)

on: [push, pull_request]

jobs:
  build:
    strategy:
      matrix:
        include:
          - platform: linux
            os: ubuntu-latest
          - platform: windows
            os: windows-latest
          - platform: macos
            os: macos-latest

    runs-on: ${{ matrix.os }}

    steps:
      - uses: actions/checkout@v4
        with:
          submodules: recursive

      - name: Download godot-cpp Builds
        uses: NodotProject/godot-cpp-builds@v1
        with:
          godot-version: '4.5-stable'
          godot-cpp-path: './godot-cpp'

      - name: Build GDExtension
        run: |
          scons platform=${{ matrix.platform }} target=template_release
```

## Action Inputs

| Input | Description | Required | Default |
|-------|-------------|----------|---------|
| `godot-version` | Godot version to use (e.g., `4.5-stable`, `4.4.1-stable`) | Yes | `4.5-stable` |
| `godot-cpp-path` | Path where godot-cpp submodule is located | No | `./godot-cpp` |
| `cache-enabled` | Enable caching of downloaded godot-cpp binaries | No | `true` |

## Action Outputs

| Output | Description |
|--------|-------------|
| `godot-cpp-path` | Path to the extracted godot-cpp directory |
| `cache-hit` | Whether the cache was hit (`true` or `false`) |

## How It Works

### Automated Binary Builds

This repository uses GitHub Actions to:

1. Check for new stable releases from godotengine/godot-cpp every 6 hours
2. Download precompiled artifacts from the official CI builds
3. Package and publish them as GitHub releases
4. Skip processing if a release already exists for that version

The workflow runs automatically but can also be triggered manually from the Actions tab.

### GitHub Action Workflow

When you use the GitHub Action in your workflow:

1. It checks if prebuilt binaries for the specified Godot version are cached
2. If not cached, it downloads the prebuilt binaries from this repository's releases
3. The binaries are extracted into your godot-cpp's `bin/` directory
4. The binaries are cached for future workflow runs

## Requirements

- Your project must have godot-cpp as a submodule or in the specified directory
- The godot-cpp directory should contain the standard godot-cpp structure (headers, source files, etc.)
- The prebuilt binaries must be available for your specified Godot version

## Troubleshooting

### Error: godot-cpp directory not found

Make sure you've checked out submodules:

```yaml
- uses: actions/checkout@v4
  with:
    submodules: recursive
```

Or specify the correct path with the `godot-cpp-path` input.

### Error: Prebuilt binaries not found for version X

Check that your specified version exists in the [releases](../../releases). The version format should match the release tags (e.g., `4.5-stable`).

### Cache not working

If you need to clear the cache:
- Go to your repository's Actions tab
- Click "Caches" in the sidebar
- Delete the relevant cache entries

You can also disable caching by setting `cache-enabled: 'false'`.

## License

MIT License - See [LICENSE](LICENSE) for details.

The godot-cpp library itself is licensed under the MIT license by the Godot Engine community.

## 💖 Support Me
Hi! I’m krazyjakee 🎮, creator and maintain­er of the *NodotProject* - a suite of open‑source Godot tools (e.g. Nodot, Gedis, GedisQueue etc) that empower game developers to build faster and maintain cleaner code.

I’m looking for sponsors to help sustain and grow the project: more dev time, better docs, more features, and deeper community support. Your support means more stable, polished tools used by indie makers and studios alike.

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/krazyjakee)

Every contribution helps maintain and improve this project. And encourage me to make more projects like this!

*This is optional support. The tool remains free and open-source regardless.*

---

**Created with ❤️ for Godot Developers**  
For contributions, please open PRs on GitHub
