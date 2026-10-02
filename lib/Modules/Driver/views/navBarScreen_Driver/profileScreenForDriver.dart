import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Provider/authProviderForDriver.dart';
import '../../Provider/driver_profile_provider.dart';
import '../../model/driver_profile_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../../Salesman/controllers/salesManProvider.dart';

class ProfileScreenForDriver extends StatelessWidget {
  final String? userId;
  final String? userPhone;
  final String? userName;

  const ProfileScreenForDriver({
    super.key,
    this.userId,
    this.userPhone,
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DriverProfileProvider>(
      create: (context) => DriverProfileProvider()..fetchProfile(),
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Profile',
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: Consumer<DriverProfileProvider>(
            builder: (context, provider, child) {
              // Loading State
              if (provider.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              // Error State
              if (provider.errorMessage != null && provider.profileModel == null) {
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

              final DriverProfileModel? profile = provider.profileModel;

              final String fullName = profile?.fullName.isNotEmpty == true
                  ? profile!.fullName
                  : (userName ?? 'Driver');

              final String firstName = profile?.firstName.isNotEmpty == true
                  ? profile!.firstName
                  : (fullName.trim().isNotEmpty ? fullName.trim() : 'Driver');

              final String empId = profile?.empId.isNotEmpty == true
                  ? profile!.empId
                  : (userId ?? 'N/A');

              final String phone = profile?.loginNumber.isNotEmpty == true
                  ? profile!.loginNumber
                  : (userPhone ?? 'N/A');

              final String region = profile?.region.isNotEmpty == true
                  ? profile!.region
                  : 'N/A';

              final List<String> routes = profile?.routes ?? [];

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
                          horizontal: 16.0,
                          vertical: 16.0,
                        ),
                        child: Column(
                          children: [
                            // PROFILE CARD
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    whiteFFFF,
                                    blueDBF3,
                                  ],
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
                                  // PROFILE IMAGE
                                  Container(
                                    width: 86,
                                    height: 86,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: blueDBF3FF.withValues(alpha: 0.5),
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
                                      child: _buildProfileImage(profile?.imageStr ?? ''),
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  // NAME
                                  Text(
                                    firstName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  const Divider(
                                    height: 32,
                                    thickness: 1,
                                    color: whiteF1F1,
                                  ),

                                  // FULL NAME
                                  _buildInfoTile(
                                    icon: Icons.person_outline,
                                    label: 'Full Name',
                                    value: fullName,
                                  ),

                                  const SizedBox(height: 14),

                                  // EMP ID
                                  _buildInfoTile(
                                    icon: Icons.badge_outlined,
                                    label: 'Emp ID',
                                    value: empId,
                                    trailing: empId.isNotEmpty && empId != 'N/A'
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
                                                ClipboardData(text: empId),
                                              );
                                              ScaffoldMessenger.of(context)
                                                  .hideCurrentSnackBar();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Emp ID copied to clipboard',
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 13,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  backgroundColor: blue2C3F,
                                                  behavior:
                                                      SnackBarBehavior.floating,
                                                  duration:
                                                      const Duration(seconds: 2),
                                                ),
                                              );
                                            },
                                          )
                                        : null,
                                  ),

                                  const SizedBox(height: 14),

                                  // PHONE
                                  _buildInfoTile(
                                    icon: Icons.phone_android_outlined,
                                    label: 'Phone Number',
                                    value: phone,
                                  ),

                                  const SizedBox(height: 14),

                                  // REGION
                                  if (region != 'N/A') ...[
                                    _buildInfoTile(
                                      icon: Icons.location_city_outlined,
                                      label: 'Region',
                                      value: region,
                                    ),
                                    const SizedBox(height: 14),
                                  ],

                                  // ASSIGNED ROUTES
                                  _buildRoutesTile(routes),
                                ],
                              ),
                            ),

                            const Spacer(),

                            // LOGOUT BUTTON
                            // SizedBox(
                            //   width: 170,
                            //   child: ElevatedButton.icon(
                            //     onPressed: () {
                            //       provider.logout(context);
                            //     },
                            //     icon: const Icon(
                            //       Icons.logout_rounded,
                            //       size: 18,
                            //     ),
                            //     label: const Text(
                            //       'Logout',
                            //       style: TextStyle(
                            //         fontSize: 15,
                            //         fontWeight: FontWeight.w600,
                            //       ),
                            //     ),
                            //     style: ElevatedButton.styleFrom(
                            //       backgroundColor: Colors.white,
                            //       foregroundColor: Colors.red,
                            //       elevation: 0,
                            //       shape: RoundedRectangleBorder(
                            //         borderRadius: BorderRadius.circular(24),
                            //         side: const BorderSide(
                            //           color: Colors.red,
                            //           width: 1.5,
                            //         ),
                            //       ),
                            //       padding: const EdgeInsets.symmetric(
                            //         vertical: 12,
                            //       ),
                            //     ),
                            //   ),
                            // ),

                            Consumer2<AuthProviderForSalesMan, SalesManProvider>(
                              builder: (context15, salesManAuthPro, salesManPro, child) {
                                return FutureBuilder(
                                  future: Future.wait([
                                    salesManPro.salesmanSection(),
                                    salesManPro.fetchSMSharedPrefs(),
                                  ]),
                                  builder: (context, snapshot) {
                                    if (snapshot.hasData) {
                                      final prefs = snapshot.data![1] as Map<String, dynamic>;
                                      final phone = prefs["SM_phoneNumber"];

                                      if (phone != null) {
                                        return const SizedBox.shrink();
                                      }
                                    }
                                    return SizedBox(
                                      width: 170,
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          provider.logout(context);
                                        },
                                        icon: const Icon(
                                          Icons.logout_rounded,
                                          size: 18,
                                        ),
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
                                              color: Colors.red,
                                              width: 1.5,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                            const SizedBox(height: 16),

                            // App Version Footer
                            Consumer<AuthProviderForDriver>(
                              builder: (context, authPro, child) {
                                return Text(
                                  "App version ${authPro.currentVersion.isNotEmpty ? authPro.currentVersion : '1.0.1'}",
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
          child: Icon(
            icon,
            color: blue2C3F,
            size: 18,
          ),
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

  Widget _buildRoutesTile(List<String> routes) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: blueDBF3FF.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.map_outlined,
            color: blue2C3F,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Assigned Routes',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: grey5454,
                ),
              ),
              const SizedBox(height: 6),
              if (routes.isEmpty)
                Text(
                  'No routes assigned',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: black1111,
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: routes.map((route) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: blueDBF3FF,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: blue2C3F.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.route,
                            size: 13,
                            color: blue2C3F,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            route,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: blue2C3F,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
