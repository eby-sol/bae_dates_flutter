import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'account_screen.dart';
import 'activity_screen.dart';
import 'chat_screen.dart';
import 'discover_screen.dart';
import 'matches_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const threads = [
    ('Hannah', 'Looking forward to talking more.', 'Now'),
    ('Leah', 'That sounds wonderful.', '12m'),
    ('Miriam', 'How has your week been?', '1h'),
    ('Rachel', 'Thanks for sharing that.', 'Yesterday'),
  ];

  void nav(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const DiscoverScreen()));
    }
    if (index == 1) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MatchesScreen()));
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
        appBar: AppBar(title: const Text('Messages')),
        body: ListView.builder(
          itemCount: threads.length,
          itemBuilder: (_, i) => ListTile(
            leading: PhotoAvatar(image: BaeDatesApp.sarahImage),
            title: Text(threads[i].$1,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(threads[i].$2),
            trailing: Text(threads[i].$3),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => ChatScreen(name: threads[i].$1)),
            ),
          ),
        ),
        bottomNavigationBar: BottomNav(index: 2, onTap: (i) => nav(context, i)),
      );
}
