import 'package:flutter/foundation.dart';

/// Base class for country code related errors.
@immutable
sealed class CountryCodeError implements Exception {
  const CountryCodeError(this.message);

  final String message;

  @override
  String toString() => 'CountryCodeError: $message';
}

/// Error thrown when a country code is invalid or not found.
final class InvalidCountryCodeError extends CountryCodeError {
  const InvalidCountryCodeError(this.code)
      : super('Invalid or unsupported country code: $code');

  final String code;

  @override
  String toString() => 'InvalidCountryCodeError: $message';
}

/// Error thrown when a flag asset cannot be loaded.
final class FlagAssetError extends CountryCodeError {
  const FlagAssetError(this.code, this.assetPath)
      : super('Failed to load flag asset for $code at $assetPath');

  final String code;
  final String assetPath;

  @override
  String toString() => 'FlagAssetError: $message';
}
