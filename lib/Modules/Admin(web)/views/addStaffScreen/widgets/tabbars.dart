import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

import '../../../controllers/admin_controllers.dart';



class RegionTabAllEmployees extends StatelessWidget {
  RegionTabAllEmployees({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final staffDetails = Provider.of<AdminProvider>(context);

    // Initialize with 'All' if no region is selected
    if (staffDetails.selectedRegion.isEmpty) {
      staffDetails.filterStaffList('All');
    }

    // Calculate region-wise counts
    Map<String, int> regionCounts = {};
    for (var staff in staffDetails.addStaffDetailsList) {
      regionCounts[staff.staffRegion] = (regionCounts[staff.staffRegion] ?? 0) + 1;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRegionTab(
          context: context,
          regionName: 'All',
          count: staffDetails.addStaffDetailsList.length,
          isSelected: staffDetails.showAllStaff,
          staffDetails: staffDetails,
        ),

        // Dynamic regions from Firebase
        ...staffDetails.regionModelList.map((region) {
          return _buildRegionTab(
            context: context,
            regionName: region.regionName,
            count: staffDetails.addStaffDetailsList
                .where((staff) => staff.staffRegion == region.regionName)
                .length,
            isSelected: staffDetails.selectedRegion == region.regionName,
            staffDetails: staffDetails,
          );
        }).toList(),
      ],
    );
  }

  Widget _buildRegionTab({
    required BuildContext context,
    required String regionName,
    required int count,
    required bool isSelected,
    required AdminProvider staffDetails,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          staffDetails.filterStaffList(regionName);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? blue3F9D : Colors.grey,
              width: 1,
            ),
            color: isSelected ? blue3F9D : Colors.white,
          ),
          child: Center(
            child: Row(
              children: [
                Text(
                  regionName,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
                if (isSelected)
                  Container(
                    margin: EdgeInsets.only(left: 10),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                    child: Center(
                      child: Text(
                        count.toString(),
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


//
//
//
// class EmployeesTab extends StatelessWidget {
//   EmployeesTab({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> employees = [
//     'All',
//     'Salesman',
//     'Sales Executive',
//     'Driver',
//     'Store Operator',
//     'CC Agent',
//     'Cashier',
//     'Head Cashier',
//     'Finance Manager',
//     'Service Technician',
//     'Sales Manager',
//     'CC Manager',
//     'Store Manager',
//     "Branch Manager"
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Builder(
//       builder: (context) {
//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: employees.map((employee) {
//               return Padding(
//                 padding: const EdgeInsets.only(right: 8),
//                 child: GestureDetector(
//                   onTap: () {
//                     filterProvider.setSelectedEmployee(employee);
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30),
//                       border: Border.all(
//                           color: filterProvider.selectedEmployee == employee
//                               ? blue3F9D
//                               : Colors.grey,
//                           width: 1),
//                       color: filterProvider.selectedEmployee == employee
//                           ? blue3F9D
//                           : Colors.white,
//                     ),
//                     child: Center(
//                       child: Row(
//                         children: [
//                           Text(
//                             employee,
//                             style: TextStyle(
//                               color: filterProvider.selectedEmployee == employee
//                                   ? Colors.white
//                                   : Colors.black,
//                             ),
//                           ),
//                           filterProvider.selectedEmployee == employee
//                               ? Container(
//                                   margin: EdgeInsets.only(left: 10),
//                                   decoration: BoxDecoration(
//                                       color: Colors.white24,
//                                       borderRadius: BorderRadius.circular(15)),
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 3, horizontal: 8),
//                                   child: Center(
//                                     child: Text(
//                                       filterProvider.employeeCount.toString(),
//                                       style: TextStyle(
//                                           color: Colors.white, fontSize: 12),
//                                     ),
//                                   ),
//                                 )
//                               : SizedBox()
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         );
//       }
//     );
//   }
// }
//
// class RegionTabAllSalesman extends StatelessWidget {
//   RegionTabAllSalesman({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedSalesman(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedSalesman == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedSalesman == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedSalesman == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedSalesman == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllSalesExecutive extends StatelessWidget {
//   RegionTabAllSalesExecutive({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedSalesExecutive(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedSalesExecutive == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedSalesExecutive == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedSalesExecutive == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedSalesExecutive == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllDriver extends StatelessWidget {
//   RegionTabAllDriver({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedDriver(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedDriver == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedDriver == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedDriver == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedDriver == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllStoreOperator extends StatelessWidget {
//   RegionTabAllStoreOperator({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedStoreOperator(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedStoreOperator == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedStoreOperator == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedStoreOperator == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedStoreOperator == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllCCAgent extends StatelessWidget {
//   RegionTabAllCCAgent({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedCCAgent(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedCCAgent == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedCCAgent == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedCCAgent == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedCCAgent == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllCashier extends StatelessWidget {
//   RegionTabAllCashier({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedCashier(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedCashier == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedCashier == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedCashier == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedCashier == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllHeadCashier extends StatelessWidget {
//   RegionTabAllHeadCashier({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedHeadCashier(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedHeadCashier == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedHeadCashier == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedHeadCashier == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedHeadCashier == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllFinanceManager extends StatelessWidget {
//   RegionTabAllFinanceManager({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedFinanceManager(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedFinanceManager == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedFinanceManager == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedFinanceManager == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedFinanceManager == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllServiceTechnician extends StatelessWidget {
//   RegionTabAllServiceTechnician({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedServiceTechnician(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedServiceTechnician == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedServiceTechnician == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedServiceTechnician == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedServiceTechnician == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllSalesManager extends StatelessWidget {
//   RegionTabAllSalesManager({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedSalesManager(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedSalesManager == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedSalesManager == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedSalesManager == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedSalesManager == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllCCManager extends StatelessWidget {
//   RegionTabAllCCManager({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedCCManager(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedCCManager == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedCCManager == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedCCManager == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedCCManager == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllStoreManager extends StatelessWidget {
//   RegionTabAllStoreManager({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedStoreManager(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedStoreManager == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedStoreManager == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedStoreManager == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedStoreManager == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// class RegionTabAllBranchManager extends StatelessWidget {
//   RegionTabAllBranchManager({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> cities = [
//     'All',
//     'Abu Dhabi',
//     'Dubai',
//     'Sharjah',
//     'Ajman',
//     'Al Ain'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final filterProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     return Row(
//       children: cities.map((city) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               filterProvider.setSelectedBranchManager(city);
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: filterProvider.selectedBranchManager == city
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color: filterProvider.selectedBranchManager == city
//                     ? blue3F9D
//                     : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       city,
//                       style: TextStyle(
//                         color: filterProvider.selectedBranchManager == city
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     filterProvider.selectedBranchManager == city
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 filterProvider.employeeCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
