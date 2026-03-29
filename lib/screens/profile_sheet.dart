import 'package:flutter/material.dart';

// ── App Palette (shared constants) ───────────────────────────────────────────
// Keep these in sync with dashboard_screen.dart
class AppColors {
  static const Color bg = Color(0xFF0D1B2A);
  static const Color surface = Color(0xFF162232);
  static const Color surfaceAlt = Color(0xFF1E3048);
  static const Color gold = Color(0xFFC9A84C);
  static const Color textPrimary = Color(0xFFF0E6D3);
  static const Color textSecondary = Color(0xFF8899AA);
  static const Color white = Color(0xFFFFFFFF);
}

// ─────────────────────────────────────────────────────────────────────────────
// ProfileBottomSheet
// Usage:
//   showModalBottomSheet(
//     context: context,
//     backgroundColor: Colors.transparent,
//     isScrollControlled: true,
//     builder: (_) => ProfileBottomSheet(userName: 'Ahmed'),
//   );
// ─────────────────────────────────────────────────────────────────────────────
class ProfileBottomSheet extends StatelessWidget {
  final String userName;

  const ProfileBottomSheet({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          // Avatar
          Container(
  width: 80,
  height: 80,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.surfaceAlt,
    border: Border.all(color: AppColors.gold, width: 3),
  ),
  child: const Icon(
    Icons.person,
    color: AppColors.gold,
    size: 40,
  ),
),


          const SizedBox(height: 14),

          Text(
            userName,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Premium Member',
            style: TextStyle(color: AppColors.gold, fontSize: 13),
          ),
          const SizedBox(height: 28),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const ProfileStatItem(label: 'Bookings', value: '12'),
              Container(width: 1, height: 40, color: AppColors.surfaceAlt),
              const ProfileStatItem(label: 'Favorites', value: '5'),
              Container(width: 1, height: 40, color: AppColors.surfaceAlt),
              const ProfileStatItem(label: 'Reviews', value: '8'),
            ],
          ),
          const SizedBox(height: 28),

          // Menu items
          ProfileMenuItem(
            icon: Icons.person_outline_rounded,
            label: 'Edit Profile',
            onTap: () => Navigator.pop(context),
          ),
          ProfileMenuItem(
            icon: Icons.bookmark_outline_rounded,
            label: 'My Bookings',
            onTap: () => Navigator.pop(context),
          ),
          ProfileMenuItem(
            icon: Icons.favorite_outline_rounded,
            label: 'Favorites',
            onTap: () => Navigator.pop(context),
          ),
          ProfileMenuItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            onTap: () => Navigator.pop(context),
          ),
          const SizedBox(height: 8),

          // Close button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.surfaceAlt),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text(
                'Close',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ProfileStatItem — a single stat column (value + label)
// ─────────────────────────────────────────────────────────────────────────────
class ProfileStatItem extends StatelessWidget {
  final String label;
  final String value;

  const ProfileStatItem({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.gold,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ProfileMenuItem — a single tappable row in the profile sheet
// ─────────────────────────────────────────────────────────────────────────────
class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.gold, size: 18),
      ),
      title: Text(
        label,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
        size: 20,
      ),
      onTap: onTap,
    );
  }
}