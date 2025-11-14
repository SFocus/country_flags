# Country Flags

A Flutter package for displaying country flags with customizable shapes and aspect ratios. Supports auto-updates from the [lipis/flag-icons](https://github.com/lipis/flag-icons) repository.

## Features

- Display country flags using ISO 3166-1 alpha-2 (e.g., "US") or alpha-3 (e.g., "USA") codes
- Multiple flag shapes: rectangle, circle, rounded rectangle
- Multiple aspect ratios: 4:3 (traditional) and 1:1 (square)
- Customizable dimensions and border radius
- SVG rendering for crisp display at any size
- Easy flag updates from the official flag-icons repository
- Comprehensive example app

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  country_flags: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## Usage

### Basic Example

```dart
import 'package:country_flags/country_flags.dart';

// Simple flag display
CountryFlag(countryCode: 'US')

// With custom height
CountryFlag(
  countryCode: 'GB',
  height: 100,
)
```

### Shape Examples

```dart
// Rectangular flag (default)
CountryFlag(
  countryCode: 'FR',
  height: 60,
  shape: FlagShape.rectangle,
)

// Rounded rectangle
CountryFlag(
  countryCode: 'DE',
  height: 60,
  shape: FlagShape.roundedRectangle,
  borderRadius: 12,
)

// Circular flag (recommended with 1:1 ratio)
CountryFlag(
  countryCode: 'IT',
  height: 60,
  shape: FlagShape.circle,
  aspectRatio: FlagAspectRatio.ratio1x1,
)
```

### Aspect Ratio Examples

```dart
// Traditional 4:3 ratio (default)
CountryFlag(
  countryCode: 'ES',
  height: 60,
  aspectRatio: FlagAspectRatio.ratio4x3,
)

// Square 1:1 ratio (perfect for circles)
CountryFlag(
  countryCode: 'ES',
  height: 60,
  aspectRatio: FlagAspectRatio.ratio1x1,
)
```

### Alpha-3 Country Codes

```dart
// Both alpha-2 and alpha-3 codes work
CountryFlag(countryCode: 'US')  // alpha-2
CountryFlag(countryCode: 'USA') // alpha-3

// Case insensitive
CountryFlag(countryCode: 'gb')
CountryFlag(countryCode: 'GB')
CountryFlag(countryCode: 'GBR')
```

## Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `countryCode` | `String` | required | ISO 3166-1 alpha-2 or alpha-3 country code |
| `height` | `double?` | null | Height of the flag widget |
| `width` | `double?` | null | Width of the flag widget |
| `shape` | `FlagShape` | `FlagShape.rectangle` | Shape of the flag display |
| `aspectRatio` | `FlagAspectRatio` | `FlagAspectRatio.ratio4x3` | Aspect ratio of the source SVG |
| `borderRadius` | `double` | 8.0 | Border radius (only for rounded rectangle) |
| `fit` | `BoxFit` | `BoxFit.cover` | How the flag should be inscribed |

## Updating Flags

To download or update flag SVG files from the flag-icons repository:

```bash
# Download all flags
dart run tool/setup.dart

# Or run scripts individually:
dart run tool/download_flags.dart
dart run tool/generate_constants.dart
```

This will:
1. Download all flag SVGs in both 4:3 and 1:1 aspect ratios
2. Generate Dart constants for country code validation
3. Update the alpha-3 to alpha-2 code mappings

## Supported Countries

This package supports all countries defined in ISO 3166-1, including:

- All UN member states
- Dependent territories
- Special areas of geographical interest
- The European Union (EU)

See the [ISO 3166-1 specification](https://en.wikipedia.org/wiki/ISO_3166-1) for the complete list.

## Example App

Run the example app to see all features in action:

```bash
cd example
flutter run
```

The example app demonstrates:
- All flag shapes (rectangle, rounded, circle)
- Both aspect ratios (4:3 and 1:1)
- Interactive controls to customize display
- Grid view of multiple countries
- Alpha-2 and alpha-3 code usage

## Package Structure

```
country_flags/
├── lib/
│   ├── country_flags.dart          # Main library export
│   └── src/
│       ├── flag_shape.dart         # Shape and ratio enums
│       ├── flags/
│       │   └── country_codes.dart  # Generated constants
│       ├── utils/
│       │   └── asset_helper.dart   # Asset path utilities
│       └── widgets/
│           └── country_flag.dart   # Main widget
├── flag_source/
│   ├── 4x3/                        # 4:3 ratio SVG flags
│   └── 1x1/                        # 1:1 ratio SVG flags
├── tool/
│   ├── setup.dart                  # One-command setup
│   ├── download_flags.dart         # Download script
│   └── generate_constants.dart     # Code generation
└── example/                        # Example Flutter app
```

## Clean Code Practices

This package follows Flutter best practices:

- **Immutable widgets**: All widgets are immutable with const constructors
- **Clear documentation**: Comprehensive inline documentation and examples
- **Type safety**: Strong typing throughout
- **Error handling**: Graceful handling of invalid country codes
- **Performance**: Efficient SVG rendering with flutter_svg
- **Maintainability**: Easy updates with automated scripts
- **Testing ready**: Structure supports unit and widget testing

## Dependencies

- `flutter_svg`: ^2.0.10+1 - For SVG rendering
- `http`: ^1.1.0 (dev) - For downloading flags
- `path`: ^1.8.0 (dev) - For path manipulation

## Credits

Flag SVG files are sourced from the excellent [lipis/flag-icons](https://github.com/lipis/flag-icons) repository.

## License

This package is licensed under the MIT License. See the LICENSE file for details.

The flag SVG files are from the flag-icons project and are licensed under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Workflow

1. Clone the repository
2. Run `dart run tool/setup.dart` to download flags
3. Make your changes
4. Run tests: `flutter test`
5. Run the example: `cd example && flutter run`
6. Submit a PR

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for a list of changes in each version.

## Support

If you find this package helpful, please give it a star on GitHub!

For issues or feature requests, please use the [GitHub issue tracker](https://github.com/yourusername/country_flags/issues).
