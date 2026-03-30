import 'package:flutter/material.dart';

class MobileBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const MobileBottomNav({super.key, this.currentIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFF6D3C52);

    return SafeArea(
      top: false,
      child: Container(
        height: 68,
        decoration: const BoxDecoration(color: bgColor),
        child: Row(
          children: [
            _NavItem(
              imagePath: 'assets/images/mobile_home.png',
              isActive: currentIndex == 0,
              onTap: () => onTap?.call(0),
            ),
            _NavItem(
              imagePath: 'assets/images/mobile_mythology.png',
              isActive: currentIndex == 1,
              onTap: () => onTap?.call(1),
            ),
            _NavItem(
              imagePath: 'assets/images/mobile_user.png',
              isActive: currentIndex == 2,
              onTap: () => onTap?.call(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String imagePath;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.imagePath,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Opacity(
            opacity: isActive ? 1 : 0.85,
            child: Image.asset(
              imagePath,
              width: isActive ? 30 : 26,
              height: isActive ? 30 : 26,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
