import 'package:flutter/material.dart';
import '../widgets/common.dart';
import 'action_screens.dart';
import 'preferences_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String gender = 'Man';
  bool agreed = true;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Create Account')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('I am a', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Man', label: Text('Man')),
                ButtonSegment(value: 'Woman', label: Text('Woman')),
              ],
              selected: {gender},
              onSelectionChanged: (s) => setState(() => gender = s.first),
            ),
            const SizedBox(height: 20),
            const TextField(
                decoration: InputDecoration(
                    labelText: 'Full Name', hintText: 'Enter your full name')),
            const SizedBox(height: 12),
            const TextField(
                decoration: InputDecoration(
                    labelText: 'Email', hintText: 'Enter your email')),
            const SizedBox(height: 12),
            const TextField(
                obscureText: true,
                decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: Icon(Icons.visibility_outlined))),
            const SizedBox(height: 12),
            const TextField(
                obscureText: true,
                decoration: InputDecoration(labelText: 'Confirm Password')),
            const SizedBox(height: 14),
            CheckboxListTile(
              value: agreed,
              onChanged: (value) => setState(() => agreed = value ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                  'I agree to the Terms of Service and Privacy Policy',
                  style: TextStyle(fontSize: 13)),
            ),
            PrimaryButton(
              text: 'Create Account',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const PreferencesScreen())),
            ),
            const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Center(child: Text('or'))),
            OutlinedButton.icon(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const SocialSignInScreen(provider: 'Google'))),
                icon: const Icon(Icons.g_mobiledata),
                label: const Text('Continue with Google')),
            OutlinedButton.icon(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const SocialSignInScreen(provider: 'Apple'))),
                icon: const Icon(Icons.apple),
                label: const Text('Continue with Apple')),
          ],
        ),
      );
}
