import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'action_screens.dart';
import 'chat_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: const Text('Profile'),
            actions: const [Icon(Icons.more_vert)]),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          ImageCard(
            image: BaeDatesApp.sarahImage,
            height: 330,
            borderRadius: BorderRadius.circular(8),
            child: const Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Chip(
                  backgroundColor: Color(0xAA000000),
                  label: Text('1/6', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Sarah, 26',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const Text('Jerusalem, Israel  -  5 km away'),
          const Text('Teacher at Elementary School'),
          const Text('Baptist  -  Never Married'),
          const SizedBox(height: 20),
          const Text('About Me', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
              'I love Jesus, meaningful conversations, worship, and helping others. I am looking for a godly partner who loves the Lord and wants to build a Christ-centered home. My heart is to glorify God in all I do.',
              style: TextStyle(height: 1.5)),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(
                child: FilledButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ChatScreen(name: 'Sarah'))),
                    child: const Text('Message'))),
            const SizedBox(width: 10),
            Expanded(
                child: OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MatchActionScreen(
                                  title: 'Liked Sarah',
                                  icon: Icons.favorite_border,
                                  description:
                                      'Your like has been recorded from Sarah\'s profile.',
                                ))),
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Like'))),
          ]),
        ]),
      );
}
