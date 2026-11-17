import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/authProviderForGM.dart';
import '../../profile/controller/gm_profile_provider.dart';

const String generalManagerVersion = "3";

class SidebarForGM extends StatefulWidget {
  const SidebarForGM({super.key});

  @override
  State<SidebarForGM> createState() => _SidebarForGMState();
}

class _SidebarForGMState extends State<SidebarForGM> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileProvider =
          Provider.of<GMProfileProvider>(context, listen: false);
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
    final sidebarProvider = Provider.of<DashboardScreenProviderForGM>(context);
    final provider = Provider.of<SideBarProviderForGM>(context);
    return Container(
      width: 290,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ListView(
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
                          .child("GM_MANAGER_VERSION")
                          .get(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done &&
                            snapshot.hasData &&
                            snapshot.data!.value != null) {
                          final serverVersion = snapshot.data!.value.toString();

                          if (serverVersion != generalManagerVersion) {
                            return PulsingUpdateBadge(
                              currentVersion: generalManagerVersion,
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
                            text: "Version: $generalManagerVersion",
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
            tilePadding: EdgeInsets.symmetric(horizontal: 16),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.selectedIndex == 0
                ? sidebarProvider.isHomeToggleExpanded
                : false,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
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
              sidebarProvider.homeToggleExpansion();
            },
            childrenPadding: EdgeInsets.all(0),
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 0,
                onTap: () {
                  sidebarProvider.setSelectedIndex(0);
                },
                title: 'Dashboard',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  sidebarProvider.setSelectedIndex(1);
                },
                title: 'Reports',
              ),
            ],
          ),
          ExpansionTile(
            tilePadding: EdgeInsets.symmetric(horizontal: 16),
            showTrailingIcon: false,
            childrenPadding: EdgeInsets.all(0),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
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
              sidebarProvider.salesToggleExpansion();
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 2,
                onTap: () {
                  sidebarProvider.setSelectedIndex(2);
                },
                title: 'Routes',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () {
                  sidebarProvider.setSelectedIndex(3);
                },
                title: 'Sales Executives',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedIndex(4);
                },
                title: 'Salesman',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedIndex(5);
                },
                title: 'Driver',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 6,
                onTap: () {
                  sidebarProvider.setSelectedIndex(6);
                },
                title: 'Customers',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 7,
                onTap: () {
                  sidebarProvider.setSelectedIndex(7);
                },
                title: 'New Customers',
              ),
            ],
          ),
          ExpansionTile(
            tilePadding: EdgeInsets.symmetric(horizontal: 16),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 50,
              color: provider.isAccountsToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/BranchManager/AccountsIcon.png',
                    scale: 4,
                    color: provider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Accounts',
                    fontSize: 16,
                    fontweight: wt500,
                    color: provider.isAccountsToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: provider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    provider.isAccountsToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              provider.accountsToggleExpansion();
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedIndex(20);
                },
                title: 'Dashboard',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedIndex(21);
                },
                title: 'Settlement Reports',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 22,
                onTap: () {
                  sidebarProvider.setSelectedIndex(22);
                },
                title: 'Credit Settlement',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 23,
                onTap: () {
                  sidebarProvider.setSelectedIndex(23);
                },
                title: 'Corporate Customer',
              ),
            ],
          ),
          ExpansionTile(
            tilePadding: EdgeInsets.symmetric(horizontal: 16),
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 50,
              color: provider.isStoreToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/web/BranchManager/StoreIcon.png',
                    scale: 4,
                    color:
                        provider.isStoreToggleExpanded ? whiteFFFF : grey5454,
                  ),
                  SizedBox(width: 8),
                  Text_Widget(
                    text: 'Store',
                    fontSize: 16,
                    fontweight: wt500,
                    color: provider.isStoreToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color:
                        provider.isStoreToggleExpanded ? whiteFFFF : grey5454,
                    provider.isStoreToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              provider.storeToggleExpansion();
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 24,
                onTap: () {
                  sidebarProvider.setSelectedIndex(24);
                },
                title: 'Current Status',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 25,
                onTap: () {
                  sidebarProvider.setSelectedIndex(25);
                },
                title: 'Routes',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 26,
                onTap: () {
                  sidebarProvider.setSelectedIndex(26);
                },
                title: 'Inventory Reports',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 27,
                onTap: () {
                  sidebarProvider.setSelectedIndex(27);
                },
                title: 'Store Operators',
              ),
            ],
          ),
          // ExpansionTile(
          //   tilePadding: EdgeInsets.symmetric(horizontal: 16),
          //   showTrailingIcon: false,
          //   shape: RoundedRectangleBorder(
          //     side: BorderSide(color: Colors.transparent),
          //   ),
          //   backgroundColor: Colors.white,
          //   title: Container(
          //     padding: EdgeInsets.symmetric(horizontal: 10),
          //     height: 50,
          //     color: provider.isAddRigionToggleExpanded ? blue3F9D : whiteFFFF,
          //     child: Row(
          //       children: [
          //         Image.asset(
          //           'assets/web/adminImages/region.png',
          //           scale: 4,
          //           color: provider.isAddRigionToggleExpanded
          //               ? whiteFFFF
          //               : grey5454,
          //         ),
          //         SizedBox(width: 8),
          //         Text_Widget(
          //           text: 'Add Region',
          //           fontSize: 16,
          //           fontweight: wt500,
          //           color: provider.isAddRigionToggleExpanded
          //               ? Colors.white
          //               : grey5454,
          //         ),
          //         Spacer(),
          //         Icon(
          //           color: provider.isAddRigionToggleExpanded
          //               ? whiteFFFF
          //               : grey5454,
          //           provider.isAddRigionToggleExpanded
          //               ? Icons.keyboard_arrow_up
          //               : Icons.keyboard_arrow_down,
          //         ),
          //       ],
          //     ),
          //   ),
          //   onExpansionChanged: (bool expanded) {
          //     provider.addRigionToggleExpansion();
          //   },
          //   children: [
          //     SideBarItemForGM(
          //       selected: sidebarProvider.selectedIndex == 28,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(28);
          //       },
          //       title: 'Add Building',
          //     ),
          //     SideBarItemForGM(
          //       selected: sidebarProvider.selectedIndex == 29,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(29);
          //       },
          //       title: 'Create Route',
          //     ),
          //     SideBarItemForGM(
          //       selected: sidebarProvider.selectedIndex == 30,
          //       onTap: () {
          //         sidebarProvider.setSelectedIndex(30);
          //       },
          //       title: 'Add Region',
          //     ),
          //   ],
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InkWell(
              onTap: () {
                sidebarProvider.setSelectedIndex(28);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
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
          ),
          sizedBoxHT15,
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Consumer<GMProfileProvider>(
                builder: (context55, profileProvider, child) {
              final profile = profileProvider.profileModel;
              final name = (profile != null && profile.displayName.isNotEmpty)
                  ? profile.displayName
                  : (profile?.fullName.isNotEmpty == true
                      ? profile!.fullName
                      : '');
              final designation =
                  (profile != null && profile.designation.isNotEmpty)
                      ? profile.designation
                      : '';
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
                              text: name.isEmpty ? '' : name,
                              maxLine: 2,
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: designation.isEmpty
                                  ? ''
                                  : designation,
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

class SideBarItemForGM extends StatelessWidget {
  const SideBarItemForGM(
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Container(
          color: selected ? greyF4F5 : whiteFFFF,
          padding: EdgeInsets.symmetric(horizontal: 20),
          height: 50,
          child: Center(
            child: ListTile(
              title: Text_Widget(
                text: title,
                fontSize: 16,
              ),
              onTap: onTap,
            ),
          ),
        ),
      ),
    );
  }
}
