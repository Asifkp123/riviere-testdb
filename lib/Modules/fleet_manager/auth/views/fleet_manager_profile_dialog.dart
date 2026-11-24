import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/auth/models/fleet_manager_user_model.dart';

/// Modal dialog displaying authenticated Fleet Manager profile details
/// directly consumed from [AuthProviderFleetManager].
class FleetManagerProfileDialog extends StatelessWidget {
  final BuildContext? parentContext;
  final VoidCallback? onLogout;

  const FleetManagerProfileDialog({
    super.key,
    this.parentContext,
    this.onLogout,
  });

  static void show(
    BuildContext context, {
    VoidCallback? onLogout,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => FleetManagerProfileDialog(
        parentContext: context,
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFD6E9FF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1E3A5F),
              size: 16,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 1),
                Tooltip(
                  message: value.isNotEmpty ? value : '-',
                  child: Text(
                    value.isNotEmpty ? value : '-',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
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
    return Consumer<AuthProviderFleetManager>(
      builder: (context, authProvider, child) {
        final FleetManagerModel? user = authProvider.fleetManagerDetails;

        final String resolvedFirstName =
            user?.firstName.trim().isNotEmpty == true
                ? user!.firstName.trim()
                : (user?.staffName.trim().isNotEmpty == true
                    ? user!.staffName.trim()
                    : 'Fleet Manager');
        final String resolvedName = user?.staffName.isNotEmpty == true
            ? user!.staffName
            : 'Fleet Manager';
        final String resolvedEmpId = user?.staffEmployeeId ?? '';
        final String resolvedPhone = user?.staffPhoneNumber ?? '';
        final String resolvedDesignation = user?.staffJobRole.isNotEmpty == true
            ? user!.staffJobRole
            : 'Fleet Manager';
        final String resolvedRegion =
            (user != null && user.staffRegion.isNotEmpty)
                ? user.staffRegion.join(', ')
                : 'All Regions';

        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Container(
              padding: const EdgeInsets.all(20),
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Header
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Fleet Manager Profile',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Avatar
                    Container(
                      width: 72,
                      height: 72,
                      padding: const EdgeInsets.all(3),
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
                            size: 38,
                            color: Color(0xFF1E3A5F),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      resolvedFirstName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    // Info Section stacked vertically (no row layout)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFD6E9FF),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _infoTile(
                            icon: Icons.person_outline,
                            label: 'Full Name',
                            value: resolvedName,
                          ),
                          const SizedBox(height: 6),
                          _infoTile(
                            icon: Icons.badge_outlined,
                            label: 'Emp ID',
                            value: resolvedEmpId,
                          ),
                          const SizedBox(height: 6),
                          _infoTile(
                            icon: Icons.phone_android_outlined,
                            label: 'Login Number',
                            value: resolvedPhone,
                          ),
                          const SizedBox(height: 6),
                          _infoTile(
                            icon: Icons.work_outline,
                            label: 'Designation',
                            value: resolvedDesignation,
                          ),
                          const SizedBox(height: 6),
                          _infoTile(
                            icon: Icons.location_on_outlined,
                            label: 'Region',
                            value: resolvedRegion,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          final targetContext = parentContext ?? context;
                          Navigator.pop(context);
                          if (onLogout != null) {
                            onLogout!();
                          } else {
                            authProvider.logOutAlert(targetContext);
                          }
                        },
                        icon: const Icon(Icons.logout, size: 18),
                        label: const Text('Logout'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
