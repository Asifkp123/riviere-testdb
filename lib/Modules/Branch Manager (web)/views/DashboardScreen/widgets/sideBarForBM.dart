import 'package:flutter/foundation.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/profile/controller/bm_profile_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

const String branchManagerVersion = "7";

class SidebarForBM extends StatefulWidget {
  @override
  State<SidebarForBM> createState() => _SidebarForBMState();
}

class _SidebarForBMState extends State<SidebarForBM> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileProvider =
          Provider.of<BMProfileProvider>(context, listen: false);
      if (profileProvider.profileModel == null && !profileProvider.isLoading) {
        profileProvider.fetchProfile(context);
      }
    });
  }

  Widget _buildSidebarImage(String imageStr) {
    String finalUrl = imageStr;
    if (finalUrl.contains('cors-anywhere-master-wyynhb4exq-uc.a.run.app/')) {
      finalUrl = finalUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', '');
    }
    if (finalUrl.isNotEmpty && finalUrl.startsWith('http')) {
      return SizedBox(
        width: 40,
        height: 40,
        child: ClipOval(
          child: Image.network(
            finalUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/person.png'),
            ),
          ),
        ),
      );
    }
    return const CircleAvatar(
      radius: 20,
      backgroundColor: Colors.white,
      backgroundImage: AssetImage('assets/person.png'),
    );
  }
  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context);
    final provider = Provider.of<SideBarProvider>(context);
    return Container(
      width: 250,
      height: double.infinity,
      //padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: ListView(
        // crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15.0, top: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Image.asset(
                      'assets/rivier_new.png',
                      scale: 5,
                    ),
                    sizedBoxHT15,
                    FutureBuilder<DataSnapshot>(
                      future: FirebaseDatabase.instance
                          .ref()
                          .child("0")
                          .child("BM_MANAGER_VERSION")
                          .get(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done &&
                            snapshot.hasData &&
                            snapshot.data!.value != null) {
                          final serverVersion = snapshot.data!.value.toString();

                          if (serverVersion != branchManagerVersion) {
                            return PulsingUpdateBadge(
                              currentVersion: branchManagerVersion,
                              latestVersion: serverVersion,
                            );
                          }
                        }

                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: blueF3FF.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: blue3F9D.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text_Widget(
                            text: "Version: $branchManagerVersion",
                            fontSize: font9,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        );
                      },
                    )
                  ],
                ),
              ],
            ),
          ),
          sizedBoxHT25,
          ExpansionTile(
            key: ValueKey(
                'home_${sidebarProvider.isHomeToggleExpanded}'), // Important: Dynamic key
            showTrailingIcon: false,
            shape: const RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.isHomeToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color:
                  sidebarProvider.isHomeToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/HomeIcon.png',
                    scale: 4,
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Home',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                    sidebarProvider.isHomeToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider.toggleSection('home');
            },
            children: [
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 0,
                onTap: () {
                  sidebarProvider.setSelectedIndex(0);
                },
                title: 'Dashboard',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  sidebarProvider.setSelectedIndex(1);
                },
                title: 'Reports',
              ),
            ],
          ),
          ExpansionTile(
            key: ValueKey('sales_${sidebarProvider.isSalesToggleExpanded}'),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.isSalesToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color:
                  sidebarProvider.isSalesToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/BranchManager/SalesIcon.png',
                    scale: 4,
                    color: sidebarProvider.isSalesToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Sale',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isSalesToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isSalesToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    sidebarProvider.isSalesToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider.toggleSection('sales');
            },
            children: [
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 2,
                onTap: () {
                  sidebarProvider.setSelectedIndex(2);
                },
                title: 'Routes',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () {
                  sidebarProvider.setSelectedIndex(3);
                },
                title: 'Sales Executives',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedIndex(4);
                },
                title: 'Salesman',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedIndex(5);
                },
                title: 'Driver',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 6,
                onTap: () {
                  sidebarProvider.setSelectedIndex(6);
                },
                title: 'Customers',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 7,
                onTap: () {
                  sidebarProvider.setSelectedIndex(7);
                },
                title: 'New Customers',
              ),
            ],
          ),

          /// Don't Remove Below commented Code
          // ExpansionTile(
          //   showTrailingIcon: false,
          //   shape: RoundedRectangleBorder(
          //     side: BorderSide(color: Colors.transparent),
          //   ),
          //   backgroundColor: Colors.white,
          //   //  initiallyExpanded: sidebarProvider.isCRMToggleExpanded,
          //   title: Container(
          //     padding: EdgeInsets.symmetric(horizontal: 10),
          //     width: 250,
          //     height: 50,
          //     color: sidebarProvider.isCRMToggleExpanded ? blue3F9D : whiteFFFF,
          //     child: Row(
          //       children: [
          //         Image.asset(
          //           'assets/web/BranchManager/CRMIcon.png',
          //           scale: 4,
          //           color: sidebarProvider.isCRMToggleExpanded
          //               ? whiteFFFF
          //               : grey5454,
          //         ),
          //         SizedBox(width: 8), // Add some spacing
          //         Text_Widget(
          //           text: 'CRM',
          //           fontSize: 16,
          //           fontweight: wt500,
          //           color: sidebarProvider.isCRMToggleExpanded
          //               ? Colors.white
          //               : grey5454,
          //         ),
          //         Spacer(),
          //         Icon(
          //           color: sidebarProvider.isCRMToggleExpanded
          //               ? whiteFFFF
          //               : grey5454,
          //           sidebarProvider.isCRMToggleExpanded
          //               ? Icons.keyboard_arrow_up
          //               : Icons.keyboard_arrow_down,
          //         ),
          //       ],
          //     ),
          //   ),
          //   onExpansionChanged: (bool expanded) {
          //     sidebarProvider
          //         .crmToggleExpansion(); // Toggle the expansion state
          //   },
          //   children: [
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 8,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(8);
          //       },
          //       title: 'Dashboard',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 9,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(9);
          //       },
          //       title: 'Total Raised Tickets',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 10,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(10);
          //       },
          //       title: 'Phone Orders',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 11,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(11);
          //       },
          //       title: 'Service Status',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 12,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(12);
          //       },
          //       title: 'Location Shifted',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 13,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(13);
          //       },
          //       title: 'New Customer',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 14,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(14);
          //       },
          //       title: 'On Vacation',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 15,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(15);
          //       },
          //       title: 'Split Account',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 16,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(16);
          //       },
          //       title: 'Other Call',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 17,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(17);
          //       },
          //       title: 'Existing Customer',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 18,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(18);
          //       },
          //       title: 'Pending Task',
          //     ),
          //     SideBarItemForBM(
          //       selected: sidebarProvider.selectedIndex == 19,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(19);
          //       },
          //       title: 'Agents',
          //     ),
          //   ],
          // ),
          /// Don't Remove Above commented Code
          ExpansionTile(
            key: ValueKey(
                'accounts_${sidebarProvider.isAccountsToggleExpanded}'),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.isAccountsToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color: sidebarProvider.isAccountsToggleExpanded
                  ? blue3F9D
                  : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/BranchManager/AccountsIcon.png',
                    scale: 4,
                    color: sidebarProvider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Accounts',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isAccountsToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    sidebarProvider.isAccountsToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider.toggleSection('accounts');
            },
            children: [
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedIndex(20);
                },
                title: 'Dashboard',
              ),
              // SideBarItemForBM(
              //   selected: sidebarProvider.selectedIndex == 21,
              //   onTap: () {
              //     sidebarProvider.setSelectedIndex(21);
              //   },
              //   title: 'Head Cashier',
              // ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedIndex(21);
                },
                title: 'Settlement Reports',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 22,
                onTap: () {
                  sidebarProvider.setSelectedIndex(22);
                },
                title: 'Credit Settlement',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 23,
                onTap: () {
                  sidebarProvider.setSelectedIndex(23);
                },
                title: 'Corporate Customer',
              ),
            ],
          ),
          ExpansionTile(
            key: ValueKey('store_${sidebarProvider.isStoreToggleExpanded}'),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color:
                  sidebarProvider.isStoreToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/BranchManager/StoreIcon.png',
                    scale: 4,
                    color: sidebarProvider.isStoreToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Store',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isStoreToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isStoreToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    sidebarProvider.isStoreToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider.toggleSection('store');
            },
            children: [
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 24,
                onTap: () {
                  sidebarProvider.setSelectedIndex(24);
                },
                title: 'Current Status',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 25,
                onTap: () {
                  sidebarProvider.setSelectedIndex(25);
                },
                title: 'Routes',
              ),
              SideBarItemForBM(
                selected: sidebarProvider.selectedIndex == 26,
                onTap: () {
                  sidebarProvider.setSelectedIndex(26);
                },
                title: 'Inventory Reports',
              ),
              // SideBarItemForBM(
              //   selected: sidebarProvider.selectedIndex == 27,
              //   onTap: () {
              //     sidebarProvider.setSelectedIndex(27);
              //   },
              //   title: 'Store Operators',
              // ),
            ],
          ),
          InkWell(
            onTap: () {
              sidebarProvider.setSelectedIndex(28);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color: sidebarProvider.selectedIndex == 28
                  ? blue3F9D
                  : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/icons/price.png',
                    scale: 4,
                    color: sidebarProvider.selectedIndex == 28
                        ? whiteFFFF
                        : grey5454,
                  ),
                  const SizedBox(width: 8),
                  Text_Widget(
                    text: 'Price Request',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.selectedIndex == 28
                        ? Colors.white
                        : grey5454,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT15,
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Consumer<BMProfileProvider>(
                builder: (context55, profileProvider, child) {
              final profile = profileProvider.profileModel;
              final name = (profile != null && profile.displayName.isNotEmpty)
                  ? profile.displayName
                  : (profile?.fullName.isNotEmpty == true
                      ? profile!.fullName
                      : 'Branch Manager');
              final designation =
                  (profile != null && profile.designation.isNotEmpty)
                      ? profile.designation
                      : 'Branch Manager';
              final imageStr = profile?.imageStr ?? '';

              return InkWell(
                onTap: () {
                  sidebarProvider.setSelectedIndex(30);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: sidebarProvider.selectedIndex == 30
                        ? blueF3FF
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: sidebarProvider.selectedIndex == 30
                        ? Border.all(color: blue3F9D.withOpacity(0.4))
                        : null,
                  ),
                  child: Row(
                    children: [
                      _buildSidebarImage(imageStr),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: name.isEmpty ? 'Branch Manager' : name,
                              maxLine: 2,
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: designation.isEmpty ? 'Branch Manager' : designation,
                              maxLine: 1,
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: font14,
                              color: grey5454,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class SideBarItemForBM extends StatelessWidget {
  const SideBarItemForBM(
      {super.key,
      required this.selected,
      required this.onTap,
      required this.title});
  final bool selected;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected ? greyF4F5 : whiteFFFF,
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: 250,
        height: 50,
        child: ListTile(
          title: Text(title),
          onTap: onTap,
        ),
      ),
    );
  }
}
