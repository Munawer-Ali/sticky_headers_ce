# Changelog
## 0.5.1

* Screenshot on pub.dev and in the README, topics for pub.dev search.

## 0.5.0

* `StickyHeader.header` is optional, for items without a header (#8).

## 0.4.1

* Imports `package:flutter/widgets.dart` wherever Material isn't needed, so the package analyzes cleanly on Flutter 3.47+ (Material moving to `material_ui`) and still supports older Flutter versions.

## 0.4.0
First release as `sticky_headers_ce`, a maintained fork of `sticky_headers` 0.3.0+2.
  * Header position is computed during paint instead of layout, so headers no longer jump after `jumpTo`/`animateTo` (PR #72 by jaap aarts, fixes #67, #25).
  * Header taller than its content is sized correctly (PR #76 by akbarpulatov, fixes #75).
  * No 1-pixel gap above a stuck header at fractional scroll offsets (#83).
  * Empty header no longer reports `NaN` stuck amount (#64).
  * Use the view's device pixel ratio instead of `window`.
  * Requires Dart 3 / Flutter 3.10.

## 0.3.0+2
  * Move flutter_lints to dev_dependencies.

## 0.3.0+1
  * Update README.md

## 0.3.0
  * Updated to Flutter v3.0.0
  * Fixed pixel rounding issue for non-integer divisible devicePixelRatios.

## 0.2.0
  * Add Null Safety

## 0.1.8+1
  * Added New Flutter Community Banner.

## 0.1.8
  * Resolved endOfFrame/dispose race condition.

## 0.1.7+1 - 0.1.7+2
  * Updated authors.

## 0.1.7
  * Updated Docs.

## 0.1.6
  * Added Flutter Community Logo.

## 0.1.5
  * Moved package to [Flutter Community](https://github.com/fluttercommunity)

## 0.1.1 ~ 0.1.4
  * Improved readme, docs and formatting.

## 0.1.0
  * Initial version release
