# Timely for Linux — Native Debian Package, Desktop Timer & Stopwatch

**Timely is a lightweight Linux desktop countdown timer and stopwatch** with a floating, always-on-top GTK window. Install it once as a normal system application, then launch it from your desktop Applications menu or by typing `timely` in Terminal.

This is the official public download hub for Timely Linux releases. The application source code is maintained separately.

## Download Timely for Linux

The planned public release is a native **Debian package (`.deb`) for 64-bit x86 Linux (amd64)**.

The first compiled Linux amd64 Debian package has been built and passed automated APT installation and desktop-launch tests. **The public GitHub Release upload is still pending**, so there is not yet a public release asset to download. The `.deb` package and its SHA-256 checksum will be attached to the [Timely Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases) when the first release is published.

Windows and macOS packages are not part of the current release scope.

## Install once, launch from your Applications menu

After downloading the `.deb` package, open Terminal in its download folder and run:

```bash
sudo apt install ./timely_VERSION_amd64.deb
```

APT installs the package and resolves its system dependencies. After installation:

- Open your desktop **Applications** menu and search for **Timely**.
- Or launch it from Terminal with `timely`.
- No need to keep the downloaded `.deb` file or double-click it every time.

The package installs the application under `/opt/timely`, a desktop-menu entry, the Timely icon, the `/usr/bin/timely` launcher, system-wide DS Digital fonts, and all bundled Linux sound effects.

## Features

- **Floating countdown timer:** Keep the countdown visible above ordinary application windows.
- **Stopwatch mode:** Switch between countdown and elapsed-time tracking.
- **Custom duration:** Set a countdown from 1 second up to 16 hours, 39 minutes.
- **Quick minute controls:** Increase or decrease the remaining time in one-minute steps.
- **Global keyboard shortcuts:** Show or hide Timely, pause or resume, reset, and switch between modes.
- **Accelerated adjustment:** Hold Super with Up or Down to adjust timer minutes faster.
- **Completion alarm:** A repeating alert appears when the countdown finishes, with Done and Reset actions.
- **Final-seconds feedback:** The display blinks red during the final ten seconds.
- **Movable and resizable window:** Drag the floating timer or use its resize grip.
- **Remembered state:** Timer mode and window position are saved between launches.

## Included artwork and sound effects

The Debian package carries the original Linux assets from the Timely project:

- Four DS Digital font variants: regular, bold, italic, and bold italic.
- Eight bundled sound effects: adjust, alarm, pause, play, reset, start, switch-to-stopwatch, and switch-to-timer.
- A Timely application icon and desktop launcher.

The fonts are registered system-wide during installation. Sound effects use the system `paplay` command and need a working PulseAudio or PipeWire Pulse-compatible audio session.

## Supported Linux environment

The first package targets **64-bit Debian/Ubuntu-based Linux (amd64)** with the required GTK 3 and GtkLayerShell packages available through APT.

Timely uses its native GTK 3 Linux implementation. The current application selects the X11 GTK backend, so it runs in an X11 session or through XWayland in a Wayland desktop session; it is not a native Wayland-only application.

### Global keyboard shortcuts

Timely reads Linux keyboard input devices for its Super-key shortcuts. Some distributions restrict regular-user access to `/dev/input/event*`. The timer window remains usable without that permission, but global shortcuts may not work. The package does not automatically grant broad keyboard-device access.

## Updates and saved data

To update, install the newer `.deb` package using the same APT command:

```bash
sudo apt install ./timely_NEW_VERSION_amd64.deb
```

Timer/stopwatch state is stored in:

```text
~/.local/share/timely/state/state.ini
```

Logs are stored in:

```text
~/.local/state/timely/logs/
```

The package preserves user data when the application is uninstalled. It also includes a one-time migration path for saved state from the previous source-based Linux installation.

To remove the application:

```bash
sudo apt remove timely
```

This does not delete timer state or logs from your home directory.

## Verify a download

Each release should include `SHA256SUMS.txt`. From the directory containing the downloaded package and checksum file, run:

```bash
sha256sum -c SHA256SUMS.txt
```

Download Timely only from this repository's official [Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).

## Bug reports and feedback

[Open an issue](https://github.com/aneesulrehman165/timely-timer-downloads/issues) and include:

- Timely version and downloaded package name.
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

**Search terms:** Timely Linux, Debian timer app, Ubuntu timer app, Linux countdown timer, floating timer for Linux, Linux stopwatch, GTK desktop timer, Linux desktop application, productivity timer, always-on-top timer.
