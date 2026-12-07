import 'package:flutter/material.dart';
import '../widgets/common.dart';
import 'action_screens.dart';
import 'account_detail_screens.dart';
import 'activity_screen.dart';
import 'discover_screen.dart';
import 'matches_screen.dart';
import 'messages_screen.dart';
import 'safety_screen.dart';
import 'premium_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
    if (index == 3) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const ActivityScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Membership', Icons.workspace_premium_outlined),
      ('Account Settings', Icons.settings_outlined),
      ('Notification Settings', Icons.notifications_none),
      ('Privacy Settings', Icons.shield_outlined),
      ('Payment & Subscription', Icons.credit_card),
      ('Safety & Security', Icons.verified_user_outlined),
      ('Help & Support', Icons.help_outline),
      ('About Bae Dates', Icons.info_outline),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        ListTile(
          leading: const AvatarCircle('D', radius: 28),
          title: const Text('David Cohen',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('View and edit your profile'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const EditProfileScreen())),
        ),
        const SizedBox(height: 10),
        Card(
            child: Column(
                children: rows
                    .map((x) => ListTile(
                          leading: Icon(x.$2),
                          title: Text(x.$1),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            if (x.$1 == 'Membership') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const PremiumScreen()));
                            }
                            if (x.$1 == 'Safety & Security') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SafetyScreen()));
                            }
                            if (x.$1 == 'Account Settings') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const AccountSettingsScreen()));
                            }
                            if (x.$1 == 'Notification Settings') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const NotificationSettingsScreen()));
                            }
                            if (x.$1 == 'Privacy Settings') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const PrivacySettingsScreen()));
                            }
                            if (x.$1 == 'Payment & Subscription') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const PaymentSubscriptionScreen()));
                            }
                            if (x.$1 == 'Help & Support') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const HelpSupportScreen()));
                            }
                            if (x.$1 == 'About Bae Dates') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const AboutBaeDatesScreen()));
                            }
                          },
                        ))
                    .toList())),
        const SizedBox(height: 16),
        OutlinedButton.icon(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SimpleDestinationScreen(
                          title: 'Logged Out',
                          icon: Icons.logout,
                          description:
                              'The sign-out flow is connected. Add session clearing here when authentication is enabled.',
                          buttonText: 'Done',
                        ))),
            icon: const Icon(Icons.logout),
            label: const Text('Log Out')),
      ]),
      bottomNavigationBar: BottomNav(index: 4, onTap: (i) => nav(context, i)),
    );
  }
}
