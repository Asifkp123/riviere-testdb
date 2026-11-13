import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'fleet_manager_profile_card.dart';

/// Sidebar for Fleet Manager web portal.
class FleetManagerSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final double? width;

  const FleetManagerSidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    this.width = 273,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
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
                height: 23,
                decoration: const BoxDecoration(
                  color: Color(0xFF0077D7),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(4),
                    bottomRight: Radius.circular(4),
                  ),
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
