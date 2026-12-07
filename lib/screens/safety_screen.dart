import 'package:flutter/material.dart';
import '../main.dart';
import 'action_screens.dart';
import 'verification_screen.dart';

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final rows = [
      (
        'Profile Verification',
        'We verify to keep our community safe',
        Icons.verified_user_outlined
      ),
      (
        'Private & Secure',
        'Your data is encrypted and secure',
        Icons.lock_outline
      ),
      (
        'Report & Block',
        'Report or block inappropriate users',
        Icons.report_outlined
      ),
      (
        'No Public Contact',
        'Keep your personal info private',
        Icons.contact_page_outlined
      ),
      (
        'Prayer Support',
        'We are here to pray with you',
        Icons.notifications_none
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Safety & Security')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...rows.map((x) => Card(
                  child: ListTile(
                leading: Icon(x.$3, color: BaeDatesApp.burgundy),
                title: Text(x.$1,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(x.$2),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  if (x.$1 == 'Profile Verification') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const VerificationScreen()));
                    return;
                  }
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => SimpleDestinationScreen(
                                title: x.$1,
                                icon: x.$3,
                                description:
                                    'Review and manage ${x.$1.toLowerCase()} from this safety section.',
                                buttonText: 'Done',
                              )));
                },
              ))),
          const SizedBox(height: 28),
          const Card(
              child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
                'Our mission is to provide a Christ-centered, safe, and respectful space for meaningful connections.',
                textAlign: TextAlign.center,
                style: TextStyle(color: BaeDatesApp.burgundy, height: 1.5)),
          )),
        ],
      ),
    );
  }
}
