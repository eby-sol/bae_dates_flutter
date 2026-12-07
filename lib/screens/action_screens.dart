import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';

class SimpleDestinationScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;
  final String? buttonText;

  const SimpleDestinationScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    this.buttonText,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            Center(
              child: CircleAvatar(
                radius: 46,
                backgroundColor: BaeDatesApp.blush,
                child: Icon(icon, size: 46, color: BaeDatesApp.burgundy),
              ),
            ),
            const SizedBox(height: 20),
            Text(title,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description,
                textAlign: TextAlign.center,
                style: TextStyle(
                    height: 1.5, color: BaeDatesApp.ink.withValues(alpha: 0.72))),
            if (buttonText != null) ...[
              const SizedBox(height: 28),
              PrimaryButton(
                text: buttonText!,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ],
        ),
      );
}

class FilterOptionScreen extends StatefulWidget {
  final String title;
  final String selected;
  final List<String> options;

  const FilterOptionScreen({
    super.key,
    required this.title,
    required this.selected,
    required this.options,
  });

  @override
  State<FilterOptionScreen> createState() => _FilterOptionScreenState();
}

class _FilterOptionScreenState extends State<FilterOptionScreen> {
  late String selected = widget.selected;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            RadioGroup<String>(
              groupValue: selected,
              onChanged: (value) => setState(() => selected = value!),
              child: Column(
                children: widget.options
                    .map((option) => Card(
                          child: RadioListTile<String>(
                            value: option,
                            title: Text(option),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              text: 'Apply',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
}

class SocialSignInScreen extends StatelessWidget {
  final String provider;

  const SocialSignInScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) => SimpleDestinationScreen(
        title: 'Continue with $provider',
        icon: provider == 'Apple' ? Icons.apple : Icons.g_mobiledata,
        description:
            'This screen is ready for the $provider authentication flow. Connect your sign-in provider here when backend auth is added.',
        buttonText: 'Back to Sign Up',
      );
}

class PremiumCheckoutScreen extends StatelessWidget {
  const PremiumCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Premium Checkout')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Bae Dates Premium',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Monthly plan - \$9.99'),
                    SizedBox(height: 12),
                    Text('Includes unlimited likes, advanced filters, read receipts, and priority support.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const TextField(
              decoration: InputDecoration(labelText: 'Card Number'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                    child: TextField(
                        decoration: InputDecoration(labelText: 'Expiry'))),
                SizedBox(width: 12),
                Expanded(
                    child:
                        TextField(decoration: InputDecoration(labelText: 'CVC'))),
              ],
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: 'Start Premium',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SimpleDestinationScreen(
                    title: 'Premium Activated',
                    icon: Icons.workspace_premium,
                    description:
                        'Your premium subscription flow is connected. Add payment processing here when the backend is ready.',
                    buttonText: 'Done',
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

class CallScreen extends StatelessWidget {
  final String name;

  const CallScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) => SimpleDestinationScreen(
        title: 'Call $name',
        icon: Icons.call_outlined,
        description:
            'Voice calling can start from here after realtime calling is connected.',
        buttonText: 'End',
      );
}

class MatchActionScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const MatchActionScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) => SimpleDestinationScreen(
        title: title,
        icon: icon,
        description: description,
        buttonText: 'Back to Discover',
      );
}
