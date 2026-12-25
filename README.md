# Timely for Linux Desktop Timer & Stopwatch

**Timely is a lightweight Linux desktop countdown timer and stopwatch** with a floating, always-on-top GTK window. Install it once as a normal system application, then launch it from your desktop Applications menu or by typing timely in Terminal.

This is the official public download hub for Timely Linux releases. The application source code is maintained separately.

## Install Timely

On 64-bit Debian/Ubuntu-based Linux (including Kali Linux), run this command as your normal user:

~~~bash
curl -fsSL https://raw.githubusercontent.com/aneesulrehman165/timely-timer-downloads/main/install.sh | sh
~~~

The installer downloads the latest published amd64 Debian package, verifies it against SHA256SUMS.txt, and installs it using APT. It does not download or expose the private application source code.

**Important:** The first public GitHub Release has not been published yet. Until it is available, the installer will stop with a clear message rather than downloading an unverified or outdated package. Check the [Timely Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).

You can also install manually: download the DEB and SHA256SUMS.txt from the Releases page, then run:

~~~bash
sha256sum -c SHA256SUMS.txt
sudo apt install ./timely_VERSION_amd64.deb
~~~

After installation, Timely appears in the Applications menu and can be launched with timely from Terminal. The application is installed system-wide; you do not need to keep the downloaded DEB or double-click it every time.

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

The Debian package includes the Timely application icon and desktop launcher, four DS Digital font variants, and eight sound effects. Fonts are registered system-wide during installation.

The sound effects use the system paplay command and need a working PulseAudio or PipeWire Pulse-compatible audio session.

## Supported Linux environment

The current package targets **64-bit Debian/Ubuntu-based Linux (amd64)** with the required GTK 3 and GtkLayerShell packages available through APT.

Timely uses its native GTK 3 Linux implementation. It currently selects the X11 GTK backend, so it runs in an X11 session or through XWayland in a Wayland desktop session; it is not a native Wayland-only application.

### Global keyboard shortcuts

Timely reads Linux keyboard input devices for its Super-key shortcuts. Some distributions restrict regular-user access to /dev/input/event*. The timer window remains usable without that permission, but global shortcuts may not work. The package does not automatically grant broad keyboard-device access.

## Updates and saved data

Run the same installer command again to install the latest published release. Timer/stopwatch state is stored in:

~~~text
~/.local/share/timely/state/state.ini
~~~

Logs are stored in:

~~~text
~/.local/state/timely/logs/
~~~

The package preserves user data when the application is uninstalled.

To remove the application:

~~~bash
sudo apt remove timely
~~~

This does not delete timer state or logs from your home directory.

## Verify a download manually

Each release includes SHA256SUMS.txt. In the directory containing the downloaded package and checksum file, run:

~~~bash
sha256sum -c SHA256SUMS.txt
~~~

Download Timely only from this repository's official [Releases page](https://github.com/aneesulrehman165/timely-timer-downloads/releases).

## Bug reports and feedback

[Open an issue](https://github.com/aneesulrehman165/timely-timer-downloads/issues) and include the Timely version, Linux distribution, desktop environment/session type, CPU architecture, and steps to reproduce. Remove personal information from logs before sharing them.

## Project links

- **Linux downloads:** [Timely Releases](https://github.com/aneesulrehman165/timely-timer-downloads/releases)
- **Issues and feedback:** [Report a problem](https://github.com/aneesulrehman165/timely-timer-downloads/issues)
- **Project owner:** [aneesulrehman165](https://github.com/aneesulrehman165)

---

**Search terms:** Timely Linux, Debian timer app, Ubuntu timer app, Linux countdown timer, floating timer for Linux, Linux stopwatch, GTK desktop timer, Linux desktop application, productivity timer, always-on-top timer.
