# godot-cpp Prebuilt Binaries

Automated mirror of [godotengine/godot-cpp](https://github.com/godotengine/godot-cpp) with prebuilt binaries for all platforms.

## What is this?

This repository automatically mirrors stable releases of godot-cpp and provides precompiled binaries for multiple platforms, saving you compilation time when developing Godot extensions.

## Available Platforms

Each release includes prebuilt artifacts for:

- **Web** (WebAssembly)
- **Android** (arm64)
- **Linux** (glibc2.27 x86_64)
- **Windows** (MinGW x86_64, MSVC2019 x86_64)
- **macOS** (Universal)
- **iOS** (arm64)

Both regular and CMake variants are included for each platform.

## How to Use

1. Go to the [Releases](../../releases) page
2. Download the prebuilt binary for your target platform
3. Extract and use in your Godot extension project

## How It Works

This repository uses GitHub Actions to:

1. Check for new stable releases from godotengine/godot-cpp every 6 hours
2. Download precompiled artifacts from the official CI builds
3. Package and publish them as GitHub releases
4. Skip processing if a release already exists for that version

The workflow runs automatically but can also be triggered manually from the Actions tab.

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
