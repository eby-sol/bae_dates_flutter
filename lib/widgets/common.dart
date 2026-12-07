import 'package:flutter/material.dart';
import '../main.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: BaeDatesApp.burgundy,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child:
              Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
      );
}

class BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const BottomNav({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) => NavigationBar(
        selectedIndex: index,
        onDestinationSelected: onTap,
        height: 68,
        indicatorColor: BaeDatesApp.blush,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Discover'),
          NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people),
              label: 'Matches'),
          NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(Icons.chat_bubble),
              label: 'Messages'),
          NavigationDestination(
              icon: Icon(Icons.notifications_none),
              selectedIcon: Icon(Icons.notifications),
              label: 'Activity'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      );
}

class PhotoAvatar extends StatelessWidget {
  final String image;
  final double radius;

  const PhotoAvatar({super.key, required this.image, this.radius = 24});

  @override
  Widget build(BuildContext context) => CircleAvatar(
        radius: radius,
        backgroundColor: BaeDatesApp.blush,
        backgroundImage: AssetImage(image),
      );
}

class AvatarCircle extends StatelessWidget {
  final String initials;
  final double radius;
  const AvatarCircle(this.initials, {super.key, this.radius = 24});
  @override
  Widget build(BuildContext context) => CircleAvatar(
        radius: radius,
        backgroundColor: BaeDatesApp.blush,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: BaeDatesApp.border),
          ),
          alignment: Alignment.center,
          child: Text(initials,
              style: const TextStyle(
                  color: BaeDatesApp.burgundy, fontWeight: FontWeight.bold)),
        ),
      );
}

class FaithLogo extends StatelessWidget {
  final double size;
  final Color color;

  const FaithLogo({
    super.key,
    this.size = 74,
    this.color = BaeDatesApp.burgundy,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.favorite_border, size: size, color: color),
            Positioned(
              top: size * 0.02,
              child: Icon(Icons.add, size: size * 0.35, color: color),
            ),
            Icon(Icons.favorite, size: size * 0.45, color: color),
          ],
        ),
      );
}

class ImageCard extends StatelessWidget {
  final String image;
  final double height;
  final Widget? child;
  final BorderRadius borderRadius;

  const ImageCard({
    super.key,
    required this.image,
    required this.height,
    this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: borderRadius,
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(image, fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x11000000),
                      Color(0x00000000),
                      Color(0xCC261011),
                    ],
                  ),
                ),
              ),
              if (child != null) child!,
            ],
          ),
        ),
      );
}

class SoftIconBadge extends StatelessWidget {
  final IconData icon;
  final double size;

  const SoftIconBadge({super.key, required this.icon, this.size = 40});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: BaeDatesApp.blush,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: BaeDatesApp.border),
        ),
        child: Icon(icon, color: BaeDatesApp.burgundy, size: size * 0.52),
      );
}
