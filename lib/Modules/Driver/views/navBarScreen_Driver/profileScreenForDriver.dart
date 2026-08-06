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
  final String userId;
  final String userPhone;
  final String userName;

  const ProfileScreenForDriver({
    Key? key,
    required this.userId,
    required this.userPhone,
    required this.userName,
  }) : super(key: key);

  Future<Map<String, dynamic>> _loadSavedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'userName': prefs.getString('userName') ?? '',
      'firstName': prefs.getString('firstName') ?? '',
      'driverEmployeeId': prefs.getString('driverEmployeeId') ?? prefs.getString('employeeId') ?? '',
      'phoneNumber': prefs.getString('phoneNumber') ?? prefs.getString('staff_phone') ?? prefs.getString('commonPhoneNumber') ?? '',
      'region': prefs.getString('region') ?? '',
      'route': prefs.getString('route') ?? '',
      'routes': prefs.getStringList('routeString') ?? [],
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

            return Consumer<AuthProviderForDriver>(
              builder: (context, authPro, child) {
                // Full name resolution
                String fullNameToShow = authPro.driverName.isNotEmpty
                    ? authPro.driverName
                    : (savedPrefs['userName']?.toString().isNotEmpty == true
                        ? savedPrefs['userName'].toString()
                        : (userName.isNotEmpty ? userName : 'Driver'));

                // First name resolution
                String firstNameToShow = authPro.driverFirstName.isNotEmpty
                    ? authPro.driverFirstName
                    : (savedPrefs['firstName']?.toString().isNotEmpty == true
                        ? savedPrefs['firstName'].toString()
                        : (fullNameToShow.trim().isNotEmpty
                            ? fullNameToShow.trim().split(' ').first
                            : 'Driver'));

                // Emp ID resolution
                String empIdToShow = authPro.driverEmployeeId.isNotEmpty
                    ? authPro.driverEmployeeId
                    : (savedPrefs['driverEmployeeId']?.toString().isNotEmpty == true
                        ? savedPrefs['driverEmployeeId'].toString()
                        : (userId.isNotEmpty ? userId : 'N/A'));

                // Phone / Login Number resolution
                String phoneToShow = authPro.driverPhone.isNotEmpty
                    ? authPro.driverPhone
                    : (authPro.mobileNumber.isNotEmpty
                        ? authPro.mobileNumber
                        : (savedPrefs['phoneNumber']?.toString().isNotEmpty == true
                            ? savedPrefs['phoneNumber'].toString()
                            : (userPhone.isNotEmpty ? userPhone : 'N/A')));

                // Region resolution
                String regionToShow = authPro.driverRegion.isNotEmpty
                    ? authPro.driverRegion
                    : (savedPrefs['region']?.toString().isNotEmpty == true
                        ? savedPrefs['region'].toString()
                        : 'N/A');

                // Routes resolution
                List<String> routesList = [];
                if (authPro.driverRouteNumber.isNotEmpty) {
                  routesList = [authPro.driverRouteNumber];
                } else if (authPro.userRoute.isNotEmpty) {
                  routesList = [authPro.userRoute];
                } else if (savedPrefs['route']?.toString().isNotEmpty == true) {
                  routesList = [savedPrefs['route'].toString()];
                } else if (savedPrefs['routes'] != null && (savedPrefs['routes'] as List).isNotEmpty) {
                  routesList = List<String>.from(savedPrefs['routes']);
                }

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
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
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
                                      const Divider(height: 32, thickness: 1, color: whiteF1F1),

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

                                      // Region Tile
                                      if (regionToShow != 'N/A') ...[
                                        _buildInfoTile(
                                          icon: Icons.location_city_outlined,
                                          label: 'Region',
                                          value: regionToShow,
                                        ),
                                        const SizedBox(height: 14),
                                      ],

                                      // Assigned Routes Tile
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: blueDBF3FF.withOpacity(0.5),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: const Icon(Icons.map_outlined, color: blue2C3F, size: 18),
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
                                                routesList.isNotEmpty
                                                    ? Wrap(
                                                        spacing: 8,
                                                        runSpacing: 8,
                                                        children: routesList.map((route) {
                                                          return Container(
                                                            padding: const EdgeInsets.symmetric(
                                                                horizontal: 10, vertical: 5),
                                                            decoration: BoxDecoration(
                                                              color: blueDBF3FF,
                                                              borderRadius: BorderRadius.circular(8),
                                                              border: Border.all(
                                                                color: blue2C3F.withOpacity(0.2),
                                                              ),
                                                            ),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                const Icon(Icons.route, size: 13, color: blue2C3F),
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
                                                      )
                                                    : Text(
                                                        'No routes assigned',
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
                                      ),
                                    ],
                                  ),
                                ),

                                const Spacer(),

                                // Logout Action Button with Salesman check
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
                                          child: Consumer<AuthProviderForDriver>(
                                            builder: (context15, authProSe, child) {
                                              return ElevatedButton.icon(
                                                onPressed: () {
                                                  authProSe.logOutAlert(context);
                                                },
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
                                              );
                                            },
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),

                                const SizedBox(height: 16),

                                // App Version Footer
                                Consumer<AuthProviderForDriver>(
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
                                const SizedBox(height: 16),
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
