import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'controllers/authProviderForSalesManager.dart';
import 'controllers/salesmanager_profile_provider.dart';
import 'modalClass/salesmanager_profile_model.dart';

class ProfileScreenForSalesManager extends StatelessWidget {
  final String? userId;
  final String? userName;
  final String? userPhone;
  final String? userRegion;

  const ProfileScreenForSalesManager({
    super.key,
    this.userId,
    this.userName,
    this.userPhone,
    this.userRegion,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SalesManagerProfileProvider>(
      create: (context) => SalesManagerProfileProvider()..fetchProfile(),
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Profile',
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: Consumer<SalesManagerProfileProvider>(
            builder: (context, provider, child) {
              // Loading State
              if (provider.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              // Error State
              if (provider.errorMessage != null &&
                  provider.profileModel == null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        provider.errorMessage!,
                        style: GoogleFonts.poppins(
                          color: Colors.red,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: provider.fetchProfile,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              final SalesManagerProfileModel? profile = provider.profileModel;

              if (profile == null) {
                return Center(
                  child: Text(
                    'Profile details not available',
                    style: GoogleFonts.poppins(fontSize: 15, color: grey5454),
                  ),
                );
              }

              final displayName = profile.firstName.isNotEmpty
                  ? profile.firstName
                  : (profile.fullName.isNotEmpty
                      ? profile.fullName
                      : (userName ?? ''));

            return LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 16.0),
                        child: Column(
                          children: [
                            // Profile Main Card
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [whiteFFFF, blueDBF3FF],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // Profile Image Avatar
                                  Container(
                                    width: 86,
                                    height: 86,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: blueDBF3FF.withValues(alpha: 0.6),
                                      shape: BoxShape.circle,
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 8,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: _buildProfileImage(
                                          profile.imageStr ?? ''),
                                    ),
                                  ),
                                  const SizedBox(height: 14),

                                  // Name
                                  Text(
                                    displayName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),
                                  const Divider(
                                    height: 32,
                                    thickness: 1,
                                    color: whiteF1F1,
                                  ),

                                  // Info List
                                  _buildInfoTile(
                                    icon: Icons.person_outline,
                                    label: 'Full Name',
                                    value: profile.fullName,
                                  ),
                                  const SizedBox(height: 14),

                                  _buildInfoTile(
                                    icon: Icons.badge_outlined,
                                    label: 'Emp ID',
                                    value: profile.empId,
                                    trailing: profile.empId.isNotEmpty &&
                                            profile.empId != 'N/A'
                                        ? IconButton(
                                            icon: const Icon(
                                              Icons.copy_rounded,
                                              size: 18,
                                              color: grey5454,
                                            ),
                                            tooltip: 'Copy Emp ID',
                                            splashRadius: 20,
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(),
                                            onPressed: () {
                                              Clipboard.setData(
                                                ClipboardData(
                                                    text: profile.empId),
                                              );
                                            },
                                          )
                                        : null,
                                  ),
                                  const SizedBox(height: 14),

                                  _buildInfoTile(
                                    icon: Icons.phone_android_outlined,
                                    label: 'Phone Number',
                                    value: profile.loginNumber,
                                  ),
                                  const SizedBox(height: 14),

                                  _buildInfoTile(
                                    icon: Icons.work_outline,
                                    label: 'Designation',
                                    value: profile.designation,
                                  ),
                                  const SizedBox(height: 14),

                                  _buildInfoTile(
                                    icon: Icons.location_city_outlined,
                                    label: 'Region',
                                    value: profile.region,
                                  ),
                                ],
                              ),
                            ),

                            const Spacer(),
                            const SizedBox(height: 16),

                            // Logout Button
                            SizedBox(
                              width: 170,
                              child: ElevatedButton.icon(
                                onPressed: () => provider.logout(context),
                                icon: const Icon(Icons.logout_rounded, size: 18),
                                label: const Text(
                                  'Logout',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.red,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    side: const BorderSide(
                                        color: Colors.red, width: 1.5),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // App Version Footer
                            Consumer<AuthProviderForSalesManager>(
                              builder: (context, authProvider, child) {
                                return Text(
                                  "App version ${authProvider.currentVersion.isNotEmpty ? authProvider.currentVersion : '1.0.1'}",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: grey5454,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    ),
  );
}

  Widget _buildProfileImage(String imageStr) {
    String finalUrl = imageStr;
    if (imageStr.isNotEmpty) {
      if (kIsWeb &&
          finalUrl.startsWith('http') &&
          !finalUrl.contains('cors-anywhere')) {
        finalUrl =
            'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$finalUrl';
      }
      return Image.network(
        finalUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            'assets/person.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.person,
              size: 45,
              color: Color(0xFF1E3A5F),
            ),
          );
        },
      );
    }
    return Image.asset(
      'assets/person.png',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.person,
        size: 45,
        color: Color(0xFF1E3A5F),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
    Widget? trailing,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: blueDBF3FF.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: blue2C3F, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: grey5454,
                ),
              ),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: black1111,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }
}
