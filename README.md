# Timely — Floating Countdown Timer & Stopwatch for Windows, macOS and Linux

**Timely is a lightweight desktop countdown timer and stopwatch** with a floating, always-on-top window, keyboard shortcuts, and remembered timer and window state. It is designed to keep your time visible while you work, study, code, or attend to other tasks.

This repository is the **public download and release hub** for Timely's packaged applications. The application source code is maintained separately.

## Downloads

**Download packages will appear in [GitHub Releases](https://github.com/aneesulrehman165/timely-timer-downloads/releases) as platform builds are published.** No installer is available in this repository yet.

Planned release formats:

| Platform | Planned package | Notes |
| --- | --- | --- |
| Windows 10 / 11 | `.exe` installer | Desktop installation with Start Menu shortcut |
| macOS 12 or later | `.dmg` disk image | Separate Intel and Apple Silicon builds |
| Linux | `.deb` and `.rpm` packages | Native packages for supported distributions |

Check the release notes for supported operating-system versions, CPU architecture, installation steps, and known limitations before installing a build.

## Timely features

- **Floating, always-on-top timer:** Keep the countdown visible above ordinary application windows.
- **Countdown timer and stopwatch:** Switch between timing modes.
- **Custom countdown duration:** Set a duration from 1 second up to 16 hours, 39 minutes.
- **Quick time adjustment:** Use plus and minus controls to change the timer by one minute.
- **Keyboard shortcuts:** Show or hide the window, pause or resume, reset, and switch modes.
- **Accelerated adjustment:** Hold the Meta key with Up or Down to adjust timer minutes faster.
- **Completion alert:** A repeating alarm appears when the countdown finishes, with Done and Reset actions.
- **Visual countdown feedback:** The display blinks red during the final ten seconds.
- **Movable and resizable window:** Drag the timer or use its resize grip.
- **Remembered state:** Timely saves timer state and window position between launches.

Shortcut behavior and system-permission requirements can vary by operating system. Consult the release notes for platform-specific details.

## Supported platforms

### Windows

Timely supports Windows 10 and Windows 11. The Windows application uses Python with Tcl/Tk support, and global keyboard shortcuts use the platform's keyboard-hook support. The published Windows installer will include the application runtime needed for its packaged build.

### macOS

Timely targets macOS 12 and later. Global shortcuts may require permission under **System Settings → Privacy & Security → Accessibility / Input Monitoring**. The timer interface can be used without global-shortcut permission.

### Linux

Timely has a separate native GTK 3 desktop implementation. Its current installation and runtime requirements include GTK, GTK Layer Shell, PyGObject, and evdev-related support. Package availability and desktop-session compatibility depend on the Linux distribution and environment; check the release notes for the tested distributions.

## Installation and updates

1. Open the [Timely Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).
2. Choose the newest release asset that matches your operating system and CPU architecture.
3. Read the release notes and follow the installation instructions for that package.
4. To update, install the newer release using its published update instructions.

Until the first packaged release is published, there are no public binary downloads here.

## Keyboard shortcuts

| Action | Windows | macOS |
| --- | --- | --- |
| Show / hide Timely | Windows key + `\`` or `T` | Command + `\`` or `T` |
| Pause / resume | Windows key + Enter | Command + Enter |
| Reset | Windows key + Backspace | Command + Backspace |
| Switch timer / stopwatch | Windows key + Esc | Command + Esc |
| Adjust minutes faster | Hold Windows key + Up / Down | Hold Command + Up / Down |

On Windows, **Meta** means the Windows key. On macOS, **Meta** means Command. Linux shortcut bindings are handled by the Linux implementation and may depend on the desktop environment and input permissions.

## Release verification

Published releases should include SHA-256 checksums so downloaded packages can be checked for accidental corruption. Always download assets from this repository's official [Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).

## Bug reports and feedback

Found an issue with a published build? [Open an issue](https://github.com/aneesulrehman165/timely-timer-downloads/issues) and include:

- Timely version and downloaded asset name.
- Operating-system version and CPU architecture.
- Steps to reproduce the problem.
- Any relevant error message or log excerpt (remove personal information first).

## Project links

- **Downloads:** [Timely GitHub Releases](https://github.com/aneesulrehman165/timely-timer-downloads/releases)
- **Issues and feedback:** [Report a problem](https://github.com/aneesulrehman165/timely-timer-downloads/issues)

---

**Search terms:** Timely desktop timer, floating countdown timer, always-on-top timer, desktop stopwatch, Windows timer app, macOS timer app, Linux GTK timer, productivity timer, keyboard shortcut timer.
