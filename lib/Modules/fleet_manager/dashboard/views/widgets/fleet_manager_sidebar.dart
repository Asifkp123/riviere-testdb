import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/login_screen_fleet_manager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'fleet_manager_profile_card.dart';

/// Reusable sidebar for the Fleet Manager web portal.
/// Displays:
/// 1. Top Agthia | Riviere logo.
/// 2. User profile card (Asif Muhammed - Fleet Manager).
/// 3. Navigation items: Home (index 0) and Checklist (index 1).
/// 4. Log out button at the bottom.
class FleetManagerSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const FleetManagerSidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: double.infinity,
      color: whiteFFFF,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/agthia.png',
                  height: 32,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
                const SizedBox(width: 10),
                Image.asset(
                  'assets/rivier_new.png',
                  height: 32,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/images/imagesplash.png',
                    height: 32,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Profile Card
          const FleetManagerProfileCard(),

          const SizedBox(height: 28),

          // Navigation Menu Items
          _buildNavItem(
            index: 0,
            icon: Icons.grid_view_rounded,
            label: "Home",
          ),
          const SizedBox(height: 8),
          _buildNavItem(
            index: 1,
            icon: Icons.assignment_outlined,
            label: "Checklist",
          ),

          const Spacer(),

          // Log out Button
          InkWell(
            onTap: () {
              callNextReplacement(const LoginScreenFleetManager(), context);
            },
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.logout_rounded,
                    color: red30000,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text_Widget(
                    text: "Log out",
                    fontSize: font13,
                    fontweight: wt600,
                    color: red30000,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = selectedIndex == index;

    return InkWell(
      onTap: () => onItemSelected(index),
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Active Blue Left Indicator Pill
          if (isSelected)
            Positioned(
              left: 0,
              child: Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF0077D7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),

          // Menu Item Content
          Container(
            margin: const EdgeInsets.only(left: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFEBF4FC) : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: isSelected ? const Color(0xFF0077D7) : const Color(0xFF6B7280),
                ),
                const SizedBox(width: 12),
                Text_Widget(
                  text: label,
                  fontSize: font13,
                  fontweight: isSelected ? wt600 : wt500,
                  color: isSelected ? const Color(0xFF0077D7) : const Color(0xFF6B7280),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
