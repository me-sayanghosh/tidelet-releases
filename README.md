![Tidelet: a small dark island with music and a question from Claude Code, over a dusk sky](banner.png)

# Tidelet releases

Downloads for Tidelet, a small island that floats on your desktop. It shows your music, your AI tools, your calls and
your day, and you can put it anywhere on the screen. For Windows, macOS and Linux.

**[Download](https://github.com/me-sayanghosh/tidelet-releases/releases/latest)** ·
[Guide](GUIDE.md) ·
[Website](https://tidelet.pages.dev/)

## Install

| System | File | Then |
|---|---|---|
| Windows 10 or 11, 64-bit | [Tidelet-setup.exe](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/Tidelet-setup.exe) | Open it. If Windows says it protected your PC, click **More info**, then **Run anyway** |
| macOS 13 or later, Apple silicon and Intel | [Tidelet.dmg](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/Tidelet.dmg) | Drag Tidelet onto Applications and open it. macOS stops it the first time: open **System Settings, Privacy & Security** and click **Open Anyway** |
| Debian, Ubuntu, Mint | [tidelet-amd64.deb](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-amd64.deb) · [arm64](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-arm64.deb) | `sudo apt install ./tidelet-amd64.deb` |
| Fedora, openSUSE | [tidelet-x86_64.rpm](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-x86_64.rpm) · [aarch64](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-aarch64.rpm) | `sudo dnf install ./tidelet-x86_64.rpm` |
| Any other Linux | [tar.gz](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-linux-x86_64.tar.gz) · [aarch64](https://github.com/me-sayanghosh/tidelet-releases/releases/latest/download/tidelet-linux-aarch64.tar.gz) | Unpack it and run `install.sh`. It needs no root |

Windows and macOS warn because the programs are not signed by Microsoft or Apple, which costs money every year.

## Check a download

Each release lists the SHA-256 of its files in `SHA256SUMS`. With it beside your download:

```sh
shasum -a 256 --ignore-missing -c SHA256SUMS
```

On Windows, compare it with what `certutil -hashfile Tidelet-setup.exe SHA256` says.

## Tested

Each release is [installed and used on real Windows, macOS and Ubuntu machines](.github/workflows/try.yml) of GitHub
before it becomes the newest one. The pictures of that are kept with each run.

## Something is off?

Look at [the end of the guide](GUIDE.md#when-something-is-off), then please
[open an issue](https://github.com/me-sayanghosh/tidelet-releases/issues).

This repository holds only the downloads; the source is elsewhere.
