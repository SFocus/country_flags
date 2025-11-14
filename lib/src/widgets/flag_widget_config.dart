import 'package:country_flags/src/core/country_code.dart';
import 'package:country_flags/src/flag_shape.dart';
import 'package:flutter/material.dart';

/// Immutable configuration for the CountryFlag widget.
///
/// This class encapsulates all the configuration options for displaying
/// a flag, following the builder pattern for flexibility.
@immutable
final class FlagWidgetConfig {
  const FlagWidgetConfig({
    required this.countryCode,
    this.height,
    this.width,
    this.shape = FlagShape.rectangle,
    this.aspectRatio = FlagAspectRatio.ratio4x3,
    this.borderRadius = 8.0,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.excludeFromSemantics = false,
  })  : assert(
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

  final CountryCode countryCode;
  final double? height;
  final double? width;
  final FlagShape shape;
  final FlagAspectRatio aspectRatio;
  final double borderRadius;
  final BoxFit fit;
  final String? semanticLabel;
  final bool excludeFromSemantics;

  /// Creates a copy of this config with the specified changes.
  FlagWidgetConfig copyWith({
    CountryCode? countryCode,
    double? height,
    double? width,
    FlagShape? shape,
    FlagAspectRatio? aspectRatio,
    double? borderRadius,
    BoxFit? fit,
    String? semanticLabel,
    bool? excludeFromSemantics,
  }) {
    return FlagWidgetConfig(
      countryCode: countryCode ?? this.countryCode,
      height: height ?? this.height,
      width: width ?? this.width,
      shape: shape ?? this.shape,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      borderRadius: borderRadius ?? this.borderRadius,
      fit: fit ?? this.fit,
      semanticLabel: semanticLabel ?? this.semanticLabel,
      excludeFromSemantics: excludeFromSemantics ?? this.excludeFromSemantics,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FlagWidgetConfig &&
        other.countryCode == countryCode &&
        other.height == height &&
        other.width == width &&
        other.shape == shape &&
        other.aspectRatio == aspectRatio &&
        other.borderRadius == borderRadius &&
        other.fit == fit &&
        other.semanticLabel == semanticLabel &&
        other.excludeFromSemantics == excludeFromSemantics;
  }

  @override
  int get hashCode => Object.hash(
        countryCode,
        height,
        width,
        shape,
        aspectRatio,
        borderRadius,
        fit,
        semanticLabel,
        excludeFromSemantics,
      );

  @override
  String toString() => 'FlagWidgetConfig('
      'code: ${countryCode.alpha2}, '
      'shape: $shape, '
      'ratio: $aspectRatio, '
      'size: ${width}x$height)';
}
