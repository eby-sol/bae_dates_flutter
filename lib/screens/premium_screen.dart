import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'action_screens.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Bae Dates Premium')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const SizedBox(height: 20),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [
                  BaeDatesApp.gold,
                  BaeDatesApp.burgundy,
                  BaeDatesApp.rose,
                  BaeDatesApp.clay,
                ],
              ).createShader(bounds),
              child: const Icon(Icons.workspace_premium,
                  size: 92, color: Colors.white),
            ),
            const Text('Unlock more with Premium',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Grow deeper connections with the right person.',
                textAlign: TextAlign.center),
            const SizedBox(height: 28),
            ...[
              'See who liked you',
              'Unlimited likes',
              'Advanced filters',
              'Read receipts',
              'Priority support'
            ].map((x) => ListTile(
                leading: const Icon(Icons.favorite_border,
                    color: BaeDatesApp.burgundy),
                title: Text(x),
                trailing: const Icon(Icons.check_circle,
                    color: BaeDatesApp.burgundy))),
            const Spacer(),
            PrimaryButton(
                text: 'Get Premium',
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const PremiumCheckoutScreen()))),
          ]),
        ),
      );
}
