import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';

class FleetManagerProfileDialog extends StatelessWidget {
  final String? adminName;
  final String? adminPhone;
  final String? empId;
  final String? designation;
  final VoidCallback? onLogout;

  const FleetManagerProfileDialog({
    super.key,
    this.adminName,
    this.adminPhone,
    this.empId,
    this.designation,
    this.onLogout,
  });

  static void show(
    BuildContext context, {
    String? adminName,
    String? adminPhone,
    String? empId,
    String? designation,
    VoidCallback? onLogout,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => FleetManagerProfileDialog(
        adminName: adminName,
        adminPhone: adminPhone,
        empId: empId,
        designation: designation,
        onLogout: onLogout,
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFD6E9FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1E3A5F),
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider =
        Provider.of<AuthProviderFleetManager>(context, listen: false);
    final details = authProvider.fleetManagerDetails;

    final resolvedName = (adminName != null && adminName!.isNotEmpty)
        ? adminName!
        : (details?.staffName.isNotEmpty == true
            ? details!.staffName
            : 'Fleet Manager');
    final resolvedEmpId = (empId != null && empId!.isNotEmpty)
        ? empId!
        : (details?.empId ?? '');
    final resolvedPhone = (adminPhone != null && adminPhone!.isNotEmpty)
        ? adminPhone!
        : (details?.staffPhone ?? '');
    final resolvedDesignation =
        (designation != null && designation!.isNotEmpty)
            ? designation!
            : (details?.designation.isNotEmpty == true
                ? details!.designation
                : 'Fleet Manager');

    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Colors.white,
                Color(0xFFEAF4FF),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFD6E9FF),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Fleet Manager Profile',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const Divider(height: 24),

                // Avatar
                Container(
                  width: 90,
                  height: 90,
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFD6E9FF),
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/person.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(
                        Icons.person,
                        size: 45,
                        color: Color(0xFF1E3A5F),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  resolvedName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 20),

                // Info Section inside Container card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFD6E9FF),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      _infoTile(
                        icon: Icons.person_outline,
                        label: 'Full Name',
                        value: resolvedName,
                      ),
                      const SizedBox(height: 12),
                      _infoTile(
                        icon: Icons.badge_outlined,
                        label: 'Emp ID',
                        value: resolvedEmpId,
                      ),
                      const SizedBox(height: 12),
                      _infoTile(
                        icon: Icons.phone_android_outlined,
                        label: 'Login Number',
                        value: resolvedPhone,
                      ),
                      const SizedBox(height: 12),
                      _infoTile(
                        icon: Icons.work_outline,
                        label: 'Designation',
                        value: resolvedDesignation,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Logout Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      if (onLogout != null) {
                        onLogout!();
                      } else {
                        authProvider.logOutAlert(context);
                      }
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

