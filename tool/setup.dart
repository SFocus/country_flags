#!/usr/bin/env dart

import 'dart:io';

/// One-command setup script for the country_flags package.
///
/// This script:
/// 1. Downloads all flag SVG files from lipis/flag-icons repository
/// 2. Generates Dart constants for country code validation
///
/// Usage: dart run tool/setup.dart

void main() async {
  print('═══════════════════════════════════════════════════════');
  print('🏁 Country Flags Package Setup');
  print('═══════════════════════════════════════════════════════\n');

  try {
    // Step 1: Download flags
    print('📥 Step 1/2: Downloading flags...\n');
    final downloadResult = await Process.run(
      'dart',
      ['run', 'tool/download_flags.dart'],
      runInShell: true,
    );

    stdout.write(downloadResult.stdout);
    final downloadStderr = downloadResult.stderr.toString();
    if (downloadStderr.isNotEmpty) {
      stderr.write(downloadStderr);
    }

    if (downloadResult.exitCode != 0) {
      print('\n❌ Failed to download flags');
      exit(downloadResult.exitCode);
    }

    print('\n');

    // Step 2: Generate constants
    print('🔧 Step 2/2: Generating constants...\n');
    final generateResult = await Process.run(
      'dart',
      ['run', 'tool/generate_constants.dart'],
      runInShell: true,
    );

    stdout.write(generateResult.stdout);
    final generateStderr = generateResult.stderr.toString();
    if (generateStderr.isNotEmpty) {
      stderr.write(generateStderr);
    }

    if (generateResult.exitCode != 0) {
      print('\n❌ Failed to generate constants');
      exit(generateResult.exitCode);
    }

    print('\n═══════════════════════════════════════════════════════');
    print('✅ Setup complete!');
    print('═══════════════════════════════════════════════════════\n');
    print('Next steps:');
    print('  1. Run the example: cd example && flutter run');
    print('  2. Use in your app: import \'package:country_flags/country_flags.dart\'');
    print('');
  } catch (e) {
    print('\n❌ Setup failed: $e');
    exit(1);
  }
}
