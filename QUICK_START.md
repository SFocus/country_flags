# Quick Start Guide

Get started with the Country Flags package in 5 minutes!

## 1. Initial Setup

First, download the flag assets and generate the country code constants:

```bash
# Run the automated setup
dart run tool/setup.dart
```

This will:
- Download all flag SVGs from lipis/flag-icons (both 4:3 and 1:1 ratios)
- Generate country code constants and mappings
- Take about 2-3 minutes depending on your internet speed

## 2. Run the Example App

See all features in action:

```bash
cd example
flutter pub get
flutter run
```

The example app demonstrates:
- All three flag shapes
- Both aspect ratios
- Interactive controls
- Multiple countries in a grid

## 3. Use in Your Project

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  country_flags:
    path: ../country_flags  # or use pub.dev when published
```

Import and use:

```dart
import 'package:country_flags/country_flags.dart';

// Simple usage - displays as rectangle with 4:3 ratio by default
CountryFlag.fromCode('US')

// With customization - circle shape with 1:1 ratio
CountryFlag.fromCode(
  'GB',
  height: 80,
  shape: FlagShape.circle,
  aspectRatio: FlagAspectRatio.ratio1x1,
)

// Safe parsing - shows error widget if code is invalid
CountryFlag.tryFromCode('US')
```

## Common Use Cases

### Grid of Countries

```dart
Wrap(
  spacing: 16,
  runSpacing: 16,
  children: ['US', 'GB', 'FR', 'DE', 'IT', 'ES']
      .map((code) => CountryFlag.fromCode(
            code,
            height: 60,
            shape: FlagShape.roundedRectangle,
          ))
      .toList(),
)
```

### Country Selector

```dart
DropdownButton<String>(
  items: ['US', 'GB', 'FR'].map((code) {
    return DropdownMenuItem(
      value: code,
      child: Row(
        children: [
          CountryFlag.fromCode(code, height: 20),
          SizedBox(width: 8),
          Text(code),
        ],
      ),
    );
  }).toList(),
  onChanged: (value) => print(value),
)
```

### Avatar with Flag

```dart
Stack(
  children: [
    CircleAvatar(
      radius: 40,
      backgroundImage: NetworkImage('user_image.jpg'),
    ),
    Positioned(
      right: 0,
      bottom: 0,
      child: CountryFlag.fromCode(
        'US',
        height: 24,
        shape: FlagShape.circle,
        aspectRatio: FlagAspectRatio.ratio1x1,
      ),
    ),
  ],
)
```

## Updating Flags

To get the latest flags from the flag-icons repository:

```bash
dart run tool/setup.dart
```

This is safe to run multiple times and will update all flags to the latest versions.

## Troubleshooting

### Flag Not Displaying

1. Make sure you ran `dart run tool/setup.dart`
2. Check that `flag_source/4x3/` and `flag_source/1x1/` contain SVG files
3. Verify the country code is valid (2 or 3 letters)

### Invalid Country Code

The package supports ISO 3166-1 codes. Use:
- Alpha-2: "US", "GB", "FR" (2 letters)
- Alpha-3: "USA", "GBR", "FRA" (3 letters)

See [ISO 3166-1](https://en.wikipedia.org/wiki/ISO_3166-1) for the complete list.

### Example App Won't Run

```bash
cd example
flutter clean
flutter pub get
flutter run
```

## Next Steps

- Read the full [README.md](README.md) for detailed documentation
- Check out [CHANGELOG.md](CHANGELOG.md) for version history
- Run tests: `flutter test`
- Explore the example app source code

## Need Help?

- Report issues on GitHub
- Check the inline documentation in the code
- Run the example app to see working examples

Happy coding! 🏁
