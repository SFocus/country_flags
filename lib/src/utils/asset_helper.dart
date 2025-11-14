import 'package:country_flags/src/core/country_code.dart';
import 'package:country_flags/src/flag_shape.dart';
import 'package:flutter/foundation.dart';

/// Immutable asset path representation.
@immutable
final class FlagAssetPath {
  const FlagAssetPath._(this.path, this.countryCode, this.aspectRatio);

  final String path;
  final CountryCode countryCode;
  final FlagAspectRatio aspectRatio;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FlagAssetPath && other.path == path;
  }

  @override
  int get hashCode => path.hashCode;

  @override
  String toString() => 'FlagAssetPath($path)';
}

/// Provides optimized asset path resolution with caching.
///
/// This class uses the flyweight pattern to cache and reuse asset paths,
/// reducing memory allocation and string concatenation overhead.
final class AssetPathResolver {
  AssetPathResolver._();

  /// Singleton instance.
  static final AssetPathResolver instance = AssetPathResolver._();

  /// Base path for flag assets in the package.
  static const String _basePath = 'packages/country_flags/flag_source';

  /// Cache for asset paths to avoid repeated string allocations.
  final Map<String, FlagAssetPath> _cache = {};

  /// Gets the asset path for a given country code and aspect ratio.
  ///
  /// This method caches results to improve performance when the same
  /// country/ratio combination is requested multiple times.
  ///
  /// Example:
  /// ```dart
  /// final resolver = AssetPathResolver.instance;
  /// final path = resolver.resolve(countryCode, aspectRatio);
  /// ```
  FlagAssetPath resolve(CountryCode countryCode, FlagAspectRatio aspectRatio) {
    final cacheKey = '${countryCode.alpha2}_${aspectRatio.name}';

    return _cache.putIfAbsent(cacheKey, () {
      final ratio = aspectRatio == FlagAspectRatio.ratio4x3 ? '4x3' : '1x1';
      final path = '$_basePath/$ratio/${countryCode.alpha2}.svg';
      return FlagAssetPath._(path, countryCode, aspectRatio);
    });
  }

  /// Clears the internal cache.
  ///
  /// Useful for testing or memory management in long-running applications.
  @visibleForTesting
  void clearCache() {
    _cache.clear();
  }

  /// Gets the current cache size.
  @visibleForTesting
  int get cacheSize => _cache.length;
}

/// Extension methods for convenient asset path access.
extension FlagAspectRatioExtension on FlagAspectRatio {
  /// Gets the folder name for this aspect ratio.
  String get folderName => this == FlagAspectRatio.ratio4x3 ? '4x3' : '1x1';

  /// Gets the numeric ratio value.
  double get ratio => this == FlagAspectRatio.ratio4x3 ? 4.0 / 3.0 : 1.0;
}

/// Extension methods for CountryCode to simplify asset resolution.
extension CountryCodeAssetExtension on CountryCode {
  /// Gets the asset path for this country code with the specified aspect ratio.
  FlagAssetPath assetPath(FlagAspectRatio aspectRatio) {
    return AssetPathResolver.instance.resolve(this, aspectRatio);
  }
}
