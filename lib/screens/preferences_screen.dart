import 'package:flutter/material.dart';
import '../widgets/common.dart';
import 'discover_screen.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});
  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  String looking = 'A godly life partner';
  final values = <String>{'Faith', 'Family', 'Prayer'};

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Almost there!')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(
                child: Text(
                    'Tell us a bit about you\nso we can find better matches.',
                    textAlign: TextAlign.center)),
            const SizedBox(height: 22),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Denomination'),
              items: ['Catholic', 'Orthodox', 'Baptist', 'Pentecostal', 'Other']
                  .map((x) => DropdownMenuItem(value: x, child: Text(x)))
                  .toList(),
              onChanged: (_) {},
            ),
            const SizedBox(height: 20),
            const Text('What are you looking for?',
                style: TextStyle(fontWeight: FontWeight.bold)),
            RadioGroup<String>(
              groupValue: looking,
              onChanged: (v) => setState(() => looking = v!),
              child: Column(
                children: [
                  'A godly life partner',
                  'Friendship leading to marriage',
                  'Something meaningful',
                ]
                    .map((x) => RadioListTile<String>(
                          value: x,
                          title: Text(x),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            const Text('What is important to you?',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'Faith',
                'Family',
                'Prayer',
                'Scripture',
                'Community',
                'Kindness'
              ]
                  .map((x) => FilterChip(
                      label: Text(x),
                      selected: values.contains(x),
                      onSelected: (v) {
                        setState(() => v ? values.add(x) : values.remove(x));
                      }))
                  .toList(),
            ),
            const SizedBox(height: 30),
            PrimaryButton(
                text: 'Continue',
                onPressed: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const DiscoverScreen()),
                    (_) => false)),
          ],
        ),
      );
}
