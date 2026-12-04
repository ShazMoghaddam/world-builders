# Changelog

All notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

These changes affect the repo and the web build only. The Android app is unchanged.

### Changed
- README rewritten: the default Flutter text is replaced with what the game is, its zones and features, how it's built and how to add questions.
- Web build now uses the World Builders name, description, colours and icon instead of the Flutter defaults.
- Word documents moved to `docs/` and store images to `store/`. `README.docx` was removed because the README now covers it.

### Added
- A test that checks all 420 questions are valid. It replaces Flutter's default counter test, which didn't match this app.
- CI that runs `flutter analyze` and `flutter test` and checks links, plus a banner, a social preview, Dependabot for GitHub Actions and this changelog.

## [1.0.1] - 2026-10-26

### Added
- First public release: four learning zones with 420 questions, town building, Daily Bingo, streaks, avatars and offline play.

[Unreleased]: https://github.com/ShazMoghaddam/world-builders/compare/v1.0.1...HEAD
[1.0.1]: https://github.com/ShazMoghaddam/world-builders/releases/tag/v1.0.1
