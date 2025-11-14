import 'package:country_flags/src/core/country_code_error.dart';
import 'package:country_flags/src/flag_shape.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Signature for building custom placeholder widgets.
typedef FlagPlaceholderBuilder = Widget Function(BuildContext context);

/// Signature for building custom error widgets.
typedef FlagErrorBuilder = Widget Function(
  BuildContext context,
  CountryCodeError error,
);

/// Provides default fallback widgets for flag display.
///
/// This class encapsulates the creation of placeholder and error widgets,
/// making it easy to customize or test.
final class FlagFallbackBuilder {
  const FlagFallbackBuilder({
    FlagPlaceholderBuilder? placeholderBuilder,
    FlagErrorBuilder? errorBuilder,
  })  : _placeholderBuilder = placeholderBuilder,
        _errorBuilder = errorBuilder;

  final FlagPlaceholderBuilder? _placeholderBuilder;
  final FlagErrorBuilder? _errorBuilder;

  /// Builds a placeholder widget while the flag is loading.
  Widget buildPlaceholder(
    BuildContext context, {
    required double? width,
    required double? height,
    required FlagShape shape,
    required double borderRadius,
  }) {
    if (_placeholderBuilder != null) {
      return _placeholderBuilder!(context);
    }

    return _DefaultPlaceholder(
      width: width,
      height: height,
      shape: shape,
      borderRadius: borderRadius,
    );
  }

  /// Builds an error widget when flag loading fails.
  Widget buildError(
    BuildContext context,
    CountryCodeError error, {
    required double? width,
    required double? height,
    required FlagShape shape,
    required double borderRadius,
  }) {
    if (_errorBuilder != null) {
      return _errorBuilder!(context, error);
    }

    return _DefaultErrorWidget(
      error: error,
      width: width,
      height: height,
      shape: shape,
      borderRadius: borderRadius,
    );
  }
}

/// Default placeholder widget displayed while loading.
class _DefaultPlaceholder extends StatelessWidget {
  const _DefaultPlaceholder({
    required this.width,
    required this.height,
    required this.shape,
    required this.borderRadius,
  });

  final double? width;
  final double? height;
  final FlagShape shape;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final iconSize = height != null ? height! * 0.5 : 24.0;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: shape == FlagShape.roundedRectangle
            ? BorderRadius.circular(borderRadius)
            : null,
        shape: shape == FlagShape.circle ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Center(
        child: Icon(
          Icons.flag,
          size: iconSize,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Default error widget displayed when loading fails.
class _DefaultErrorWidget extends StatelessWidget {
  const _DefaultErrorWidget({
    required this.error,
    required this.width,
    required this.height,
    required this.shape,
    required this.borderRadius,
  });

  final CountryCodeError error;
  final double? width;
  final double? height;
  final FlagShape shape;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final iconSize = height != null ? height! * 0.5 : 24.0;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: shape == FlagShape.roundedRectangle
            ? BorderRadius.circular(borderRadius)
            : null,
        shape: shape == FlagShape.circle ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Center(
        child: Tooltip(
          message: error.message,
          child: Icon(
            Icons.error_outline,
            size: iconSize,
            color: Theme.of(context).colorScheme.onErrorContainer,
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<CountryCodeError>('error', error));
  }
}
