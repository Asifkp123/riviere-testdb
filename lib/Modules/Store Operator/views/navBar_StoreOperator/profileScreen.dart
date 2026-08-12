import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class ProfileScreenForStoreOperator extends StatelessWidget {
  final String userId;
  final String userPhone;
  final String userName;
  final String userImage;
  final String? userRegion;

  const ProfileScreenForStoreOperator({
    Key? key,
    required this.userId,
    required this.userPhone,
    required this.userName,
    required this.userImage,
    this.userRegion,
  }) : super(key: key);

  Future<Map<String, dynamic>> _loadSavedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'operatorName': prefs.getString('operatorName') ?? prefs.getString('userName') ?? '',
      'operatorId': prefs.getString('operatorId') ?? prefs.getString('employeeId') ?? '',
      'operatorPhoneNumber': prefs.getString('operatorPhoneNumber') ?? prefs.getString('phoneNumber') ?? '',
      'operatorRegion': prefs.getString('operatorRegion') ?? prefs.getString('region') ?? '',
      'designation': prefs.getString('job_role') ?? prefs.getString('designation') ?? 'Store Operator',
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

            return Consumer<AuthProviderForStoreOperator>(
              builder: (context, authPro, child) {
                // Full name resolution
                String fullNameToShow = authPro.operatorName.isNotEmpty
                    ? authPro.operatorName
                    : (savedPrefs['operatorName']?.toString().isNotEmpty == true
                        ? savedPrefs['operatorName'].toString()
                        : (userName.isNotEmpty ? userName : 'Store Operator'));

                // First name resolution
                String firstNameToShow = authPro.operatorFirstName.isNotEmpty
                    ? authPro.operatorFirstName
                    : (fullNameToShow.trim().isNotEmpty
                        ? fullNameToShow.trim().split(' ').first
                        : 'Store Operator');

                // Emp ID resolution
                String empIdToShow = authPro.operatorEmployeeId.isNotEmpty
                    ? authPro.operatorEmployeeId
                    : (savedPrefs['operatorId']?.toString().isNotEmpty == true
                        ? savedPrefs['operatorId'].toString()
                        : (userId.isNotEmpty ? userId : 'N/A'));

                // Login Number resolution
                String phoneToShow = authPro.operatorPhone.isNotEmpty
                    ? authPro.operatorPhone
                    : (authPro.mobileNumber.isNotEmpty
                        ? authPro.mobileNumber
                        : (savedPrefs['operatorPhoneNumber']?.toString().isNotEmpty == true
                            ? savedPrefs['operatorPhoneNumber'].toString()
                            : (userPhone.isNotEmpty ? userPhone : 'N/A')));

                // Designation resolution
                String designationToShow = savedPrefs['designation']?.toString().isNotEmpty == true
                    ? savedPrefs['designation'].toString()
                    : 'Store Operator';

                // Region details resolution
                String regionToShow = authPro.operatorRegion.isNotEmpty
                    ? authPro.operatorRegion
                    : ((userRegion != null && userRegion!.isNotEmpty)
                        ? userRegion!
                        : (savedPrefs['operatorRegion']?.toString().isNotEmpty == true
                            ? savedPrefs['operatorRegion'].toString()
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
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: blueF3FF,
                                            image: DecorationImage(
                                              image: userImage.isNotEmpty
                                                  ? MemoryImage(base64Decode(userImage))
                                                  : const AssetImage('assets/person.png')
                                                      as ImageProvider,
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

                                      // Login Number Tile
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
                                  child: Consumer<AuthProviderForStoreOperator>(
                                    builder: (context15, authProSe, child) {
                                      return ElevatedButton.icon(
                                        onPressed: () {
                                          authProSe.logOutAlert(context);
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
                                Consumer<AuthProviderForStoreOperator>(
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
