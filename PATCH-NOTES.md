# Local patch: XApp / StatusNotifier support

This build contains a patch for Cinnamon 6.x.

## Why

Cinnamon 6 no longer exposes `Main.indicatorManager`. The upstream applet
(version 1.22) only handled legacy XEmbed tray icons, so on Cinnamon 6.x it
showed no icons and the collapse button stayed in the "No icons to hide/reveal"
state. Most modern tray icons use the StatusNotifier/AppIndicator (SNI)
protocol instead.

## What changed

- Added `4.0/XAppStatusIcon.js`, adapted from Cinnamon's
  `xapp-status@cinnamon.org` applet.
- `4.0/applet.js` now creates an `XApp.StatusIconMonitor` and wraps SNI icon
  actors in the applet's existing collapse containers.
- New SNI icons are hidden by default, so the applet behaves like a normal
  collapsible tray out of the box.
- Fixed the applet's panel-icon-size handler, which referenced the removed
  `Main.indicatorManager`.
- Bumped `metadata.json` version to `1.24` and added Cinnamon 5/6/6.8 version
  entries.

## Cinnamon 6.8 / Wayland compatibility

Cinnamon 6.8 removed `PopupMenu.PopupMenuFactory` and continued to run the
shell on Wayland without a legacy `TrayManager`. The following changes keep the
applet loading and working there:

- Construct the legacy `IndicatorMenuFactory` only when
  `PopupMenu.PopupMenuFactory` exists.
- Guard `Main.statusIconDispatcher` calls with its `_traymanager` check and
  skip legacy XEmbed icon registration when it is absent (Wayland).
- Guard `Main.indicatorManager` accesses in the fallback code.
- Port the current `xapp-status@cinnamon.org` icon wrapper fixes into
  `4.0/XAppStatusIcon.js` (resource-scale changes, file/GFileIcon handling,
  label/tooltip safety, and focus handling on click).
- Export local module classes with `var` and avoid removing actors that are
  not parented, removing GJS/Clutter startup warnings.
- Verified on Cinnamon 6.8.7 (Wayland): SNI icons are listed, the collapse
  arrow toggles the tray, and the applet reloads cleanly.

## Important

Only one tray applet should be active. `xapp-status@cinnamon.org` must be
disabled; this patched applet replaces it. Do not enable the stock System Tray
applet or XApp Status Applet alongside it.

To keep some icons visible while the tray is collapsed, right-click the
expand/collapse arrow, open "Active applications", and toggle those icons on.

## Default behaviour

`HIDE_NEW_XAPP_ICONS` in `4.0/applet.js` is set to `true`. This means icons
that have not been seen before are placed in the collapsed section. Existing
per-icon choices in the applet settings are preserved.
