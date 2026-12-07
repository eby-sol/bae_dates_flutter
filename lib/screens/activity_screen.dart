import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'account_screen.dart';
import 'action_screens.dart';
import 'discover_screen.dart';
import 'matches_screen.dart';
import 'messages_screen.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});
  void nav(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const DiscoverScreen()));
    }
    if (index == 1) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MatchesScreen()));
    }
    if (index == 2) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MessagesScreen()));
    }
    if (index == 4) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const AccountScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Hannah liked your profile', '2 minutes ago', Icons.favorite),
      ('You matched with Hannah', '5 minutes ago', Icons.favorite_border),
      ('Leah viewed your profile', '1 hour ago', Icons.visibility),
      ('Miriam sent you a message', 'Yesterday', Icons.chat_bubble_outline),
      ('Rachel liked your profile', '2 days ago', Icons.favorite),
      ('David viewed your profile', '3 days ago', Icons.visibility),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Activity')),
      body: ListView(
          children: items
              .map((x) => ListTile(
                    leading: Stack(
                      alignment: Alignment.center,
                      children: [
                        const PhotoAvatar(image: BaeDatesApp.sarahImage),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 11,
                            backgroundColor: Colors.white,
                            child: Icon(x.$3,
                                size: 13, color: BaeDatesApp.burgundy),
                          ),
                        ),
                      ],
                    ),
                    title: Text(x.$1,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(x.$2),
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => SimpleDestinationScreen(
                                  title: 'Activity Detail',
                                  icon: x.$3,
                                  description: '${x.$1} - ${x.$2}',
                                  buttonText: 'Done',
                                ))),
                  ))
              .toList()),
      bottomNavigationBar: BottomNav(index: 3, onTap: (i) => nav(context, i)),
    );
  }
}
