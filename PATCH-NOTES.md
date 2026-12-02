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
- Bumped `metadata.json` version to `1.23` and added Cinnamon 5/6 version
  entries.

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
