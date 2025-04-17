// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../Provider/StoreOperator_provider.dart';
// import '../Inventory/inventoryStoreOperator.dart';
// import '../routeHomeScreen/routeHomeScreen_storeOperator.dart';
// import '../stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
// import '../transferLog/stockTransterScreen.dart';
// class NavBar_storeOparator extends StatelessWidget {
//   const NavBar_storeOparator({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     // List of pages to display
//     final List<Widget> pages = [
//       const routeHomeScreen_storeOperator(),
//     const stockTranscferWithContinue2_ForStoreOperator(),
//     const StockTransferScreen_StoreOprator(),
//     InventoryStoreOperator(),
//
//     ];
//
//     return Scaffold(
//       appBar: AppBar(
//         scrolledUnderElevation: 0,
//         backgroundColor: Colors.white,
//         elevation: 0,
//         titleSpacing: 0,
//         leading: const CircleAvatar(
//           radius: 0.5,
//           backgroundColor: Colors.white,
//           child: CircleAvatar(
//             radius: 15,
//             backgroundColor: Colors.white,
//             backgroundImage: AssetImage('assets/person.png'),
//           ),
//         ),
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text_Widget(
//                   text: "Store Operator",
//                   fontSize: font14,
//                   color: blue3F9D,
//                   fontweight: wt600,
//                 ),
//                 Text_Widget(
//                   text: "Abu Dhabi",
//                   fontSize: font14,
//                   color: grey5454,
//                   fontweight: wt600,
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           Stack(
//             children: [
//               InkWell(
//                 onTap: () {},
//                 child: const Icon(
//                   Icons.notifications_outlined,
//                   color: blue3F9D,
//                 ),
//               ),
//               Positioned(
//                 right: 0,
//                 top: 0,
//                 child: CircleAvatar(
//                   radius: 7,
//                   backgroundColor: red3B30,
//                   child: Center(
//                     child: Text_Widget(
//                       text: "3",
//                       fontSize: font10,
//                       fontweight: wt400,
//                       color: whiteFFFF,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           sizedBoxWT8,
//         ],
//       ),
//       body: Consumer<StoreOperator_provider>(
//         builder: (context, provider, child) {
//           return pages[provider.selectedIndex];
//         },
//       ),
//       bottomNavigationBar: Consumer<StoreOperator_provider>(
//         builder: (context, provider, child) {
//           return Container(
//             width: width,
//             height: height / 8.4,
//             decoration: BoxDecoration(
//               color: blue3F9D,
//               boxShadow: [
//                 BoxShadow(
//                   color: black0000.withOpacity(0.2),
//                   spreadRadius: 1,
//                   blurRadius: 10,
//                   offset: const Offset(0, 0.75),
//                 ),
//               ],
//             ),
//             child: BottomNavigationBar(
//               currentIndex: provider.selectedIndex,
//               onTap: provider.setSelectedIndex,
//               backgroundColor: whiteFFFF,
//               selectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
//               unselectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
//               unselectedItemColor: black0000,
//               selectedItemColor: black0000,
//               showUnselectedLabels: true,
//               type: BottomNavigationBarType.fixed,
//               items: <BottomNavigationBarItem>[
//                 BottomNavigationBarItem(
//                   icon: _buildNavBarIcon(
//                     context,
//                     'assets/icons/routeIcon.png',
//                     provider.selectedIndex == 0,
//                   ),
//                   label: 'Route\n',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildNavBarIcon(
//                     context,
//                     'assets/icons/stockTransferSO_Icon.png',
//                     provider.selectedIndex == 1,
//                   ),
//                   label: '  Stock\nTransfer',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildNavBarIcon(
//                     context,
//                     'assets/icons/tranferListIcon.png',
//                     provider.selectedIndex == 2,
//                   ),
//                   label: 'Transfer Log\n',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildNavBarIcon(
//                     context,
//                     'assets/icons/inventoryIcon.png',
//                     provider.selectedIndex == 3,
//                   ),
//                   label: 'Transfer\n  Report',
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildNavBarIcon(BuildContext context, String assetPath, bool isSelected) {
//     return Container(
//       height: 32,
//       width: 32,
//       decoration: BoxDecoration(
//         color: isSelected ? blue3F9D : null,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Image.asset(
//         alignment: Alignment.center,
//         scale: 2,
//         assetPath,
//         color: isSelected ? whiteFFFF : black0000,
//       ),
//     );
//   }
// }
///updated
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/Notification/notificationScreen.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/profileScreen.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Provider/StoreOperator_provider.dart';
import '../Inventory/inventoryStoreOperator.dart';
import '../routeHomeScreen/routeHomeScreen_storeOperator.dart';
import '../stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import '../transferLog/stockTransterScreen.dart';

class NavBar_storeOparator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  NavBar_storeOparator(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  // List of pages to display

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      routeHomeScreen_storeOperator(
        addedByName: addedByName,
        addedById: addedById,
        addedByPhone: addedByPhone,
      ),

      stockTranscferWithContinue2_ForStoreOperator(
        addedByPhone: addedByPhone,
        addedById: addedById,
        addedByName: addedByName,
      ),

      const StockTransferScreen_StoreOprator(),
      InventoryStoreOperator(),
    ];
    final storePro = Provider.of<StoreOperator_provider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value, child) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          // toolbarHeight: height,
          elevation: 0,
          titleSpacing: 0,
          leading: InkWell(
            onTap: () => callNext(
                ProfileScreenForStoreOperator(
                  userId: addedById,
                  userName: addedByName,
                  userPhone: addedByPhone,
                ),
                context),
            child: CircleAvatar(
              radius: 0.5,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Colors.white,
                backgroundImage: value.currentStaffDetails != null &&
                        value.currentStaffDetails!.staffImage.isNotEmpty
                    ? NetworkImage(value.currentStaffDetails!.staffImage)
                    : AssetImage('assets/person.png') as ImageProvider,
              ),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: value.currentStaffDetails?.staffJobRole ??
                        "Store Operator",
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: addedByName ?? "User Name",
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
            ],
          ),
          actions: [
            // Stack(
            //   children: [
            //     Container(
            //       margin: const EdgeInsets.symmetric(horizontal: 10),
            //       height: height,
            //       width: width / 4.8,
            //       child: Icon(
            //         Icons.notifications_none,
            //         color: blue3F9D,
            //         size: 28,
            //       ),
            //     ),
            //     Positioned(
            //       left: 50,
            //       top: 18,
            //       child: CircleAvatar(
            //         radius: 8,
            //         backgroundColor: red3B30,
            //         child: Text_Widget(
            //           text: "3",
            //           fontSize: font12,
            //           fontweight: wt400,
            //           color: whiteFFFF,
            //         ),
            //       ),
            //     )
            //   ],
            // )
            //
            Stack(
              children: [
                InkWell(
                  onTap: () {
                    value.getNotification();
                    callNext(NotificationScreen_StoreOperator(), context);
                  },
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: blue3F9D,
                    size: 32,
                  ),
                ),
                Consumer<DbProviderForStoreOperator>(
                  builder: (context1,value,child) {
                    return Positioned(
                      right: 0,
                      top: 0,
                      child: CircleAvatar(
                        radius: 7,
                        backgroundColor: red3B30,
                        child: Center(
                          child: Text_Widget(
                            text: value.notificationList.length.toString(),
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    );
                  }
                )
              ],
            ),
            // IconButton(
            //     onPressed: () {
            //       Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //             builder: (context) => Information_Screen(),
            //           ));
            //     },
            //     icon: const Icon(
            //       Icons.info_outline,
            //       color: blue3F9D,
            //     ))
            sizedBoxWT8
          ],
        ),
        body: _pages[storePro.selectedIndex],
        bottomNavigationBar: Container(
          width: width / 1,
          height: 100,
          decoration: BoxDecoration(
            color: blue3F9D,
            boxShadow: [
              // BoxShadow(
              //   color: black0000.withOpacity(0.2),
              //   spreadRadius: 1,
              //   blurRadius: 10,
              //   offset: const Offset(0, 0.75),
              // ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: storePro.selectedIndex,
            onTap: (index) {
              storePro.setSelectedIndex(index);

              final dbProvider = Provider.of<DbProviderForStoreOperator>(
                  context,
                  listen: false);
              // dbProvider.getPendingData();

              if (index == 1) {
                print("Stock Transfer tab selected, fetching region data");
              }
            },
            backgroundColor: whiteFFFF,
            selectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
            unselectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
            unselectedItemColor: black0000,
            selectedItemColor: black0000,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                      color: storePro.selectedIndex == 0 ? blue3F9D : null,
                      borderRadius: BorderRadius.circular(12)),
                  child: Image.asset(
                    scale: 2,
                    'assets/icons/routeIcon.png',
                    color: storePro.selectedIndex == 0 ? whiteFFFF : black0000,
                  ),
                ),
                label: 'Route\n',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                      color: storePro.selectedIndex == 1 ? blue3F9D : null,
                      borderRadius: BorderRadius.circular(12)),
                  child: Image.asset(
                    alignment: Alignment.center,
                    scale: 2,
                    'assets/icons/stockTransferSO_Icon.png',
                    color: storePro.selectedIndex == 1 ? whiteFFFF : black0000,
                  ),
                ),
                label: '  Stock\nTransfer',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                      color: storePro.selectedIndex == 2 ? blue3F9D : null,
                      borderRadius: BorderRadius.circular(12)),
                  child: Image.asset(
                    alignment: Alignment.center,
                    scale: 4.4,
                    'assets/icons/tranferListIcon.png',
                    color: storePro.selectedIndex == 2 ? whiteFFFF : black0000,
                  ),
                ),
                label: 'Transfer Log\n',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                      color: storePro.selectedIndex == 3 ? blue3F9D : null,
                      borderRadius: BorderRadius.circular(12)),
                  child: Image.asset(
                    alignment: Alignment.center,
                    scale: 4,
                    'assets/icons/inventoryIcon.png',
                    color: storePro.selectedIndex == 3 ? whiteFFFF : black0000,
                  ),
                ),
                label: 'Transfer\n  Report',
              ),
            ],
          ),
        ),
      );
    });
  }
}

///old
// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../Inventory/inventoryStoreOperator.dart';
// import '../routeHomeScreen/routeHomeScreen_storeOperator.dart';
// import '../stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
// import '../transferLog/stockTransterScreen.dart';
//
// class NavBar_storeOparator extends StatefulWidget {
//   const NavBar_storeOparator({super.key});
//
//   @override
//   _NavBarScreenState createState() => _NavBarScreenState();
// }
//
// class _NavBarScreenState extends State<NavBar_storeOparator> {
//   int _selectedIndex = 0;
//
//   // List of pages to display
//   final List<Widget> _pages = [
//     const routeHomeScreen_storeOperator(),
//     const stockTranscferWithContinue2_ForStoreOperator(),
//     const StockTransferScreen_StoreOprator(),
//     InventoryStoreOperator(),
//   ];
//
//   // Function to update selected index
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         scrolledUnderElevation: 0,
//         backgroundColor: Colors.white,
//         // toolbarHeight: height,
//         elevation: 0,
//         titleSpacing: 0,
//         leading: const CircleAvatar(
//           radius: 0.5,
//           backgroundColor: Colors.white,
//           child: CircleAvatar(
//             radius: 15,
//             backgroundColor: Colors.white,
//             backgroundImage: AssetImage('assets/person.png'),
//           ),
//         ),
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text_Widget(
//                   text: "Store Operator",
//                   fontSize: font14,
//                   color: blue3F9D,
//                   fontweight: wt600,
//                 ),
//                 Text_Widget(
//                   text: "Abu Dhabi",
//                   fontSize: font14,
//                   color: grey5454,
//                   fontweight: wt600,
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           // Stack(
//           //   children: [
//           //     Container(
//           //       margin: const EdgeInsets.symmetric(horizontal: 10),
//           //       height: height,
//           //       width: width / 4.8,
//           //       child: Icon(
//           //         Icons.notifications_none,
//           //         color: blue3F9D,
//           //         size: 28,
//           //       ),
//           //     ),
//           //     Positioned(
//           //       left: 50,
//           //       top: 18,
//           //       child: CircleAvatar(
//           //         radius: 8,
//           //         backgroundColor: red3B30,
//           //         child: Text_Widget(
//           //           text: "3",
//           //           fontSize: font12,
//           //           fontweight: wt400,
//           //           color: whiteFFFF,
//           //         ),
//           //       ),
//           //     )
//           //   ],
//           // )
//           //
//           Stack(
//             children: [
//               InkWell(
//                 onTap: () {
//                   // Navigator.push(
//                   //     context,
//                   //     MaterialPageRoute(
//                   //       builder: (context) => NotificationScreen(),
//                   //     ));
//                 },
//                 child: const Icon(
//                   Icons.notifications_outlined,
//                   color: blue3F9D,
//                 ),
//               ),
//               Positioned(
//                 right: 0,
//                 top: 0,
//                 child: CircleAvatar(
//                   radius: 7,
//                   backgroundColor: red3B30,
//                   child: Center(
//                     child: Text_Widget(
//                       text: "3",
//                       fontSize: font10,
//                       fontweight: wt400,
//                       color: whiteFFFF,
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//           // IconButton(
//           //     onPressed: () {
//           //       Navigator.push(
//           //           context,
//           //           MaterialPageRoute(
//           //             builder: (context) => Information_Screen(),
//           //           ));
//           //     },
//           //     icon: const Icon(
//           //       Icons.info_outline,
//           //       color: blue3F9D,
//           //     ))
//           sizedBoxWT8
//         ],
//       ),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: Container(
//         width: width / 1,
//         height: height / 8.4,
//         decoration: BoxDecoration(
//           color: blue3F9D,
//           boxShadow: [
//             BoxShadow(
//               color: black0000.withOpacity(0.2),
//               spreadRadius: 1,
//               blurRadius: 10,
//               offset: const Offset(0, 0.75),
//             ),
//           ],
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex, // Current selected index
//           onTap: _onItemTapped,
//           backgroundColor: whiteFFFF,
//           selectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
//           unselectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
//           unselectedItemColor: black0000,
//           selectedItemColor: black0000,
//           showUnselectedLabels: true,
//           type: BottomNavigationBarType.fixed,
//           items: <BottomNavigationBarItem>[
//             BottomNavigationBarItem(
//               icon: Container(
//                 height: 32,
//                 width: 32,
//                 decoration: BoxDecoration(
//                     color: _selectedIndex == 0 ? blue3F9D : null,
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Image.asset(
//                   scale: 2,
//                   'assets/icons/routeIcon.png',
//                   color: _selectedIndex == 0 ? whiteFFFF : black0000,
//                 ),
//               ),
//               label: 'Route\n',
//             ),
//             BottomNavigationBarItem(
//               icon: Container(
//                 height: 32,
//                 width: 32,
//                 decoration: BoxDecoration(
//                     color: _selectedIndex == 1 ? blue3F9D : null,
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Image.asset(
//                   alignment: Alignment.center,
//                   scale: 2,
//                   'assets/icons/stockTransferSO_Icon.png',
//                   color: _selectedIndex == 1 ? whiteFFFF : black0000,
//                 ),
//               ),
//               label: '  Stock\nTransfer',
//             ),
//             BottomNavigationBarItem(
//               icon: Container(
//                 height: 32,
//                 width: 32,
//                 decoration: BoxDecoration(
//                     color: _selectedIndex == 2 ? blue3F9D : null,
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Image.asset(
//                   alignment: Alignment.center,
//                   scale: 4.4,
//                   'assets/icons/tranferListIcon.png',
//                   color: _selectedIndex == 2 ? whiteFFFF : black0000,
//                 ),
//               ),
//               label: 'Transfer Log\n',
//             ),
//             BottomNavigationBarItem(
//               icon: Container(
//                 height: 32,
//                 width: 32,
//                 decoration: BoxDecoration(
//                     color: _selectedIndex == 3 ? blue3F9D : null,
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Image.asset(
//                   alignment: Alignment.center,
//                   scale: 4,
//                   'assets/icons/inventoryIcon.png',
//                   color: _selectedIndex == 3 ? whiteFFFF : black0000,
//                 ),
//               ),
//               label: 'Transfer\n  Report',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
