<div align="center">

<img src="./.github/readme-icon.svg" alt="" width="60" height="60">

<h1>MARQ</h1>

[![Build](https://img.shields.io/github/actions/workflow/status/marcaroon/marq/ci.yml?style=flat-square&label=build)](https://github.com/marcaroon/marq/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/marcaroon/marq?style=flat-square&label=license&cacheSeconds=3600)](./COPYING)

### A native, familiar music streaming client

Stream from your favorite services and play local files — all in one **native** app.
</div>

<div align="center">
    <table>
      <tr>
        <td colspan="2">
          <img width="1660" height="1030" alt="Fullscreen lyrics of The Emptiness Machine" src="./.github/screenshots/now-playing.png" />
        </td>
      </tr>
      <tr>
        <td width="50%">
          <img width="1660" height="1030" alt="The Eternal Blue album with the queue open" src="./.github/screenshots/album.png" />
        </td>
        <td width="50%">
          <img width="1660" height="1030" alt="The Kinokoteikoku artist page with romanized lyrics" src="./.github/screenshots/artist.png" />
        </td>
      </tr>
    </table>
</div>
<div align="center">
    <sub>
      Adaptive themes are optional. Everything is (or will be) customizable.
    </sub>
</div>

> [!IMPORTANT]
> **MARQ is not a piracy tool.**
>
> MARQ is not a platform for obtaining or sharing copyrighted material. We will not implement any functions that can be used to export decrypted streams, DRM licenses, content keys, or to convert protected streams into media files.
>
> MARQ is not designed to circumvent subscriptions or other restrictions put in place by music streaming platforms. If the service demands that you have a valid subscription in order to play back their tracks, so will MARQ.
>
> Features aimed at ripping, downloading, distributing, or gaining access to protected streaming content are out of scope for the project.

## Installation

Builds are published on the [releases page](https://github.com/marcaroon/marq/releases/latest).

### From source

MARQ is a Cargo workspace built with the toolchain pinned in `rust-toolchain.toml`.
`crates/widevine` compiles C++, so a C++ compiler is needed too.

```sh
cargo run --locked --package marq
```

### Nix

```nix
inputs.marq.url = "github:marcaroon/marq";
```

Install `inputs.marq.packages.${system}.default`, or configure it with the NixOS or Home Manager
module under `programs.marq`:

```nix
{ inputs, ... }: {
  imports = [ inputs.marq.nixosModules.default ]; # NixOS
  # imports = [ inputs.marq.homeModules.default ]; # Home Manager
  programs.marq = {
    enable = true;
    settings = {
      general.provider = "youtube";
      playback.gapless = true;
      appearance.theme = "dark";
    };
  };
}
```

Building on macOS needs Xcode added to the Nix store, because the shaders compile with Apple's
Metal compiler.

## Translations

<!-- i18n:start -->

| Language | Translated | Coverage |
| --- | --- | --- |
| English (`en-US`) | 1693/1693 | 100% |
| Deutsch (`de`) | 1427/1693 | 84% |
| Español (`es`) | 1673/1693 | 99% |
| Català (`ca`) | 1434/1693 | 85% |
| Français (`fr`) | 1401/1693 | 83% |
| Italiano (`it`) | 1401/1693 | 83% |
| Bahasa Indonesia (`id`) | 1687/1693 | 100% |
| 日本語 (`ja`) | 1401/1693 | 83% |
| 한국어 (`ko`) | 1693/1693 | 100% |
| Русский (`ru`) | 1478/1693 | 87% |
| Українська (`uk`) | 1420/1693 | 84% |
| Polski (`pl`) | 1401/1693 | 83% |
| Čeština (`cs`) | 1502/1693 | 89% |
| Português (Brasil) (`pt-BR`) | 1401/1693 | 83% |
| Português (Portugal) (`pt-PT`) | 1401/1693 | 83% |
| 简体中文 (`zh-CN`) | 1401/1693 | 83% |
| 繁體中文 (`zh-TW`) | 1672/1693 | 99% |
| Türkçe (`tr`) | 1693/1693 | 100% |
| Shqip (`sq`) | 1401/1693 | 83% |
| Tiếng Việt (`vi`) | 1401/1693 | 83% |
| فارسی (`fa`) | 1687/1693 | 100% |

<!-- i18n:end -->

## Credits

MARQ is a fork of [Sonora](https://github.com/sonorahq/sonora), the native music streaming client
by the Sonora contributors, and keeps its history and licence. It is built with the help of some
incredible open-source projects, including:

- [Zed](https://github.com/zed-industries/zed) — provides `gpui`, the native Rust rendering stack.
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — certain YouTube ideas implemented in
  [ytmusic-rs](https://github.com/marcaroon/ytmusic-rs).

What MARQ sends over the network, and to whom, is described in the
[privacy policy](docs/PRIVACY.md).

## License

Copyright (C) 2026 marcaroon.\
Based on Sonora, Copyright (C) 2026 Sonora Contributors.

MARQ is free software, released under the [GNU General Public License version
3 or later](COPYING).

MARQ is an unofficial client.

The binary also embeds the [Inter](https://github.com/rsms/inter) typeface (SIL
Open Font License 1.1) and four interchangeable icon sets:
[Lucide](https://lucide.dev) (ISC), [Iconoir](https://iconoir.com) (MIT),
[Remix Icon](https://remixicon.com) 4.8.0 (Apache 2.0) and the
[Solar](https://www.figma.com/community/file/1166831539721848736) Linear set
(CC BY 4.0, by 480 Design). Each pack keeps its licence beside its files in
`assets/icons`. [`docs/THIRD-PARTY.md`](docs/THIRD-PARTY.md) lists every bundled dependency.
