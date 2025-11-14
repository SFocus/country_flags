# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-14

### Added
- Initial release of country_flags package
- `CountryFlag` widget for displaying country flags
- Support for ISO 3166-1 alpha-2 and alpha-3 country codes
- Three flag shapes: rectangle, circle, and rounded rectangle
- Two aspect ratios: 4:3 (traditional) and 1:1 (square)
- Customizable dimensions (height, width)
- Customizable border radius for rounded rectangles
- SVG rendering using flutter_svg
- Automated flag download script from lipis/flag-icons repository
- Automated Dart constants generation script
- Comprehensive example app demonstrating all features
- Full documentation and README
- Support for 250+ countries and territories
- Case-insensitive country code handling
- Graceful error handling for invalid codes

### Dependencies
- flutter_svg: ^2.2.2 for SVG rendering
- http: ^1.6.0 (dev) for flag downloads
- path: ^1.9.1 (dev) for path utilities
- flutter_lints: ^6.0.0 (dev) for code quality

## [Unreleased]

