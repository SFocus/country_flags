#!/usr/bin/env dart

import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

/// Script to download flag SVG files from the lipis/flag-icons repository.
///
/// Downloads both 4x3 and 1x1 aspect ratio flags and saves them to
/// the flag_source directory.
///
/// Usage: dart tool/download_flags.dart

const String flagIconsBaseUrl = 'https://raw.githubusercontent.com/lipis/flag-icons/main/flags';
const String flagsDir4x3 = 'flag_source/4x3';
const String flagsDir1x1 = 'flag_source/1x1';

// ISO 3166-1 alpha-2 country codes
const List<String> countryCodes = [
  'ad', 'ae', 'af', 'ag', 'ai', 'al', 'am', 'ao', 'aq', 'ar', 'as', 'at',
  'au', 'aw', 'ax', 'az', 'ba', 'bb', 'bd', 'be', 'bf', 'bg', 'bh', 'bi',
  'bj', 'bl', 'bm', 'bn', 'bo', 'bq', 'br', 'bs', 'bt', 'bv', 'bw', 'by',
  'bz', 'ca', 'cc', 'cd', 'cf', 'cg', 'ch', 'ci', 'ck', 'cl', 'cm', 'cn',
  'co', 'cr', 'cu', 'cv', 'cw', 'cx', 'cy', 'cz', 'de', 'dj', 'dk', 'dm',
  'do', 'dz', 'ec', 'ee', 'eg', 'eh', 'er', 'es', 'et', 'eu', 'fi', 'fj',
  'fk', 'fm', 'fo', 'fr', 'ga', 'gb', 'gd', 'ge', 'gf', 'gg', 'gh', 'gi',
  'gl', 'gm', 'gn', 'gp', 'gq', 'gr', 'gs', 'gt', 'gu', 'gw', 'gy', 'hk',
  'hm', 'hn', 'hr', 'ht', 'hu', 'id', 'ie', 'il', 'im', 'in', 'io', 'iq',
  'ir', 'is', 'it', 'je', 'jm', 'jo', 'jp', 'ke', 'kg', 'kh', 'ki', 'km',
  'kn', 'kp', 'kr', 'kw', 'ky', 'kz', 'la', 'lb', 'lc', 'li', 'lk', 'lr',
  'ls', 'lt', 'lu', 'lv', 'ly', 'ma', 'mc', 'md', 'me', 'mf', 'mg', 'mh',
  'mk', 'ml', 'mm', 'mn', 'mo', 'mp', 'mq', 'mr', 'ms', 'mt', 'mu', 'mv',
  'mw', 'mx', 'my', 'mz', 'na', 'nc', 'ne', 'nf', 'ng', 'ni', 'nl', 'no',
  'np', 'nr', 'nu', 'nz', 'om', 'pa', 'pe', 'pf', 'pg', 'ph', 'pk', 'pl',
  'pm', 'pn', 'pr', 'ps', 'pt', 'pw', 'py', 'qa', 're', 'ro', 'rs', 'ru',
  'rw', 'sa', 'sb', 'sc', 'sd', 'se', 'sg', 'sh', 'si', 'sj', 'sk', 'sl',
  'sm', 'sn', 'so', 'sr', 'ss', 'st', 'sv', 'sx', 'sy', 'sz', 'tc', 'td',
  'tf', 'tg', 'th', 'tj', 'tk', 'tl', 'tm', 'tn', 'to', 'tr', 'tt', 'tv',
  'tw', 'tz', 'ua', 'ug', 'um', 'us', 'uy', 'uz', 'va', 'vc', 've', 'vg',
  'vi', 'vn', 'vu', 'wf', 'ws', 'xk', 'ye', 'yt', 'za', 'zm', 'zw',
];

void main() async {
  print('🏁 Starting flag download from lipis/flag-icons repository...\n');

  // Create directories if they don't exist
  await Directory(flagsDir4x3).create(recursive: true);
  await Directory(flagsDir1x1).create(recursive: true);

  int successCount = 0;
  int failureCount = 0;

  for (final code in countryCodes) {
    stdout.write('Downloading $code... ');

    try {
      // Download 4x3 flag
      final url4x3 = '$flagIconsBaseUrl/4x3/$code.svg';
      final response4x3 = await http.get(Uri.parse(url4x3));

      if (response4x3.statusCode == 200) {
        final file4x3 = File(path.join(flagsDir4x3, '$code.svg'));
        await file4x3.writeAsBytes(response4x3.bodyBytes);
      } else {
        print('⚠️  Failed to download 4x3 (${response4x3.statusCode})');
        failureCount++;
        continue;
      }

      // Download 1x1 flag
      final url1x1 = '$flagIconsBaseUrl/1x1/$code.svg';
      final response1x1 = await http.get(Uri.parse(url1x1));

      if (response1x1.statusCode == 200) {
        final file1x1 = File(path.join(flagsDir1x1, '$code.svg'));
        await file1x1.writeAsBytes(response1x1.bodyBytes);
        print('✅');
        successCount++;
      } else {
        print('⚠️  Failed to download 1x1 (${response1x1.statusCode})');
        failureCount++;
      }

      // Rate limiting - be nice to GitHub
      await Future<void>.delayed(const Duration(milliseconds: 100));
    } catch (e) {
      print('❌ Error: $e');
      failureCount++;
    }
  }

  print('\n✨ Download complete!');
  print('   Success: $successCount flags');
  print('   Failures: $failureCount flags');
  print('   Total countries: ${countryCodes.length}');
}
