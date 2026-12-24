# Timely for Linux — Floating Countdown Timer & Stopwatch

**Timely is a lightweight Linux desktop countdown timer and stopwatch with a floating, always-on-top window.** It keeps the timer visible while you work, study, code, or use other desktop applications.

This is the **official public download hub** for Timely Linux releases. The application source code is maintained in a separate private repository.

## Download Timely for Linux

**The first Linux x86_64 AppImage has been built and passed an automated launch smoke test.** It is ready for publication; the public GitHub Release is still pending. Once published, the package and its SHA-256 checksum will appear on the [Timely Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases). Windows and macOS packages are not part of the current release scope.

When a release is available, download:

- `Timely-x86_64.AppImage` — the Linux desktop application.
- `SHA256SUMS.txt` — checksum file for verifying the download.

## Features

- **Floating countdown timer:** Keep a compact timer above ordinary application windows.
- **Stopwatch mode:** Switch between countdown and elapsed-time tracking.
- **Custom duration:** Set a countdown from 1 second up to 16 hours, 39 minutes.
- **Quick minute controls:** Increase or decrease the remaining time in one-minute steps.
- **Keyboard shortcuts:** Show or hide Timely, pause or resume, reset, and switch between timer and stopwatch modes.
- **Accelerated adjustment:** Hold the Super key with Up or Down to adjust timer minutes faster.
- **Completion alarm:** A repeating alert appears when the countdown finishes, with Done and Reset actions.
- **Final-seconds indicator:** The countdown display blinks red during its final ten seconds.
- **Movable and resizable window:** Drag the overlay or use its resize grip.
- **Saved state:** Timely remembers the timer mode and window position between launches.

## Linux compatibility

The first planned public binary is for **64-bit x86 Linux (x86_64 / AMD64)**.

Timely's Linux implementation uses GTK 3. The AppImage is built on Ubuntu 22.04 to provide a conservative runtime baseline. It is intended for modern Linux desktop distributions with compatible glibc and GTK runtime support.

The current Linux application selects the X11 GTK backend. It can therefore run in an X11 desktop session or through XWayland in a Wayland session; it is not a native Wayland-only build.

### Keyboard shortcut permissions

Global keyboard shortcuts use Linux input devices. On some distributions, the current user may not have permission to read `/dev/input/event*` devices by default. The timer interface can still be used without those permissions, but global shortcuts may be unavailable. Do not change system input permissions unless you understand the security implications of granting keyboard-device access.

### Sound

Timely uses the system `paplay` command for sound effects. If a compatible PulseAudio/PipeWire playback command is not available, the timer interface can still run but sound effects may not play.

## Install and run

Once the first Linux release is published:

1. Download `Timely-x86_64.AppImage` from [GitHub Releases](https://github.com/aneesulrehman165/timely-timer-downloads/releases).
2. Make the file executable:
   ```bash
   chmod +x Timely-x86_64.AppImage
   ```
3. Run it:
   ```bash
   ./Timely-x86_64.AppImage
   ```

If the system does not support AppImage FUSE mounting, try the AppImage extraction mode:

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./Timely-x86_64.AppImage
```

Read the release notes for exact compatibility details and known limitations before installing a build.

## Keyboard shortcuts

| Action | Shortcut |
| --- | --- |
| Show / hide Timely | Super + Grave or Super + T |
| Pause / resume | Super + Enter |
| Reset | Super + Backspace |
| Switch timer / stopwatch | Super + Esc |
| Adjust timer minutes faster | Hold Super + Up / Down |

Shortcut availability depends on user access to Linux input devices and the desktop environment.

## Verify a download

Each published release should include `SHA256SUMS.txt`. From the directory containing the downloaded files, run:

```bash
sha256sum -c SHA256SUMS.txt
```

Only download Timely builds from this repository's official [Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).

## Bug reports and feedback

Found a problem with a published Linux build? [Open an issue](https://github.com/aneesulrehman165/timely-timer-downloads/issues) and include:

- Timely version and downloaded asset name.
- Linux distribution and version.
- Desktop environment and session type (X11 or Wayland/XWayland).
- CPU architecture.
- Steps to reproduce and relevant error messages.

Remove personal information from logs before sharing them.

## Project links

- **Linux downloads:** [Timely Releases](https://github.com/aneesulrehman165/timely-timer-downloads/releases)
- **Issues and feedback:** [Report a problem](https://github.com/aneesulrehman165/timely-timer-downloads/issues)
- **Project owner:** [aneesulrehman165](https://github.com/aneesulrehman165)

---

**Search terms:** Timely Linux, Linux countdown timer, floating timer for Linux, always-on-top timer, Linux stopwatch, desktop timer AppImage, GTK timer, productivity timer for Linux, X11 countdown timer.
