import 'package:flutter/material.dart';
import '../main.dart';
import 'action_screens.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final rows = [
      (
        'Photo Verification',
        'Upload a clear photo of yourself',
        Icons.photo_camera_outlined
      ),
      ('ID Verification', 'Verify your identity', Icons.badge_outlined),
      ('Phone Verification', 'Verify your phone number', Icons.phone_android),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Verification')),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        const Card(
            child: Padding(
          padding: EdgeInsets.all(22),
          child: Row(children: [
            Icon(Icons.verified_user, size: 60, color: BaeDatesApp.burgundy),
            SizedBox(width: 16),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Verify your profile',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Verification helps build trust in our community.'),
                ])),
          ]),
        )),
        const SizedBox(height: 16),
        ...rows.map((x) => Card(
                child: ListTile(
              leading: Icon(x.$3),
              title: Text(x.$1),
              subtitle: Text(x.$2),
              trailing: const Icon(Icons.check_circle,
                  color: Color(0xFF2FA268)),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => SimpleDestinationScreen(
                            title: x.$1,
                            icon: x.$3,
                            description:
                                'Complete ${x.$1.toLowerCase()} from this step.',
                            buttonText: 'Done',
                          ))),
            ))),
        const SizedBox(height: 30),
        const Card(
            child: Padding(
          padding: EdgeInsets.all(22),
          child: Row(children: [
            Icon(Icons.check_circle, size: 48, color: BaeDatesApp.burgundy),
            SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('You are all set!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Your profile is verified.'),
            ]),
          ]),
        )),
      ]),
    );
  }
}
