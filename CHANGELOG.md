# Changelog for Sourceror v1.0

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.13.4](https://github.com/doorgan/sourceror/compare/v1.13.3...v1.13.4) (2026-12-30)


### Bug Fixes

* keep interpolated charlists after the @ operator ([#237](https://github.com/doorgan/sourceror/issues/237)) ([f501f33](https://github.com/doorgan/sourceror/commit/f501f33eed35039e4d32c5b3175dd5adc0b8c01b))

## [1.13.3](https://github.com/doorgan/sourceror/compare/v1.13.2...v1.13.3) (2026-12-27)


### Bug Fixes

* get_range/2 missing clause for blocks ([#235](https://github.com/doorgan/sourceror/issues/235)) ([357cfd4](https://github.com/doorgan/sourceror/commit/357cfd449f0977980b4576f13e37a5ee7dbaf14c))

## [1.13.2](https://github.com/doorgan/sourceror/compare/v1.13.1...v1.13.2) (2026-12-22)


### Bug Fixes

* convert charlists with non-ASCII characters to sigils ([#229](https://github.com/doorgan/sourceror/issues/229)) ([416ed0a](https://github.com/doorgan/sourceror/commit/416ed0a43b912987b4c4785db080d328c6cdc36f))
* keep escaped double quotes in charlists ([#230](https://github.com/doorgan/sourceror/issues/230)) ([5b4afd2](https://github.com/doorgan/sourceror/commit/5b4afd26f58f15614f1d1def306df71329019ecb))
* keep trailing comments after empty parentheses ([#234](https://github.com/doorgan/sourceror/issues/234)) ([88f972c](https://github.com/doorgan/sourceror/commit/88f972ce6cda51c3b943d1b624e08222da9e185f))
* range calculation for multi-letter sigils ([#233](https://github.com/doorgan/sourceror/issues/233)) ([04b2170](https://github.com/doorgan/sourceror/commit/04b2170fb7a17be786e35e4c8455f592e88926bf))

## [1.13.1](https://github.com/doorgan/sourceror/compare/v1.13.0...v1.13.1) (2026-12-16)


### Bug Fixes

* calculate ranges for bare range operators and empty charlists ([#225](https://github.com/doorgan/sourceror/issues/225)) ([58c2311](https://github.com/doorgan/sourceror/commit/58c2311b8e7a28d78729f9fef1585c20fd693677)), closes [#222](https://github.com/doorgan/sourceror/issues/222) [#223](https://github.com/doorgan/sourceror/issues/223)
* merge trailing comments after a literal ([#224](https://github.com/doorgan/sourceror/issues/224)) ([084642e](https://github.com/doorgan/sourceror/commit/084642e3df63894c0bd95453cfd06355e115e1a5)), closes [#221](https://github.com/doorgan/sourceror/issues/221)

## [1.13.0](https://github.com/doorgan/sourceror/compare/v1.12.4...v1.13.0) (2026-10-22)


### Bug Fixes

* return [] from find_all/3 when given nil ([#217](https://github.com/doorgan/sourceror/issues/217)) ([a8b334a](https://github.com/doorgan/sourceror/commit/a8b334a5e88af011f2186837cf410958ff41049d))


### Performance Improvements

* don't walk the children of closed nodes in get_end_position/2 ([#219](https://github.com/doorgan/sourceror/issues/219)) ([168ab54](https://github.com/doorgan/sourceror/commit/168ab546e0ed77b112782495e832f2e27d65955f))


### Miscellaneous Chores

* release 1.13.0 ([#220](https://github.com/doorgan/sourceror/issues/220)) ([220e877](https://github.com/doorgan/sourceror/commit/220e877f41bd73c34c06fb7d8e19587423627e89))

## [1.12.4](https://github.com/doorgan/sourceror/compare/v1.12.3...v1.12.4) (2026-10-11)


### Bug Fixes

* function?/3 missing clause ([#215](https://github.com/doorgan/sourceror/issues/215)) ([7c1736b](https://github.com/doorgan/sourceror/commit/7c1736b0e32b4a3c91008e9ddd539f461fc0574c))

## [1.12.3](https://github.com/doorgan/sourceror/compare/v1.12.2...v1.12.3) (2026-09-17)


### Bug Fixes

* properly calculate ranges for special atoms and docs ([#212](https://github.com/doorgan/sourceror/issues/212)) ([bdeb752](https://github.com/doorgan/sourceror/commit/bdeb752ace79bc9687d01999ce50c0730d9ff543))

## [1.12.2](https://github.com/doorgan/sourceror/compare/v1.12.1...v1.12.2) (2026-06-16)


### Bug Fixes

* make get_start_position return the default for nodes without metadata ([#210](https://github.com/doorgan/sourceror/issues/210)) ([df0cf31](https://github.com/doorgan/sourceror/commit/df0cf31770d0f2756c14d10f03a62d7f6fb6207c))

## [1.12.1](https://github.com/doorgan/sourceror/compare/v1.12.0...v1.12.1) (2026-06-16)


### Bug Fixes

* clear all sourceror compilation warnings ([#208](https://github.com/doorgan/sourceror/issues/208)) ([f5bcdf9](https://github.com/doorgan/sourceror/commit/f5bcdf9a0d6fb38bf3735f40fead7f046dfc4b37))


### Performance Improvements

* make compare_positions extract metadata once ([#206](https://github.com/doorgan/sourceror/issues/206)) ([7014665](https://github.com/doorgan/sourceror/commit/7014665d95310a02802d694d6771e470444126c0))

## [1.12.0](https://github.com/doorgan/sourceror/compare/v1.11.0...v1.12.0) (2026-03-06)


### Features

* add `Zipper.path_to_ancestor/2` and `Zipper.follow_path/2` ([#202](https://github.com/doorgan/sourceror/issues/202)) ([1f94431](https://github.com/doorgan/sourceror/commit/1f94431509e29068f7b4271ed20b920edf253855))

## [1.11.0](https://github.com/doorgan/sourceror/compare/v1.10.1...v1.11.0) (2026-02-20)


### Features

* allow removing root nodes in traverse_while ([#196](https://github.com/doorgan/sourceror/issues/196)) ([49f5c18](https://github.com/doorgan/sourceror/commit/49f5c1860c4ff0870cf9105d207f2a210e5ba71e))
* port Igniter.Code functions ([#198](https://github.com/doorgan/sourceror/issues/198)) ([e3cc41d](https://github.com/doorgan/sourceror/commit/e3cc41d48eb3f6647f89c09391cdb8861023af67))

## v1.10.1 (2026-01-26)

- [Sourceror] Fixed range calculation for charlists with concatenations.

## v1.10.0 (2025-05-08)

- [Sourceror.FastZipper] Added experimental high performance API for zippers.

## v1.9.0 (2025-04-11)

### 1. Enhancements

- [Sourceror.Zippper] Added `at_range/2` to jump to a zipper within the specified
  range

### 2. Bug fixes

- [Sourceror] Fixed range calculations for anonymous function (`fn`) nodes

## v1.8.2 (2025-04-3)

### 1. Enchancements

- [Sourceror] Allow passing `:formatter` to `to_string/2` to perform custom
  formatting.

## v1.8.0 (2025-03-31)

### 1. Enhancements

- [Sourceror] Allow passing `:line` and `:column` to `parse_string/2` and
  `parse_string!/2`

## v1.7.1 (2024-11-1)

### 1. Bug fixes

- [Sourceror.Zipper] Fixed `search_pattern/2` and `move_to_cursor/2` returning false
  positives in the presence of `__cursor__()`

## v1.7.0 (2024-10-29)

### 1. Enhancements

- [Sourceror.Zipper] Added `supertree/1`
- [Sourceror.Zipper] Changed most functions to accept and "pass-through" `nil` zippers
  instead of crashing to allow piping those functions.
- [Sourceror.Zipper] Show `#subtree root` when inspecting subtree zippers

## v1.6.0 (2024-08-12)

### 1. Enhancements

- [Sourceror.Zipper] Added `find_all/3`

## v1.5.0 (2024-07-23)

### 1. Enchancements

- [Sourceror] Added `strip_meta/1`
- [Sourceror.Zipper] Added `search_pattern/2`
- [Sourceror.Zipper] Added `at/2`
- [Sourceror.Zipper] Added `find_value/3`
- [Sourceror.Zipper] Allow updating the outer tree with `within/2`

## v1.4.0 (2024-06-24)

### 1. Enhancements

- [Sourceror.Zipper] Added `move_to_cursor/2` to move to the next node that matches a pattern

### 2. Bug fixes

- [Sourceror] Fixed `get_range` for qualified double calls like `Mod.fun()()`

## v1.3.0 (2024-06-14)

### 1. Enhancements

- [Sourceror] Converted patch and range maps into `Patch` and `Range` structs
- [Sourceror.Zipper] Added `within/2`
  last elemetn in a block
- [Sourceror.Zipper] Add `topmost` and `topmost_root`

### 2. Bug fixes

- [Sourceror] Fix range calculations for heredocs
- [Sourceror.Zipper] Fixed `remove/1` producing invalid AST when removing the
- [Sourceror.Zipper] Fixed match on empty children list in `down/1`

## v1.2.1 (2024-05-23)

### 1. Bug fixes

- [Sourceror] Fixed line/column metadata for map literals.

## v1.2.0 (2024-05-22)

### 1. Enhancements

- [Sourceror.Zipper] Added `subtree/1` to get a zipper for the current node.

## v1.1.0 (2024-05-09)

### 1. Bug fixes

- [Sourceror] Fix trailing comments being misplaced

## v1.0.3 (2024-04-12)

### 1. Bug fixes

- [Sourceror] Fix `Sourceror.get_range` for interpolation nodes inside
  strings and charlists

## v1.0.2 (2024-03-13)

### 1. Bug fixes

- [Sourceror] Fix `Sourceror.get_range` for binaries
- [Sourceror] Fix `Sourceror.get_range` for `do`/`end` blocks that have
  `end_of_expression` metadata

## v1.0.1 (2024-01-04)

### 1. Bug fixes

- [Sourceror] Fix `Sourceror.get_range` returning incorrect ranges for
  anonymous functions with empty bodies

## v1.0.0 (2023-12-28)

### 1. Bug fixes

- [Sourceror] Add support for Elixir 1.16

## v0.13.0 (2023-08-23)

The changelog for v0.14 releases can be found [in the 0.14
branch](https://github.com/doorgan/sourceror/blob/v0.14/CHANGELOG.md).
