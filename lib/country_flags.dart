/// A Flutter package for displaying country flags.
///
/// Provides the [CountryFlag] widget for rendering SVG country flags with
/// customizable shapes and aspect ratios.
///
/// ## Basic Usage
///
/// ```dart
/// import 'package:country_flags/country_flags.dart';
///
/// // Basic usage - displays as rectangle with 4:3 ratio
/// CountryFlag.fromCode('US')
///
/// // Circle shape with 1:1 ratio
/// CountryFlag.fromCode(
///   'GB',
///   height: 100,
///   shape: FlagShape.circle,
///   aspectRatio: FlagAspectRatio.ratio1x1,
/// )
/// ```
///
/// ## Type-Safe Usage
///
/// ```dart
/// final code = CountryCode.parse('FR');
/// CountryFlag(
///   countryCode: code,
///   height: 80,
/// )
///
/// // Safe parsing
/// CountryFlag.tryFromCode('US')  // Shows error widget on invalid code
/// ```
library;

export 'src/core/country_code.dart';
export 'src/core/country_code_error.dart';
export 'src/flag_shape.dart';
export 'src/widgets/country_flag.dart';
export 'src/widgets/flag_fallback_builder.dart';
export 'src/widgets/flag_widget_config.dart';
