import 'package:country_flags/country_flags.dart';

void main() {
  // Test basic usage
  final code = CountryCode.parse('US');
  print(code.alpha2);
  
  // Test widget creation
  final widget = CountryFlag.tryFromCode('FR');
  print('Widget created');
}
