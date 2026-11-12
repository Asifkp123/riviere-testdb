import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/fleet_manager_profile_dialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Profile card widget displayed in the Fleet Manager sidebar.
class FleetManagerProfileCard extends StatelessWidget {
  final String? name;
  final String? role;
  final String? initials;
  final String? empId;
  final String? phone;
  final VoidCallback? onTap;

  const FleetManagerProfileCard({
    super.key,
    this.name,
    this.role,
    this.initials,
    this.empId,
    this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProviderFleetManager>(
      builder: (context, authProvider, child) {
        final details = authProvider.fleetManagerDetails;
        final displayName = (name != null && name!.isNotEmpty)
            ? name!
            : (details?.staffName.isNotEmpty == true
                ? details!.staffName
                : "Fleet Manager");
        final displayRole = (role != null && role!.isNotEmpty)
            ? role!
            : (details?.designation.isNotEmpty == true
                ? details!.designation
                : "Fleet Manager");
        final displayEmpId = empId ?? details?.empId ?? "";
        final displayPhone = phone ?? details?.staffPhone ?? "";
        final displayInitials = initials ??
            (details != null
                ? details.initials
                : (displayName.isNotEmpty ? displayName[0] : "FM"));

        return InkWell(
          onTap: onTap ??
              () {
                FleetManagerProfileDialog.show(
                  context,
                  adminName: displayName,
                  designation: displayRole,
                  empId: displayEmpId,
                  adminPhone: displayPhone,
                  onLogout: () {
                    authProvider.logOutAlert(context);
                  },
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
                    displayInitials,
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
                        text: displayName,
                        fontSize: font13,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      const SizedBox(height: 2),
                      Text_Widget(
                        text: displayRole,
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
      },
    );
  }
}
