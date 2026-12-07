import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'action_screens.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController(text: 'David Cohen');
  final locationController = TextEditingController(text: 'Tel Aviv, Israel');
  final workController = TextEditingController(text: 'Product Designer');
  final denominationController = TextEditingController(text: 'Baptist');
  final aboutController = TextEditingController(
    text:
        'I value faith, honest conversations, family, and building a meaningful Christ-centered future.',
  );

  @override
  void dispose() {
    nameController.dispose();
    locationController.dispose();
    workController.dispose();
    denominationController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('View & Edit Profile')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Center(child: AvatarCircle('D', radius: 58)),
            const SizedBox(height: 12),
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SimpleDestinationScreen(
                              title: 'Change Photo',
                              icon: Icons.camera_alt_outlined,
                              description:
                                  'Choose or capture a new profile photo from this flow.',
                              buttonText: 'Done',
                            ))),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Change Photo'),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: 'Location'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: workController,
              decoration: const InputDecoration(labelText: 'Work'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: denominationController,
              decoration: const InputDecoration(labelText: 'Denomination'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: aboutController,
              minLines: 4,
              maxLines: 6,
              decoration: const InputDecoration(labelText: 'About Me'),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
                text: 'Save Changes',
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SimpleDestinationScreen(
                              title: 'Profile Saved',
                              icon: Icons.check_circle_outline,
                              description:
                                  'Your profile changes are ready to be saved to the backend.',
                              buttonText: 'Done',
                            )))),
          ],
        ),
      );
}

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Account Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _SettingsTile(
              icon: Icons.email_outlined,
              title: 'Email Address',
              subtitle: 'david.cohen@example.com',
            ),
            _SettingsTile(
              icon: Icons.phone_android,
              title: 'Phone Number',
              subtitle: '+972 50 123 4567',
            ),
            _SettingsTile(
              icon: Icons.lock_outline,
              title: 'Password',
              subtitle: 'Update your password',
            ),
            _SettingsTile(
              icon: Icons.language,
              title: 'Language',
              subtitle: 'English',
            ),
            _SettingsTile(
              icon: Icons.delete_outline,
              title: 'Delete Account',
              subtitle: 'Permanently remove your account',
              destructive: true,
            ),
          ],
        ),
      );
}

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool matches = true;
  bool messages = true;
  bool likes = true;
  bool reminders = false;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Notification Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              value: matches,
              onChanged: (v) => setState(() => matches = v),
              title: const Text('New Matches'),
              secondary: const Icon(Icons.favorite_border),
            ),
            SwitchListTile(
              value: messages,
              onChanged: (v) => setState(() => messages = v),
              title: const Text('Messages'),
              secondary: const Icon(Icons.chat_bubble_outline),
            ),
            SwitchListTile(
              value: likes,
              onChanged: (v) => setState(() => likes = v),
              title: const Text('Likes'),
              secondary: const Icon(Icons.thumb_up_alt_outlined),
            ),
            SwitchListTile(
              value: reminders,
              onChanged: (v) => setState(() => reminders = v),
              title: const Text('Daily Reminders'),
              secondary: const Icon(Icons.notifications_active_outlined),
            ),
          ],
        ),
      );
}

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool showDistance = true;
  bool showOnline = true;
  bool verifiedOnly = false;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Privacy Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              value: showDistance,
              onChanged: (v) => setState(() => showDistance = v),
              title: const Text('Show Distance'),
              subtitle: const Text('Let matches see how far away you are'),
              secondary: const Icon(Icons.place_outlined),
            ),
            SwitchListTile(
              value: showOnline,
              onChanged: (v) => setState(() => showOnline = v),
              title: const Text('Show Online Status'),
              subtitle: const Text('Show when you are active'),
              secondary: const Icon(Icons.circle_outlined),
            ),
            SwitchListTile(
              value: verifiedOnly,
              onChanged: (v) => setState(() => verifiedOnly = v),
              title: const Text('Verified Profiles Only'),
              subtitle: const Text('Only let verified members contact you'),
              secondary: const Icon(Icons.verified_user_outlined),
            ),
          ],
        ),
      );
}

class PaymentSubscriptionScreen extends StatelessWidget {
  const PaymentSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Payment & Subscription')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Current Plan',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Free Plan'),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const PremiumCheckoutScreen())),
                      icon: const Icon(Icons.workspace_premium_outlined),
                      label: const Text('Upgrade to Premium'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const _SettingsTile(
              icon: Icons.credit_card,
              title: 'Payment Method',
              subtitle: 'Add or update your card',
            ),
            const _SettingsTile(
              icon: Icons.receipt_long_outlined,
              title: 'Billing History',
              subtitle: 'View past receipts',
            ),
          ],
        ),
      );
}

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Help & Support')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _SettingsTile(
              icon: Icons.question_answer_outlined,
              title: 'FAQ',
              subtitle: 'Answers to common questions',
            ),
            _SettingsTile(
              icon: Icons.mail_outline,
              title: 'Contact Support',
              subtitle: 'Send us a message',
            ),
            _SettingsTile(
              icon: Icons.report_problem_outlined,
              title: 'Report a Problem',
              subtitle: 'Tell us what went wrong',
            ),
            _SettingsTile(
              icon: Icons.policy_outlined,
              title: 'Community Guidelines',
              subtitle: 'Review our standards',
            ),
          ],
        ),
      );
}

class AboutBaeDatesScreen extends StatelessWidget {
  const AboutBaeDatesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('About Bae Dates')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(child: AvatarCircle('B', radius: 52)),
            const SizedBox(height: 16),
            const Center(
              child: Text('Bae Dates',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            const Center(child: Text('Version 1.0.0')),
            const SizedBox(height: 24),
            Text(
              'Bae Dates helps people build intentional, faith-centered connections with care, clarity, and respect.',
              textAlign: TextAlign.center,
              style: TextStyle(color: BaeDatesApp.ink.withValues(alpha: 0.78)),
            ),
            const SizedBox(height: 24),
            const _SettingsTile(
              icon: Icons.description_outlined,
              title: 'Terms of Service',
              subtitle: 'Read our terms',
            ),
            const _SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              subtitle: 'How we protect your data',
            ),
          ],
        ),
      );
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool destructive;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = destructive ? BaeDatesApp.burgundy : null;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            )),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SimpleDestinationScreen(
              title: title,
              icon: icon,
              description: destructive
                  ? 'Confirm this account action from here before making permanent changes.'
                  : 'Manage $title settings and details from this screen.',
              buttonText: 'Done',
            ),
          ),
        ),
      ),
    );
  }
}
