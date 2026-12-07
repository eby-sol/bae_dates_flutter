import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'account_screen.dart';
import 'activity_screen.dart';
import 'chat_screen.dart';
import 'discover_screen.dart';
import 'messages_screen.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});
  static const people = [
    ('Hannah', 27),
    ('Leah', 24),
    ('Miriam', 29),
    ('Rachel', 25),
    ('Esther', 26),
    ('Tamar', 28)
  ];

  void nav(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const DiscoverScreen()));
    }
    if (index == 2) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MessagesScreen()));
    }
    if (index == 3) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const ActivityScreen()));
    }
    if (index == 4) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const AccountScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Matches')),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'All', label: Text('All')),
                ButtonSegment(value: 'New', label: Text('New')),
                ButtonSegment(value: 'Liked', label: Text('Liked You'))
              ],
              selected: const {'All'},
            ),
          ),
          Expanded(
              child: ListView.builder(
            itemCount: people.length,
            itemBuilder: (_, i) => ListTile(
              leading: PhotoAvatar(image: BaeDatesApp.sarahImage),
              title: Text('${people[i].$1}, ${people[i].$2}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(i == 0
                  ? 'You matched today'
                  : 'You matched ${i + 1} days ago'),
              trailing:
                  const Icon(Icons.circle, size: 9, color: BaeDatesApp.burgundy),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ChatScreen(name: people[i].$1))),
            ),
          )),
        ]),
        bottomNavigationBar: BottomNav(index: 1, onTap: (i) => nav(context, i)),
      );
}
