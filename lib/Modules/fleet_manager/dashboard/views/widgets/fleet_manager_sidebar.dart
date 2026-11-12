import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'fleet_manager_profile_card.dart';

/// Sidebar for Fleet Manager web portal.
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
      width: 273,
      height: double.infinity,
      color: whiteFFFF,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand Logo
          SizedBox(
            width: 241,
            height: 32.96,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/agthia.png',
                  height: 32.96,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 10),
                Image.asset(
                  'assets/rivier_new.png',
                  height: 32.96,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Profile Card
          const FleetManagerProfileCard(),

          const SizedBox(height: 28),

          // Navigation Menu Items
          _buildNavItem(
            index: 0,
            svgAsset: "assets/fleet_manager/fleet_home.svg",
            label: "Home",
          ),
          const SizedBox(height: 8),
          _buildNavItem(
            index: 1,
            svgAsset: "assets/fleet_manager/checlist.svg",
            label: "Checklist",
          ),

          const Spacer(),

          // Log out Button
          InkWell(
            onTap: () {
              Provider.of<AuthProviderFleetManager>(context, listen: false)
                  .logOutAlert(context);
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
    required String svgAsset,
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
                SvgPicture.asset(
                  svgAsset,
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    isSelected
                        ? const Color(0xFF0077D7)
                        : const Color(0xFF6B7280),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 12),
                Text_Widget(
                  text: label,
                  fontSize: font13,
                  fontweight: isSelected ? wt600 : wt500,
                  color: isSelected
                      ? const Color(0xFF0077D7)
                      : const Color(0xFF6B7280),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
