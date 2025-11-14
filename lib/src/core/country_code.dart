import 'package:country_flags/src/core/country_code_error.dart';
import 'package:country_flags/src/flags/country_codes.dart';
import 'package:flutter/foundation.dart';

/// Immutable value object representing a validated country code.
///
/// This class ensures that country codes are always valid ISO 3166-1
/// codes (either alpha-2 or alpha-3) and provides type-safe operations.
///
/// Example:
/// ```dart
/// // From alpha-2
/// final code = CountryCode.parse('US');
///
/// // From alpha-3
/// final code = CountryCode.parse('USA');
///
/// // Safe parsing that returns null
/// final code = CountryCode.tryParse('invalid'); // null
/// ```
@immutable
final class CountryCode {
  /// Creates a [CountryCode] from a validated alpha-2 code.
  ///
  /// This constructor should only be used internally after validation.
  /// Use [CountryCode.parse] or [CountryCode.tryParse] instead.
  const CountryCode._(this._alpha2Code)
      : assert(
          _alpha2Code.length == 2,
          'Alpha-2 code must be exactly 2 characters',
        );

  /// Parses a country code string into a [CountryCode].
  ///
  /// Accepts both ISO 3166-1 alpha-2 (e.g., "US") and alpha-3 (e.g., "USA")
  /// codes. The input is case-insensitive and will be trimmed.
  ///
  /// Throws [InvalidCountryCodeError] if the code is invalid.
  ///
  /// Example:
  /// ```dart
  /// final us = CountryCode.parse('US');
  /// final gb = CountryCode.parse('GBR'); // From alpha-3
  /// final fr = CountryCode.parse('fr');  // Case insensitive
  /// ```
  factory CountryCode.parse(String code) {
    final normalized = normalizeCountryCode(code);
    if (normalized == null) {
      throw InvalidCountryCodeError(code);
    }
    return CountryCode._(normalized);
  }

  final String _alpha2Code;

  /// The ISO 3166-1 alpha-2 country code (lowercase, 2 characters).
  String get alpha2 => _alpha2Code;

  /// The ISO 3166-1 alpha-3 country code (lowercase, 3 characters).
  ///
  /// Returns null if no alpha-3 mapping exists for this country.
  String? get alpha3 {
    // Find the alpha-3 code by reverse lookup
    for (final entry in alpha3ToAlpha2.entries) {
      if (entry.value == _alpha2Code) {
        return entry.key;
      }
    }
    return null;
  }

  /// Attempts to parse a country code string into a [CountryCode].
  ///
  /// Returns null if the code is invalid instead of throwing an exception.
  ///
  /// Example:
  /// ```dart
  /// final valid = CountryCode.tryParse('US');     // CountryCode
  /// final invalid = CountryCode.tryParse('XXX');  // null
  /// ```
  static CountryCode? tryParse(String code) {
    final normalized = normalizeCountryCode(code);
    if (normalized == null) {
      return null;
    }
    return CountryCode._(normalized);
  }

  /// Returns true if the given code is a valid country code.
  ///
  /// Example:
  /// ```dart
  /// CountryCode.isValid('US');   // true
  /// CountryCode.isValid('USA');  // true
  /// CountryCode.isValid('XXX');  // false
  /// ```
  static bool isValid(String code) {
    return normalizeCountryCode(code) != null;
  }

  /// Returns a list of all available country codes.
  static List<CountryCode> get all {
    return availableCountryCodes
        .map((code) => CountryCode._(code))
        .toList(growable: false);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CountryCode && other._alpha2Code == _alpha2Code;
  }

  @override
  int get hashCode => _alpha2Code.hashCode;

  @override
  String toString() => 'CountryCode($_alpha2Code)';

  /// Returns the alpha-2 code for debugging purposes.
  String toDebugString() => 'CountryCode(alpha2: $_alpha2Code, alpha3: $alpha3)';
}
