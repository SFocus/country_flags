import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Country Flags Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const FlagDemoPage(),
    );
  }
}

class FlagDemoPage extends StatefulWidget {
  const FlagDemoPage({super.key});

  @override
  State<FlagDemoPage> createState() => _FlagDemoPageState();
}

class _FlagDemoPageState extends State<FlagDemoPage> {
  FlagShape _selectedShape = FlagShape.rectangle;
  FlagAspectRatio _selectedRatio = FlagAspectRatio.ratio4x3;
  double _flagHeight = 60.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Country Flags Demo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildControlPanel(),
            const SizedBox(height: 24),
            _buildBasicExamples(),
            const SizedBox(height: 24),
            _buildShapeExamples(),
            const SizedBox(height: 24),
            _buildAspectRatioExamples(),
            const SizedBox(height: 24),
            _buildCountryGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildControlPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Controls',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Text('Shape: ${_selectedShape.name}'),
            SegmentedButton<FlagShape>(
              segments: const [
                ButtonSegment(
                  value: FlagShape.rectangle,
                  label: Text('Rectangle'),
                ),
                ButtonSegment(
                  value: FlagShape.roundedRectangle,
                  label: Text('Rounded'),
                ),
                ButtonSegment(
                  value: FlagShape.circle,
                  label: Text('Circle'),
                ),
              ],
              selected: {_selectedShape},
              onSelectionChanged: (Set<FlagShape> newSelection) {
                setState(() {
                  _selectedShape = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 16),
            Text('Aspect Ratio: ${_selectedRatio.name}'),
            SegmentedButton<FlagAspectRatio>(
              segments: const [
                ButtonSegment(
                  value: FlagAspectRatio.ratio4x3,
                  label: Text('4:3'),
                ),
                ButtonSegment(
                  value: FlagAspectRatio.ratio1x1,
                  label: Text('1:1'),
                ),
              ],
              selected: {_selectedRatio},
              onSelectionChanged: (Set<FlagAspectRatio> newSelection) {
                setState(() {
                  _selectedRatio = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 16),
            Text('Height: ${_flagHeight.toInt()}px'),
            Slider(
              value: _flagHeight,
              min: 30,
              max: 150,
              divisions: 24,
              label: _flagHeight.toInt().toString(),
              onChanged: (double value) {
                setState(() {
                  _flagHeight = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Basic Examples',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildFlagRow(
                  'Alpha-2 Code (US)',
                  CountryFlag.tryFromCode(
                    'US',
                    height: 60,
                  ),
                ),
                const Divider(),
                _buildFlagRow(
                  'Alpha-3 Code (USA)',
                  CountryFlag.tryFromCode(
                    'USA',
                    height: 60,
                  ),
                ),
                const Divider(),
                _buildFlagRow(
                  'Case Insensitive (gb)',
                  CountryFlag.tryFromCode(
                    'gb',
                    height: 60,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShapeExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shape Examples',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildFlagRow(
                  'Rectangle',
                  CountryFlag.tryFromCode(
                    'FR',
                    height: 60,
                  ),
                ),
                const Divider(),
                _buildFlagRow(
                  'Rounded Rectangle',
                  CountryFlag.tryFromCode(
                    'DE',
                    height: 60,
                    shape: FlagShape.roundedRectangle,
                    borderRadius: 12,
                  ),
                ),
                const Divider(),
                _buildFlagRow(
                  'Circle (1:1 ratio recommended)',
                  CountryFlag.tryFromCode(
                    'IT',
                    height: 60,
                    shape: FlagShape.circle,
                    aspectRatio: FlagAspectRatio.ratio1x1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAspectRatioExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Aspect Ratio Examples',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildFlagRow(
                  '4:3 Ratio',
                  CountryFlag.tryFromCode(
                    'ES',
                    height: 60,
                  ),
                ),
                const Divider(),
                _buildFlagRow(
                  '1:1 Ratio',
                  CountryFlag.tryFromCode(
                    'ES',
                    height: 60,
                    aspectRatio: FlagAspectRatio.ratio1x1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCountryGrid() {
    final countries = [
      {'code': 'US', 'name': 'United States'},
      {'code': 'GB', 'name': 'United Kingdom'},
      {'code': 'FR', 'name': 'France'},
      {'code': 'DE', 'name': 'Germany'},
      {'code': 'IT', 'name': 'Italy'},
      {'code': 'ES', 'name': 'Spain'},
      {'code': 'CA', 'name': 'Canada'},
      {'code': 'AU', 'name': 'Australia'},
      {'code': 'JP', 'name': 'Japan'},
      {'code': 'CN', 'name': 'China'},
      {'code': 'IN', 'name': 'India'},
      {'code': 'BR', 'name': 'Brazil'},
      {'code': 'MX', 'name': 'Mexico'},
      {'code': 'RU', 'name': 'Russia'},
      {'code': 'KR', 'name': 'South Korea'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Country Grid (Interactive)',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: countries.map((country) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CountryFlag.tryFromCode(
                      country['code']!,
                      height: _flagHeight,
                      shape: _selectedShape,
                      aspectRatio: _selectedRatio,
                      borderRadius: 8,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: _selectedRatio == FlagAspectRatio.ratio4x3
                          ? _flagHeight * 4 / 3
                          : _flagHeight,
                      child: Text(
                        country['name']!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFlagRow(String label, Widget flag) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(label),
        ),
        Expanded(
          flex: 1,
          child: flag,
        ),
      ],
    );
  }
}
