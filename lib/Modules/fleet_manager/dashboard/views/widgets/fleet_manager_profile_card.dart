import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/fleet_manager_profile_dialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Profile card widget displayed in the Fleet Manager sidebar.
class FleetManagerProfileCard extends StatelessWidget {
  final String name;
  final String role;
  final String initials;
  final String? empId;
  final String? phone;
  final VoidCallback? onTap;

  const FleetManagerProfileCard({
    super.key,
    this.name = "Asif Muhammed",
    this.role = "Fleet Manager",
    this.initials = "AM",
    this.empId = "EMP-4821",
    this.phone = "+971 50 123 4567",
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ??
          () {
            FleetManagerProfileDialog.show(
              context,
              adminName: name,
              designation: role,
              empId: empId,
              adminPhone: phone,
            );
          },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1A3B8B),
              child: Text(
                initials,
                style: TextStyle(
                  color: whiteFFFF,
                  fontSize: font12,
                  fontWeight: wt700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(
                    text: name,
                    fontSize: font13,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  const SizedBox(height: 2),
                  Text_Widget(
                    text: role,
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey7070,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

