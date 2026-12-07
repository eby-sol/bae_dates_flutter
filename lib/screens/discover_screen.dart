import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'action_screens.dart';
import 'matches_screen.dart';
import 'activity_screen.dart';
import 'account_screen.dart';
import 'messages_screen.dart';
import 'profile_screen.dart';
import 'filters_screen.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  void nav(BuildContext c, int i) {
    if (i == 1) {
      Navigator.push(
          c, MaterialPageRoute(builder: (_) => const MatchesScreen()));
    }
    if (i == 2) {
      Navigator.push(
          c, MaterialPageRoute(builder: (_) => const MessagesScreen()));
    }
    if (i == 3) {
      Navigator.push(
          c, MaterialPageRoute(builder: (_) => const ActivityScreen()));
    }
    if (i == 4) {
      Navigator.push(
          c, MaterialPageRoute(builder: (_) => const AccountScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.menu),
          title: const Text('Discover'),
          actions: [
            IconButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const FiltersScreen())),
                icon: const Icon(Icons.filter_alt_outlined))
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ProfileScreen())),
                child: ImageCard(
                  image: BaeDatesApp.sarahImage,
                  height: double.infinity,
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: Chip(
                            backgroundColor: BaeDatesApp.burgundy,
                            label: Text('New Here',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ),
                        Spacer(),
                        Text('Sarah, 26',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold)),
                        Text('Jerusalem, Israel  -  5 km away',
                            style: TextStyle(color: Colors.white)),
                        Text('Teacher  -  Baptist',
                            style: TextStyle(color: Colors.white)),
                        SizedBox(height: 8),
                        Text('Looking for a godly life partner',
                            style: TextStyle(color: Colors.white)),
                        Text('"She is clothed with strength & dignity."',
                            style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              FloatingActionButton(
                  heroTag: 'x',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MatchActionScreen(
                                title: 'Passed',
                                icon: Icons.close,
                                description:
                                    'This profile was skipped. The next match can be loaded from this flow.',
                              ))),
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.close, color: BaeDatesApp.ink)),
              FloatingActionButton.large(
                  heroTag: 'heart',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MatchActionScreen(
                                title: 'Liked Sarah',
                                icon: Icons.favorite,
                                description:
                                    'Your like has been recorded. If Sarah likes you back, this becomes a match.',
                              ))),
                  backgroundColor: BaeDatesApp.burgundy,
                  child: const Icon(Icons.favorite, color: Colors.white)),
              FloatingActionButton(
                  heroTag: 'star',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MatchActionScreen(
                                title: 'Super Liked Sarah',
                                icon: Icons.star_border,
                                description:
                                    'Your priority like is ready for the premium matching flow.',
                              ))),
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.star_border,
                      color: BaeDatesApp.burgundy)),
            ]),
          ]),
        ),
        bottomNavigationBar: BottomNav(index: 0, onTap: (i) => nav(context, i)),
      );
}
