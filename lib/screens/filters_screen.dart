import 'package:flutter/material.dart';
import '../widgets/common.dart';
import 'action_screens.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});
  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  RangeValues ages = const RangeValues(22, 35);

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Filters'), actions: [
          TextButton(
              onPressed: () =>
                  setState(() => ages = const RangeValues(22, 35)),
              child: const Text('Reset'))
        ]),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          const Text('Age Range',
              style: TextStyle(fontWeight: FontWeight.bold)),
          RangeSlider(
              values: ages,
              min: 18,
              max: 60,
              divisions: 42,
              labels:
                  RangeLabels('${ages.start.round()}', '${ages.end.round()}'),
              onChanged: (v) => setState(() => ages = v)),
          ...[
            ('Location', 'Any Location'),
            ('Denomination', 'Any'),
            ('Church Attendance', 'Any'),
            ('Height', 'Any'),
            ('Education', 'Any'),
            ('Looking For', 'A life partner'),
            ('Has Children', 'Any'),
          ].map((x) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(x.$1,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(x.$2),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => FilterOptionScreen(
                              title: x.$1,
                              selected: x.$2,
                              options: _optionsFor(x.$1),
                            )),
                  ))),
          const SizedBox(height: 14),
          PrimaryButton(
              text: 'Show Matches', onPressed: () => Navigator.pop(context)),
        ]),
      );

  List<String> _optionsFor(String title) {
    switch (title) {
      case 'Location':
        return ['Any Location', 'Within 5 km', 'Within 25 km', 'Same city'];
      case 'Denomination':
        return ['Any', 'Catholic', 'Orthodox', 'Baptist', 'Pentecostal'];
      case 'Church Attendance':
        return ['Any', 'Weekly', 'Monthly', 'Occasionally'];
      case 'Height':
        return ['Any', 'Under 5\'4"', '5\'4" - 5\'10"', 'Over 5\'10"'];
      case 'Education':
        return ['Any', 'High School', 'College', 'Graduate Degree'];
      case 'Looking For':
        return ['A life partner', 'Marriage', 'Friendship first'];
      case 'Has Children':
        return ['Any', 'No children', 'Has children', 'Open to children'];
      default:
        return ['Any'];
    }
  }
}
