import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../controllers/authProviderForSalesMan.dart';
import '../controller/salesman_profile_provider.dart';
import '../model/salesman_profile_model.dart';

class ProfileScreenForSalesMan extends StatelessWidget {
  // These parameters are now optional – used as fallback if provider fails
  final String? userId;
  final String? userPhone;
  final String? userName;

  const ProfileScreenForSalesMan({
    super.key,
    this.userId,
    this.userPhone,
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SalesmanProfileProvider>(
      create: (context) => SalesmanProfileProvider()..fetchProfile(),
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Profile',
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: Consumer<SalesmanProfileProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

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
                        onPressed: () =>
                            provider.fetchProfile(), // retry without params
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              // Fallback model if provider data is null (shouldn't happen after error check)
              final SalesmanProfileModel profile = provider.profileModel ??
                  SalesmanProfileModel(
                    fullName: userName ?? '',
                    firstName: userName ?? '',
                    empId: userId ?? '',
                    loginNumber: userPhone ?? '',
                    designation: '',
                    region: '',
                    section: '',
                    routes: const [],
                  );

              return _buildProfileUI(context, provider, profile);
            },
          ),
        ),
      ),
    );
  }

  // ---- UI BUILDERS ----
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

  Widget _buildProfileUI(
    BuildContext context,
    SalesmanProfileProvider provider,
    SalesmanProfileModel profile,
  ) {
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
                          // Profile Card
                          Container(
                            width: double.infinity,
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
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                // Avatar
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
                                    child: _buildProfileImage(
                                        profile.imageStr ?? ''),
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
                                const Divider(
                                    height: 32, thickness: 1, color: whiteF1F1),

                                // Info Tiles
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

                                if (profile.region != 'N/A') ...[
                                  _buildInfoTile(
                                    icon: Icons.location_city_outlined,
                                    label: 'Region',
                                    value: profile.region,
                                  ),
                                  const SizedBox(height: 14),
                                ],

                                // Routes & Section Row
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: blueDBF3FF.withValues(alpha: 0.5),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.map_outlined,
                                          color: blue2C3F, size: 18),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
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
                                                profile.routes.isNotEmpty
                                                    ? Wrap(
                                                        spacing: 8,
                                                        runSpacing: 8,
                                                        children: profile.routes
                                                            .map((route) {
                                                          return Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        5),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: blueDBF3FF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              border:
                                                                  Border.all(
                                                                color: blue2C3F
                                                                    .withValues(
                                                                        alpha: 0.2),
                                                              ),
                                                            ),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                const Icon(
                                                                    Icons.route,
                                                                    size: 13,
                                                                    color:
                                                                        blue2C3F),
                                                                const SizedBox(
                                                                    width: 4),
                                                                Text(
                                                                  route,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color:
                                                                        blue2C3F,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }).toList(),
                                                      )
                                                     : Text(
                                                         'N/A',
                                                         style:
                                                             GoogleFonts.poppins(
                                                           fontSize: 14,
                                                           fontWeight:
                                                               FontWeight.w500,
                                                           color: black1111,
                                                         ),
                                                       ),
                                              ],
                                            ),
                                          ),
                                          if (profile.section != 'N/A') ...[
                                            const SizedBox(width: 12),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                const SizedBox(height: 12),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: blueDBF3FF,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    border: Border.all(
                                                      color: blue2C3F
                                                          .withValues(alpha: 0.2),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      const Icon(
                                                          Icons.layers_outlined,
                                                          size: 13,
                                                          color: blue2C3F),
                                                      const SizedBox(width: 4),
                                                      Text(
                                                        profile.section,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: blue2C3F,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(height: 16),

                          // Logout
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
                          Consumer<AuthProviderForSalesMan>(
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