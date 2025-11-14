import 'package:country_flags/src/core/country_code.dart';
import 'package:country_flags/src/core/country_code_error.dart';
import 'package:country_flags/src/flag_shape.dart';
import 'package:country_flags/src/utils/asset_helper.dart';
import 'package:country_flags/src/widgets/flag_fallback_builder.dart';
import 'package:country_flags/src/widgets/flag_widget_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A widget for displaying country flags with extensive customization.
///
/// Supports multiple display shapes, aspect ratios, and provides type-safe
/// country code handling with comprehensive error management.
///
/// ## Basic Usage
///
/// ```dart
/// // Using country code string (auto-parsed)
/// CountryFlag.fromCode('US')
///
/// // Using validated CountryCode object
/// final code = CountryCode.parse('US');
/// CountryFlag(countryCode: code)
/// ```
///
/// ## Advanced Usage
///
/// ```dart
/// CountryFlag(
///   countryCode: CountryCode.parse('FR'),
///   height: 80,
///   shape: FlagShape.roundedRectangle,
///   borderRadius: 12.0,
///   semanticLabel: 'France flag',
///   placeholderBuilder: (context) => MyCustomPlaceholder(),
///   errorBuilder: (context, error) => MyCustomError(error),
/// )
/// ```
class CountryFlag extends StatelessWidget {
  /// Creates a country flag widget with full configuration.
  const CountryFlag({
    required this.countryCode,
    super.key,
    this.height,
    this.width,
    this.shape = FlagShape.rectangle,
    this.aspectRatio = FlagAspectRatio.ratio4x3,
    this.borderRadius = 8.0,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholderBuilder,
    this.errorBuilder,
  })  : _error = null,
        assert(
          height == null || height > 0,
          'Height must be positive',
        ),
        assert(
          width == null || width > 0,
          'Width must be positive',
        ),
        assert(
          borderRadius >= 0,
          'Border radius must be non-negative',
        );

  /// Creates a flag widget by parsing a country code string.
  ///
  /// Throws [InvalidCountryCodeError] if the code is invalid.
  ///
  /// Example:
  /// ```dart
  /// CountryFlag.fromCode('US', height: 60)
  /// CountryFlag.fromCode('GBR', shape: FlagShape.circle)
  /// ```
  factory CountryFlag.fromCode(
    String code, {
    Key? key,
    double? height,
    double? width,
    FlagShape shape = FlagShape.rectangle,
    FlagAspectRatio aspectRatio = FlagAspectRatio.ratio4x3,
    double borderRadius = 8.0,
    BoxFit fit = BoxFit.cover,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    FlagPlaceholderBuilder? placeholderBuilder,
    FlagErrorBuilder? errorBuilder,
  }) {
    final parsedCode = CountryCode.parse(code);
    return CountryFlag(
      countryCode: parsedCode,
      key: key,
      height: height,
      width: width,
      shape: shape,
      aspectRatio: aspectRatio,
      borderRadius: borderRadius,
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      placeholderBuilder: placeholderBuilder,
      errorBuilder: errorBuilder,
    );
  }

  /// Creates a flag widget with safe parsing that displays an error widget on failure.
  ///
  /// If the code is invalid, displays an error widget instead of throwing.
  ///
  /// Example:
  /// ```dart
  /// CountryFlag.tryFromCode('US')  // Valid: shows flag
  /// CountryFlag.tryFromCode('XXX') // Invalid: shows error widget
  /// ```
  factory CountryFlag.tryFromCode(
    String code, {
    Key? key,
    double? height,
    double? width,
    FlagShape shape = FlagShape.rectangle,
    FlagAspectRatio aspectRatio = FlagAspectRatio.ratio4x3,
    double borderRadius = 8.0,
    BoxFit fit = BoxFit.cover,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    FlagPlaceholderBuilder? placeholderBuilder,
    FlagErrorBuilder? errorBuilder,
  }) {
    final parsedCode = CountryCode.tryParse(code);

    if (parsedCode == null) {
      return CountryFlag._error(
        error: InvalidCountryCodeError(code),
        key: key,
        height: height,
        width: width,
        shape: shape,
        borderRadius: borderRadius,
        errorBuilder: errorBuilder,
      );
    }

    return CountryFlag(
      countryCode: parsedCode,
      key: key,
      height: height,
      width: width,
      shape: shape,
      aspectRatio: aspectRatio,
      borderRadius: borderRadius,
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      placeholderBuilder: placeholderBuilder,
      errorBuilder: errorBuilder,
    );
  }

  /// Internal constructor for error state.
  const CountryFlag._error({
    required CountryCodeError error,
    required this.shape,
    required this.borderRadius,
    super.key,
    this.height,
    this.width,
    this.errorBuilder,
  })  : countryCode = null,
        aspectRatio = FlagAspectRatio.ratio1x1,
        fit = BoxFit.cover,
        semanticLabel = null,
        excludeFromSemantics = true,
        placeholderBuilder = null,
        _error = error;

  /// The validated country code to display.
  final CountryCode? countryCode;

  /// Height of the flag widget.
  final double? height;

  /// Width of the flag widget.
  final double? width;

  /// Shape of the flag display.
  final FlagShape shape;

  /// Aspect ratio of the source SVG file to load.
  ///
  /// Determines which SVG file to load:
  /// - [FlagAspectRatio.ratio4x3]: Traditional rectangular flags
  /// - [FlagAspectRatio.ratio1x1]: Square flags (recommended for circles)
  final FlagAspectRatio aspectRatio;

  /// Border radius for rounded rectangle shapes.
  final double borderRadius;

  /// How the flag image should be inscribed into the space.
  final BoxFit fit;

  /// Semantic label for accessibility.
  ///
  /// If null, generates a default label from the country code.
  final String? semanticLabel;

  /// Whether to exclude this widget from the semantics tree.
  final bool excludeFromSemantics;

  /// Custom builder for placeholder widgets.
  final FlagPlaceholderBuilder? placeholderBuilder;

  /// Custom builder for error widgets.
  final FlagErrorBuilder? errorBuilder;

  /// Error state (only set via _error constructor).
  final CountryCodeError? _error;

  FlagWidgetConfig get _config {
    assert(countryCode != null, 'CountryCode must not be null in normal state');
    return FlagWidgetConfig(
      countryCode: countryCode!,
      height: height,
      width: width,
      shape: shape,
      aspectRatio: aspectRatio,
      borderRadius: borderRadius,
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return _buildErrorWidget(context);
    }

    final config = _config;
    final fallbackBuilder = FlagFallbackBuilder(
      placeholderBuilder: placeholderBuilder,
      errorBuilder: errorBuilder,
    );

    return _FlagContent(
      config: config,
      fallbackBuilder: fallbackBuilder,
    );
  }

  Widget _buildErrorWidget(BuildContext context) {
    final fallbackBuilder = FlagFallbackBuilder(errorBuilder: errorBuilder);
    return fallbackBuilder.buildError(
      context,
      _error!,
      width: width,
      height: height,
      shape: shape,
      borderRadius: borderRadius,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<CountryCode>('countryCode', countryCode))
      ..add(DoubleProperty('height', height))
      ..add(DoubleProperty('width', width))
      ..add(EnumProperty<FlagShape>('shape', shape))
      ..add(EnumProperty<FlagAspectRatio>('aspectRatio', aspectRatio))
      ..add(DoubleProperty('borderRadius', borderRadius))
      ..add(EnumProperty<BoxFit>('fit', fit))
      ..add(StringProperty('semanticLabel', semanticLabel))
      ..add(
        DiagnosticsProperty<bool>('excludeFromSemantics', excludeFromSemantics),
      )
      ..add(DiagnosticsProperty<CountryCodeError>('error', _error));
  }
}

/// Internal widget that handles flag rendering.
class _FlagContent extends StatelessWidget {
  const _FlagContent({
    required this.config,
    required this.fallbackBuilder,
  });

  final FlagWidgetConfig config;
  final FlagFallbackBuilder fallbackBuilder;

  @override
  Widget build(BuildContext context) {
    final assetPath = config.countryCode.assetPath(config.aspectRatio);
    final effectiveSemanticLabel =
        config.semanticLabel ?? '${config.countryCode.alpha2.toUpperCase()} flag';

    Widget flag = SvgPicture.asset(
      assetPath.path,
      width: config.width,
      height: config.height,
      fit: config.fit,
      placeholderBuilder: (_) => fallbackBuilder.buildPlaceholder(
        context,
        width: config.width,
        height: config.height,
        shape: config.shape,
        borderRadius: config.borderRadius,
      ),
      semanticsLabel:
          config.excludeFromSemantics ? null : effectiveSemanticLabel,
    );

    flag = _applyShape(flag);

    return SizedBox(
      width: config.width,
      height: config.height,
      child: flag,
    );
  }

  Widget _applyShape(Widget child) {
    return switch (config.shape) {
      FlagShape.circle => ClipOval(child: child),
      FlagShape.roundedRectangle => ClipRRect(
          borderRadius: BorderRadius.circular(config.borderRadius),
          child: child,
        ),
      FlagShape.rectangle => child,
    };
  }
}
