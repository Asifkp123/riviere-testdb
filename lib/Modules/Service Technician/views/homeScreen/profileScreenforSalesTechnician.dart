import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class ProfileScreenForServiceTechnician extends StatelessWidget {
  final String userId;
  final String userPhone;
  final String userName;
  final String? userRegion;
  final String? userDesignation;

  const ProfileScreenForServiceTechnician({
    Key? key,
    required this.userId,
    required this.userPhone,
    required this.userName,
    this.userRegion,
    this.userDesignation,
  }) : super(key: key);

  Future<Map<String, dynamic>> _loadSavedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'serviceTechnicianName': prefs.getString('serviceTechnicianName') ?? prefs.getString('userName') ?? '',
      'serviceTechnicianFirstName': prefs.getString('serviceTechnicianFirstName') ?? prefs.getString('firstName') ?? '',
      'serviceTechnicianEmployeeId': prefs.getString('serviceTechnicianEmployeeId') ?? prefs.getString('userId') ?? prefs.getString('employeeId') ?? '',
      'serviceTechnicianPhone': prefs.getString('serviceTechnicianPhone') ?? prefs.getString('phoneNumber') ?? '',
      'serviceTechnicianRegion': prefs.getString('serviceTechnicianRegion') ?? prefs.getString('region') ?? '',
      'serviceTechnicianDesignation': prefs.getString('serviceTechnicianDesignation') ?? prefs.getString('job_role') ?? prefs.getString('designation') ?? 'Service Technician',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Profile',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future: _loadSavedPrefs(),
          builder: (context, prefsSnapshot) {
            final savedPrefs = prefsSnapshot.data ?? {};

            return Consumer<AuthProviderForServiceTechnician>(
              builder: (context, authPro, child) {
                // Full name resolution
                String fullNameToShow = authPro.serviceTechinicianName.isNotEmpty
                    ? authPro.serviceTechinicianName
                    : (savedPrefs['serviceTechnicianName']?.toString().isNotEmpty == true
                        ? savedPrefs['serviceTechnicianName'].toString()
                        : (userName.isNotEmpty ? userName : 'Service Technician'));

                // First name resolution
                String firstNameToShow = authPro.serviceTechnicianFirstName.isNotEmpty
                    ? authPro.serviceTechnicianFirstName
                    : (savedPrefs['serviceTechnicianFirstName']?.toString().isNotEmpty == true
                        ? savedPrefs['serviceTechnicianFirstName'].toString()
                        : (fullNameToShow.trim().isNotEmpty
                            ? fullNameToShow.trim().split(' ').first
                            : 'Service Technician'));

                // Emp ID resolution
                String empIdToShow = authPro.serviceTechinicianEmployeeId.isNotEmpty
                    ? authPro.serviceTechinicianEmployeeId
                    : (savedPrefs['serviceTechnicianEmployeeId']?.toString().isNotEmpty == true
                        ? savedPrefs['serviceTechnicianEmployeeId'].toString()
                        : (userId.isNotEmpty ? userId : 'N/A'));

                // Phone resolution
                String phoneToShow = authPro.serviceTechinicianPhone.isNotEmpty
                    ? authPro.serviceTechinicianPhone
                    : (authPro.mobileNumber.isNotEmpty
                        ? authPro.mobileNumber
                        : (savedPrefs['serviceTechnicianPhone']?.toString().isNotEmpty == true
                            ? savedPrefs['serviceTechnicianPhone'].toString()
                            : (userPhone.isNotEmpty ? userPhone : 'N/A')));

                // Designation resolution
                String designationToShow = authPro.serviceTechinicianDesignation.isNotEmpty
                    ? authPro.serviceTechinicianDesignation
                    : ((userDesignation != null && userDesignation!.isNotEmpty)
                        ? userDesignation!
                        : (savedPrefs['serviceTechnicianDesignation']?.toString().isNotEmpty == true
                            ? savedPrefs['serviceTechnicianDesignation'].toString()
                            : 'Service Technician'));

                // Region details resolution
                String regionToShow = authPro.serviceTechinicianRegion.isNotEmpty
                    ? authPro.serviceTechinicianRegion
                    : ((userRegion != null && userRegion!.isNotEmpty)
                        ? userRegion!
                        : (savedPrefs['serviceTechnicianRegion']?.toString().isNotEmpty == true
                            ? savedPrefs['serviceTechnicianRegion'].toString()
                            : 'N/A'));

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
                            padding: const EdgeInsets.only(
                                left: 16.0, right: 16.0, top: 16.0),
                            child: Column(
                              children: [
                                // Single Unified Profile Card
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20.0),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [whiteFFFF, blueDBF3],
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
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: blueF3FF,
                                            image: DecorationImage(
                                              image: AssetImage('assets/person.png'),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      // First Name Only under Avatar
                                      Text(
                                        firstNameToShow,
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
                                          color: whiteF1F1),

                                      // Full Name Tile
                                      _buildInfoTile(
                                        icon: Icons.person_outline,
                                        label: 'Full Name',
                                        value: fullNameToShow,
                                      ),
                                      const SizedBox(height: 14),

                                      // Emp ID Tile
                                      _buildInfoTile(
                                        icon: Icons.badge_outlined,
                                        label: 'Emp ID',
                                        value: empIdToShow,
                                      ),
                                      const SizedBox(height: 14),

                                      // Phone Number Tile
                                      _buildInfoTile(
                                        icon: Icons.phone_android_outlined,
                                        label: 'Phone Number',
                                        value: phoneToShow,
                                      ),
                                      const SizedBox(height: 14),

                                      // Designation Tile
                                      _buildInfoTile(
                                        icon: Icons.work_outline,
                                        label: 'Designation',
                                        value: designationToShow,
                                      ),
                                      const SizedBox(height: 14),

                                      // Region Details Tile
                                      _buildInfoTile(
                                        icon: Icons.location_city_outlined,
                                        label: 'Region Details',
                                        value: regionToShow,
                                      ),
                                    ],
                                  ),
                                ),

                                const Spacer(),

                                // Logout Action Button
                                SizedBox(
                                  width: 170,
                                  child: Consumer<AuthProviderForServiceTechnician>(
                                    builder: (context15, authProSe, child) {
                                      return ElevatedButton.icon(
                                        onPressed: () {
                                          authProSe.logOutAlertST(context);
                                        },
                                        icon: const Icon(Icons.logout_rounded,
                                            size: 18),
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
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // App Version Footer
                                Consumer<AuthProviderForServiceTechnician>(
                                  builder: (context12, value2, child) {
                                    return Text(
                                      "App version ${value2.currentVersion.isNotEmpty ? value2.currentVersion : '1.0.1'}",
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
            );
          },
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
