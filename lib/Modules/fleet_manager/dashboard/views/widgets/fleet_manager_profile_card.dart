import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/fleet_manager_profile_dialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Profile card widget displayed in the Fleet Manager sidebar.
/// Retrieves and displays the manager's profile data from SharedPreferences.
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

  String _computeInitials(String displayName) {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) return "FM";
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, min(2, parts.first.length)).toUpperCase();
    }
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        final prefs = snapshot.data;
        final prefName = prefs?.getString('userName') ?? prefs?.getString('staffName');
        final prefRole = prefs?.getString('job_role') ?? prefs?.getString('staffJobRole');

        return Consumer<AuthProviderFleetManager>(
          builder: (context, authProvider, child) {
            final details = authProvider.fleetManagerDetails;

            final displayName = (name != null && name!.isNotEmpty)
                ? name!
                : (details?.staffName.isNotEmpty == true
                    ? details!.staffName
                    : (prefName != null && prefName.isNotEmpty
                        ? prefName
                        : "Fleet Manager"));

            final displayRole = (role != null && role!.isNotEmpty)
                ? role!
                : (details?.staffJobRole.isNotEmpty == true
                    ? details!.staffJobRole
                    : (prefRole != null && prefRole.isNotEmpty
                        ? prefRole
                        : "Fleet Manager"));

            final displayInitials = initials ??
                (details != null
                    ? details.initials
                    : _computeInitials(displayName));

            return InkWell(
              onTap: onTap ??
                  () async {
                    // Fetch AuthProviderFleetManager.fleetManagerDetails only on Profile Card click
                    await authProvider.fetchFleetManagerDetails(
                      context: context,
                    );
                    if (!context.mounted) return;

                    FleetManagerProfileDialog.show(
                      context,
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
                            maxLine: 1,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text_Widget(
                            text: displayRole,
                            fontSize: font11,
                            fontweight: wt400,
                            color: grey7070,
                            maxLine: 1,
                            textOverflow: TextOverflow.ellipsis,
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
      },
    );
  }
}
