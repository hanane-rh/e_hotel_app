import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  static const _items = [
    _ContactItem(
      icon: Icons.phone_rounded,
      label: 'Phone',
      value: '+213 23 45 67 89',
      iconColor: kTeal,
      iconBg: Color(0xFF0C3028),
    ),
    _ContactItem(
      icon: Icons.email_rounded,
      label: 'Email',
      value: 'contact@\nstaynest.dz',
      iconColor: kBlue,
      iconBg: Color(0xFF0C2440),
    ),
    _ContactItem(
      icon: Icons.location_on_rounded,
      label: 'Address',
      value: 'Algiers,\nAlgeria',
      iconColor: kAccent,
      iconBg: Color(0xFF2C1A08),
    ),
    _ContactItem(
      icon: Icons.language_rounded,
      label: 'Website',
      value: 'www.\nstaynest.dz',
      iconColor: kTeal,
      iconBg: Color(0xFF0C3028),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        children: [
          // Row 1
          Row(
            children: [
              Expanded(child: _ContactCard(item: _items[0])),
              const SizedBox(width: 10),
              Expanded(child: _ContactCard(item: _items[1])),
            ],
          ),
          const SizedBox(height: 10),
          // Row 2
          Row(
            children: [
              Expanded(child: _ContactCard(item: _items[2])),
              const SizedBox(width: 10),
              Expanded(child: _ContactCard(item: _items[3])),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final _ContactItem item;
  const _ContactCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kSurfaceAlt),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                    color: kTextSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.value,
                  style: const TextStyle(
                    color: kTextPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactItem {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final Color iconBg;

  const _ContactItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    required this.iconBg,
  });
}