import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Controllers/cc_manager_profile_provider.dart';
import '../../modalClass/cc_manager_profile_model.dart';

class CustomerCareManagerProfileScreen extends StatefulWidget {
  const CustomerCareManagerProfileScreen({super.key});

  @override
  State<CustomerCareManagerProfileScreen> createState() =>
      _CustomerCareManagerProfileScreenState();
}

class _CustomerCareManagerProfileScreenState
    extends State<CustomerCareManagerProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CCManagerProfileProvider>(
      create: (context) => CCManagerProfileProvider()..fetchProfile(),
      child: Consumer<CCManagerProfileProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Scaffold(
              backgroundColor: whiteF7F7,
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (provider.errorMessage != null && provider.profileModel == null) {
            return Scaffold(
              backgroundColor: whiteF7F7,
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
                      onPressed: () => provider.fetchProfile(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final CCManagerProfileModel profile = provider.profileModel ??
              CCManagerProfileModel(
                fullName: 'Customer Care Manager',
                firstName: 'Customer Care Manager',
                empId: '',
                loginNumber: '',
                designation: 'Customer Care Manager',
                region: '',
                customerCareType: 'N/A',
              );

          return _buildProfileUI(context, provider, profile);
        },
      ),
    );
  }

  Widget _buildProfileImage(String imageStr) {
    String finalUrl = imageStr;
    if (imageStr.isNotEmpty) {
      if (kIsWeb && finalUrl.startsWith('http') && !finalUrl.contains('cors-anywhere')) {
        finalUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$finalUrl';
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

  Widget _buildProfileUI(
    BuildContext context,
    CCManagerProfileProvider provider,
    CCManagerProfileModel profile,
  ) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Profile',
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                        child: Column(
                          children: [
                            // Profile Card
                            Container(
                              width: 600,
                              padding: const EdgeInsets.all(20.0),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [whiteFFFF, blueDBF3FF],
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
                                  // Profile Avatar
                                  Container(
                                    width: 86,
                                    height: 86,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: blueDBF3FF.withOpacity(0.5),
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
                                      child: _buildProfileImage(profile.imageStr ?? ''),
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Display Name
                                  Text(
                                    profile.displayName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Divider(height: 32, thickness: 1, color: whiteF1F1),

                                  // Full Name Tile
                                  _buildInfoTile(
                                    icon: Icons.person_outline,
                                    label: 'Full Name',
                                    value: profile.fullName,
                                  ),
                                  const SizedBox(height: 14),

                                  // Emp ID Tile
                                  if (profile.empId.isNotEmpty && profile.empId != 'N/A') ...[
                                    _buildInfoTile(
                                      icon: Icons.badge_outlined,
                                      label: 'Emp ID',
                                      value: profile.empId,
                                    ),
                                    const SizedBox(height: 14),
                                  ],

                                  // Phone Number Tile
                                  if (profile.loginNumber.isNotEmpty && profile.loginNumber != 'N/A') ...[
                                    _buildInfoTile(
                                      icon: Icons.phone_android_outlined,
                                      label: 'Phone Number',
                                      value: profile.loginNumber,
                                    ),
                                    const SizedBox(height: 14),
                                  ],

                                  // Designation Tile
                                  _buildInfoTile(
                                    icon: Icons.work_outline,
                                    label: 'Designation',
                                    value: profile.designation.isNotEmpty ? profile.designation : 'Customer Care Manager',
                                  ),
                                  const SizedBox(height: 14),

                                  // Region Tile
                                  if (profile.region.isNotEmpty && profile.region != 'N/A') ...[
                                    _buildInfoTile(
                                      icon: Icons.location_city_outlined,
                                      label: 'Region',
                                      value: profile.region,
                                    ),
                                    const SizedBox(height: 14),
                                  ],

                                  
                                  const SizedBox(height: 14),
                                ],
                              ),
                            ),

                            const SizedBox(height: 40),

                            // Logout Action Button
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
                                    side: const BorderSide(color: Colors.red, width: 1.5),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: blueDBF3FF.withOpacity(0.5),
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
      ],
    );
  }
}
