import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/admin_profile_provider.dart';
import '../model/admin_profile_model.dart';

class AdminProfileScreen extends StatefulWidget {
  final String? adminName;
  final String? adminPhone;

  const AdminProfileScreen({
    super.key,
    this.adminName,
    this.adminPhone,
  });

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AdminProfileProvider>(
      create: (context) => AdminProfileProvider()
        ..fetchProfile(
          context: context,
          adminPhone: widget.adminPhone,
          adminName: widget.adminName,
        ),
      child: Consumer<AdminProfileProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Scaffold(
              backgroundColor: Colors.white,
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (provider.errorMessage != null && provider.profileModel == null) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      provider.errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => provider.fetchProfile(
                        context: context,
                        adminPhone: widget.adminPhone,
                        adminName: widget.adminName,
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final AdminProfileModel profile = provider.profileModel ??
              AdminProfileModel(
                fullName: widget.adminName ?? 'Admin',
                empId: 'N/A',
                loginNumber: widget.adminPhone ?? 'N/A',
                designation: 'Admin',
                region: 'All Regions',
              );

          return _buildProfileUI(context, provider, profile);
        },
      ),
    );
  }

  ImageProvider _getProfileImage(String? imageStr) {
    if (imageStr != null && imageStr.trim().isNotEmpty) {
      return NetworkImage(imageStr.trim());
    }
    return const AssetImage('assets/person.png');
  }

  Widget _buildProfileUI(
    BuildContext context,
    AdminProfileProvider provider,
    AdminProfileModel profile,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  const Text(
                    'Profile Details',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () => provider.logout(context),
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text('Logout'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.red,
                      elevation: 0,
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Profile Card
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.white, Color(0xFFEAF4FF)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 90,
                        height: 90,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD6E9FF),
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          backgroundImage: _getProfileImage(profile.imageStr),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.displayName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Divider(height: 32),
                      _infoTile(
                        icon: Icons.person_outline,
                        label: 'Full Name',
                        value: profile.fullName,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.badge_outlined,
                        label: 'Emp ID',
                        value: profile.empId,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.phone_android_outlined,
                        label: 'Login Number',
                        value: profile.loginNumber,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.work_outline,
                        label: 'Designation',
                        value: profile.designation,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.location_city_outlined,
                        label: 'Region Details',
                        value: profile.region,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFD6E9FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF1E3A5F), size: 20),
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
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
