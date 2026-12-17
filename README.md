# Collapsible Systray for Cinnamon 6

A patched build of [Collapsible Systray](https://github.com/Feuerfuchs/Collapsible-Systray-Cinnamon-Applet)
that works on modern Cinnamon (tested on **Cinnamon 6.6.9 on X11** and
**Cinnamon 6.8.7 on Wayland**).

The upstream applet only handled legacy XEmbed tray icons. Cinnamon 6 moved
normal application tray icons to the StatusNotifier / AppIndicator (SNI)
protocol, so the upstream applet showed no icons and its collapse button stayed
in the “No icons to hide/reveal” state.

This version adds SNI support by using `XApp.StatusIconMonitor`, with icon
handling adapted from Cinnamon's own `xapp-status@cinnamon.org` applet.

## Features

- Collapsible tray for StatusNotifier (SNI) icons on Cinnamon 6.x
- Click the arrow to expand/collapse the tray
- New icons are hidden by default, so it works like a normal collapsible tray
  immediately
- Right-click → **Active applications** to keep selected icons always visible
- Optional expand-on-hover / collapse-on-leave
- Configurable animations, icon padding, sort order and expand/collapse icons

## Compatibility

- Tested with Cinnamon 6.6.9 (X11) and Cinnamon 6.8.7 (Wayland)
- The applet is multiversion: Cinnamon 6.x uses the patched `4.0` files
- Older Cinnamon versions use the original `3.2` files
- Cinnamon 6.8 removed `PopupMenu.PopupMenuFactory` and
  `Main.indicatorManager`; the applet loads without those legacy APIs and
  guards the XEmbed tray path when the compositor has no `TrayManager`
  (Wayland)
- On Wayland, SNI icons are provided by `XApp.StatusIconMonitor` (the same
  mechanism used by Cinnamon's `xapp-status@cinnamon.org` applet)

## Installation

### Script

```bash
git clone https://github.com/TheAliasAlias/collapsible-systray-cinnamon6.git
cd collapsible-systray-cinnamon6
./install.sh
```

### Manual

Copy the applet folder into your local Cinnamon applets directory:

```bash
mkdir -p ~/.local/share/cinnamon/applets
cp -a collapsible-systray@feuerfuchs.eu ~/.local/share/cinnamon/applets/
```

Then open **Menu → Preferences → Applets**, find **Collapsible Systray** and add
it to the panel. If it does not appear, restart Cinnamon with `Ctrl+Alt+Esc`.

## Important: only one tray applet

Cinnamon should only have one tray applet active. Before enabling this applet,
remove/disable:

- **System Tray** (`systray@cinnamon.org`)
- **XApp Status Applet** (`xapp-status@cinnamon.org`)

This patched applet replaces both for the purpose of showing and collapsing
tray icons. Running them together can cause duplicate icons or panel
instability.

## Usage

- The tray starts expanded and automatically collapses after 5 seconds
  (`Startup collapse delay`).
- Click the arrow at the left edge of the tray to expand/collapse it.
- Right-click the arrow → **Active applications** → toggle icons on to keep
  them visible while the tray is collapsed.
- Right-click → **Configure…** for animation, hover and appearance settings.

## How it works

`4.0/applet.js` creates an `XApp.StatusIconMonitor` and wraps the SNI icon
actors in the applet's existing collapsed/shown containers. The icon wrapper is
in `4.0/XAppStatusIcon.js`, adapted from Cinnamon's `xapp-status@cinnamon.org`
applet, including its Cinnamon 6.8 HiDPI/resource-scale handling. The legacy
`Main.indicatorManager` / `PopupMenu.PopupMenuFactory` path is only used on
Cinnamon versions that still provide those APIs. Legacy XEmbed dispatcher calls
are guarded so the applet also loads when Cinnamon runs on Wayland without a
`TrayManager`.

See [PATCH-NOTES.md](PATCH-NOTES.md) for details.

## Credits

- Original applet: [feuerfuchs](https://github.com/Feuerfuchs/Collapsible-Systray-Cinnamon-Applet)
- XApp/SNI icon handling: Cinnamon's `xapp-status@cinnamon.org` applet
- Translations: see the `po/` directory and upstream project

## License

The upstream Collapsible Systray project does not declare a license. This
repository is a patch/fork of that code and does not assert a new license over
the upstream portions. `4.0/XAppStatusIcon.js` is adapted from Cinnamon's
`xapp-status@cinnamon.org` (Cinnamon is distributed under GPL-2.0-or-later).
See [NOTICE](NOTICE) for attribution details.
