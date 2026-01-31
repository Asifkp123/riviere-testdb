import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';
import '../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class Assigncheckboxforcustomer extends StatelessWidget {
  String from;

   Assigncheckboxforcustomer({required this.from,super.key});

  @override
  Widget build(BuildContext context) {
    print(from+"kfmglnmflnmlf nblfgm");

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.jobRollsList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.jobRollsList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.jobRollsList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j,from),
                    if (j < 4 && (i + j + 1) < provider.jobRollsList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index,String from) {
    print(from+"mhhltmlnmtlnm");
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,

          child: Consumer<ActivityLogsProvider>(
            builder: (context,value,child) {
              print( provider.jobRollsList.map((e) => e.jobRollName,));
              print( "provider.jobRollsList.map((e) => e.jobRollName,)");
              return Checkbox(
                value: provider.jobRollsList[index].isJobRollSelected,
                activeColor: blue8ED0,
                onChanged: (bool? newValue) async {
                  // if (newValue == true) {

                    provider.selectedAgents.clear();
                    provider. selectedAll = false;
                    provider.notifyListeners();
                    provider.selectSingleRole(index);
                    showLoaderDialog(context);
                    if(provider.jobRollsList[index].jobRollName=='Sales Manager'){
                      await provider.fetchSalesMangerData('',context,value.selectedCustomerRouteId);
                      hideLoader(context);
                      selectStaffList(context,'');
                    }

                    else if(provider.jobRollsList[index].jobRollName=='Sales Executive'){
                      print("provider.fetchShiftLocationJobRolesList[index].jobRollName");
                      print(value.selectedCustomerRouteName+"dhdkfkhdfjk");
                      print(value.selectedCustomerRouteNO+"7465783468t3u4ygu");
                      print(value.selectedCustomerRouteId+"635gfjwefjwevfjewvfjh");
                      if(from=="newcustomer")

                        {
                          print("fghekgjhghehgiehgi");
                          await provider.fetchSalesExecitiveAddCustomer('', context);
                        }
                      else
                        {
                          await provider.fetchSalesExecitiveData('',context,value.selectedCustomerRouteId,value.selectedCustomerRouteName,);
                        }


                      print("im seletceddddddd1111111111 ");
                      hideLoader(context);
                      selectStaffListShiftLocationSalesExecutive(context,'');
                    }
                    else{
                      hideLoader(context);
                    }

                    print("vmbjdd "+provider.jobRollsList[index].jobRollID.toString());// Call method to select only this role
                  }
                // },
              );
            }
          ),
        ),
        Text_Widget(
          text: provider.jobRollsList[index].jobRollName,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    );
  }
}

class AssignCheckBoxForOtherCall extends StatelessWidget {
  String from;String routeId,routeNo;

  AssignCheckBoxForOtherCall({required this.from,required this.routeId,required this.routeNo,super.key});
  OverlayEntry? _routeOverlay;
  final LayerLink _routeLayerLink = LayerLink();
  @override
  Widget build(BuildContext context) {

    print(from+"kfmglnmflnmlf nblfgm");

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context32, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchOtherCallJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.fetchOtherCallJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchOtherCallJobRolesList.length; j++) ...[
                    CompositedTransformTarget(
                        link: _routeLayerLink,
                    child: _buildCheckbox(context, provider, i + j,from,routeId,routeNo)),
                    if (j < 4 && (i + j + 1) < provider.fetchOtherCallJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }
  void showRouteDropdown(
      BuildContext context,
      CustomerCareWebMainProvider provider,
      ) {
    // close if already open
    _routeOverlay?.remove();

    _routeOverlay = OverlayEntry(
      builder: (context) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            _routeOverlay?.remove();
            _routeOverlay = null;
          },
          child: Stack(
            children: [
              /// 👇 Positioned relative to checkbox
              CompositedTransformFollower(
                link: _routeLayerLink,
                showWhenUnlinked: false,
                offset: const Offset(0, 40),
                child: Material(
                  color: Colors.transparent,
                  child: _routeDropdownContent(provider),
                ),
              ),
            ],
          ),
        );
      },
    );

    Overlay.of(context).insert(_routeOverlay!);
  }
  Widget _routeDropdownContent(CustomerCareWebMainProvider provider) {
    String searchQuery = '';

    return StatefulBuilder(
      builder: (context, setState) {
        final filteredRoutes = provider.phoneOrderRoutesList.where((route) {
          final routeNumber =
              route['routeNumber']?.toString().toLowerCase() ?? '';
          return routeNumber.contains(searchQuery.toLowerCase());
        }).toList();

        return Container(
          width: 300,
          height: 380,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: clFFFFFF,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search route...',
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onChanged: (value) {
                  setState(() => searchQuery = value);
                },
              ),
              const SizedBox(height: 8),
              Expanded(
                child: filteredRoutes.isEmpty
                    ? const Center(child: Text('No routes found'))
                    : ListView.builder(
                  itemCount: filteredRoutes.length,
                  itemBuilder: (context, index) {
                    final route = filteredRoutes[index];
                    final routeNumber = route['routeNumber'] ?? '';

                    return InkWell(
                      onTap: () {
                        provider.selectedPhoneOrderRouteId =
                            routeNumber;
                        provider.selectedPhoneOrderRegionId =
                            route['regionId'] ?? '';
                        provider.selectedPhoneOrderRegionName =
                            route['regionName'] ?? '';
                        provider.notifyListeners();

                        /// close ONLY dropdown
                        _routeOverlay?.remove();
                        _routeOverlay = null;
                      },
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          'Route: $routeNumber',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index,String from,String routeId,String routeNo) {
    print(from+"mhhltmlnmtlnm");
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,

          child: Consumer<ActivityLogsProvider>(
              builder: (context3,value,child) {
                print( provider.fetchOtherCallJobRolesList.map((e) => e.jobRollName,));
                print( "provider.jobRollsList.map((e) => e.jobRollName,)");
                return Checkbox(
                    value: provider.fetchOtherCallJobRolesList[index].isJobRollSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? newValue) async {
                      // if (newValue == true) {

                      // provide  r.selectedAgents.clear();
                      // provider. selectedAll = false;
                      // provider.notifyListeners();
                      provider.selectOtherCallSingleRole(index);
                      showLoaderDialog(context);



                        if (provider.fetchOtherCallJobRolesList[index].jobRollName == 'Route') {
                         await provider.fetchRoutesData(context);

                          if (provider.selectedPhoneOrderRouteId == null ||
                              provider.selectedPhoneOrderRouteId!.isEmpty) {
                            provider.selectedPhoneOrderRouteId = routeNo;
                          }

                          hideLoader(context);

                         showDialog(
                           context: context,
                           barrierDismissible: true,
                           useRootNavigator: false, // 🔥 IMPORTANT
                           builder: (dialogContext) {
                             return showRouteNewSelectionAlert(dialogContext, provider);
                           },
                         );
                        }



                      if(provider.fetchOtherCallJobRolesList[index].jobRollName=='Sales Manager'){
                        await provider.fetchSalesMangerData('',context,value.selectedCustomerRouteId);
                        hideLoader(context);

                        selectStaffList(context,'');
                      }

                      else if(provider.fetchOtherCallJobRolesList[index].jobRollName=='Sales Executive'){
                        print("provider.fetchShiftLocationJobRolesList[index].jobRollName");
                        print(value.selectedCustomerRouteName+"dhdkfkhdfjk");
                        print(value.selectedCustomerRouteNO+"7465783468t3u4ygu");
                        print(value.selectedCustomerRouteId+"635gfjwefjwevfjewvfjh");
                        if(from=="newcustomer") {
                          print("fghekgjhghehgiehgi");
                          await provider.fetchSalesExecitiveAddCustomer('', context);
                        }
                        else {
                          await provider.fetchSalesExecitiveData('',context,value.selectedCustomerRouteId,value.selectedCustomerRouteName,);
                        }


                        print("im seletceddddddd1111111111 ");
                        hideLoader(context);

                        selectStaffListShiftLocationSalesExecutive(context,'');
                      }   else{
                          hideLoader(context);
                        }





                      print("vmbjdd ${provider.jobRollsList[index].jobRollID}");// Call method to select only this role
                    }
                  // },
                );
              }
          ),
        ),
        Text_Widget(
          text: provider.fetchOtherCallJobRolesList[index].jobRollName,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    );
  }
}

class AssignCheckBoxForRaiseTicket extends StatelessWidget {
  String from;
  String? selectedComplaint;
  // String routeId,routeNo;

  AssignCheckBoxForRaiseTicket({required this.from,required this.selectedComplaint,
    // required this.routeId,required this.routeNo,
    super.key});

  @override
  Widget build(BuildContext context) {
    print(from+"kfmglnmflnmlf nblfgm");

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchRaiseTicketJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }


        return Column(
          children: [
            for (int i = 0; i < provider.fetchRaiseTicketJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchRaiseTicketJobRolesList.length; j++) ...[
                      _buildCheckbox(context, provider, i + j,from,provider.chosenComplaint),//,routeId,routeNo),
                    if (j < 4 && (i + j + 1) < provider.fetchRaiseTicketJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  RenderObjectWidget _buildCheckbox(
      BuildContext context,
      CustomerCareWebMainProvider provider,
      int index,
      String from,
      String? selectedComplaint,
      )  {
    print("$from mhhltmlnmtlnm provider.chosenComplaint ${provider.chosenComplaint}");

    //  Only show Route if complaint is Other or Replacement
    if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Route') {
      if (provider.chosenComplaint == null ||
          !(provider.chosenComplaint == 'Other' || provider.chosenComplaint == 'Replacement')) {
        return SizedBox.shrink();
      }
    }

    if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Sales Executive') {
      if (provider.chosenComplaint == null || !(provider.chosenComplaint == 'Other')) {
        return SizedBox.shrink();
      }
    }

    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Consumer<ActivityLogsProvider>(
            builder: (context, value, child) {
              return Checkbox(
                value: provider.fetchRaiseTicketJobRolesList[index].isJobRollSelected,
                activeColor: blue8ED0,
                onChanged: (bool? newValue) async {
                  provider.selectedAgents.clear();
                  provider.selectedAll = false;
                  provider.notifyListeners();

                  provider.selectRaiseTicketSingleRole(index);

                  // 🔵 Show route selection alert only when Route checkbox is checked
                  if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Route' && 
                      newValue == true &&
                      (provider.chosenComplaint == 'Other' || provider.chosenComplaint == 'Replacement')) {
                    await provider.fetchRoutesData(context);
                    // Show route selection alert only once when checkbox is checked
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (context.mounted) {
                        showRouteSelectionAlert(context, provider);
                      }
                    });
                  }

                  if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Sales Manager') {
                    await provider.fetchSalesMangerData('', context, value.selectedCustomerRouteId);
                    selectStaffList(context, '');
                  } else if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Sales Executive') {
                    if (from == "newcustomer") {
                      await provider.fetchSalesExecitiveAddCustomer('', context);
                    } else {
                      await provider.fetchSalesExecitiveData(
                        '',
                        context,
                        value.selectedCustomerRouteId,
                        value.selectedCustomerRouteName,
                      );
                    }
                    selectStaffListRaiseTicketSalesExecutive(context, '');
                  }

                  print("Selected JobRoleID: ${provider.fetchRaiseTicketJobRolesList[index].jobRollID}");
                },
              );
            },
          ),
        ),
        Text_Widget(
          text: provider.fetchRaiseTicketJobRolesList[index].jobRollName,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    );
  }

}

void selectStaffList(BuildContext context, String customer) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (provider.jobRollsList.isNotEmpty) {
                            provider.jobRollsList[0].isJobRollSelected = false;

                            provider.selectedAgents.clear();
                            provider.selectedAll = false;
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        } ,
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingAgents
                    ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                    : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 250,
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      itemCount: provider.salesAgentList.length + 1, // +1 for "All"
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          // All Option
                          final isSelected = provider.selectedAll;
                          return GestureDetector(
                            onTap: () {
                              provider.selectAllAgents();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                "All Sales Managers",
                                style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                              ),
                            ),
                          );
                        } else {
                          final agent = provider.salesAgentList[index - 1];
                          final isSelected = provider.isAgentSelected(agent);

                          return GestureDetector(
                            onTap: () {
                              print(agent.agentID);
                              print("dsfdsdgffsg");
                              provider.toggleAgentSelection(agent);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                agent.agentName,
                                style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
                  const SizedBox(height: 16),
                  Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        height: 45,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          provider.selectedAll
                              ? "All Sales Managers"
                              : provider.selectedAgents.map((a) => a.agentName).join(', '),
                          style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if (provider.selectedAgents.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please assign to at least one staff"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          Navigator.pop(context); // close the dialog
                          // Proceed with assignment logic here
                        }

                        // Send selected agents logic
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.indigo,
                        radius: 22,
                        child: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );


  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}


void selectStaffListShiftLocationSalesExecutive(BuildContext context, String customer) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // if (provider.fetchShiftLocationJobRolesList.isNotEmpty) {
                          //   provider.fetchShiftLocationJobRolesList[0].isJobRollSelected = false;
                            if (provider.jobRollsList.isNotEmpty) {
                              provider.jobRollsList[2].isJobRollSelected = false;
                            provider.selectedAgents.clear();
                            provider.selectedAll = false;
                            provider.selectSalesExecutiveAll = false;
                            provider.selectedExecutive.clear();
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        } ,
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingExecutive
                      ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                      : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 250,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: provider.salesExecutiveList.length + 1, // +1 for "All"
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            // All Option
                            final isSelected = provider.selectSalesExecutiveAll;
                            return GestureDetector(
                              onTap: () {
                                provider.selectAllExecutive();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "All Sales Executives",
                                  style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          } else {
                            final agent = provider.salesExecutiveList[index - 1];
                            final isSelected = provider.isSalesExecutiveSelectedFun(agent);

                            return GestureDetector(
                              onTap: () {
                                provider.toggleSalesExecutiveSelection(agent);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  agent.agentName,
                                  style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            provider.selectSalesExecutiveAll
                                ? "All Sales Executives"
                                : provider.selectedExecutive.map((a) => a.agentName).join(', '),
                            style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          if (provider.selectedExecutive.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please assign to at least one staff"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            Navigator.pop(context); // close the dialog
                            // Proceed with assignment logic here
                          }

                          // Send selected agents logic
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.indigo,
                          radius: 22,
                          child: const Icon(Icons.send, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );


  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}

void selectStaffListRaiseTicketSalesExecutive(BuildContext context, String customer) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // if (provider.fetchShiftLocationJobRolesList.isNotEmpty) {
                          //   provider.fetchShiftLocationJobRolesList[0].isJobRollSelected = false;
                            if (provider.fetchRaiseTicketJobRolesList.isNotEmpty) {
                              provider.fetchRaiseTicketJobRolesList[2].isJobRollSelected = false;
                            provider.selectedAgents.clear();
                            provider.selectedAll = false;
                            provider.selectSalesExecutiveAll = false;
                            provider.selectedExecutive.clear();
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        } ,
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingExecutive
                      ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                      : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 250,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: provider.salesExecutiveList.length + 1, // +1 for "All"
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            // All Option
                            final isSelected = provider.selectSalesExecutiveAll;
                            return GestureDetector(
                              onTap: () {
                                provider.selectAllExecutive();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "All Sales Executives",
                                  style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          } else {
                            final agent = provider.salesExecutiveList[index - 1];
                            final isSelected = provider.isSalesExecutiveSelectedFun(agent);

                            return GestureDetector(
                              onTap: () {
                                provider.toggleSalesExecutiveSelection(agent);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  agent.agentName,
                                  style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            provider.selectSalesExecutiveAll
                                ? "All Sales Executives"
                                : provider.selectedExecutive.map((a) => a.agentName).join(', '),
                            style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          if (provider.selectedExecutive.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please assign to at least one staff"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            Navigator.pop(context); // close the dialog
                            // Proceed with assignment logic here
                          }

                          // Send selected agents logic
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.indigo,
                          radius: 22,
                          child: const Icon(Icons.send, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}

void selectStaffListPhoneOrderSalesExecutive(BuildContext context, String customer) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (provider.fetchPhoneOrderJobRolesList.isNotEmpty) {
                            provider.fetchPhoneOrderJobRolesList[1].isJobRollSelected = false;
                            provider.selectedExecutive.clear();
                            provider.selectSalesExecutiveAll = false;
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        } ,
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingExecutive
                      ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                      : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 250,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: provider.salesExecutiveList.length + 1, // +1 for "All"
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            // All Option
                            final isSelected = provider.selectSalesExecutiveAll;
                            return GestureDetector(
                              onTap: () {
                                provider.selectAllExecutive();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "All Sales Executives",
                                  style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          } else {
                            final agent = provider.salesExecutiveList[index - 1];
                            final isSelected = provider.isSalesExecutiveSelectedFun(agent);

                            return GestureDetector(
                              onTap: () {
                                provider.toggleSalesExecutiveSelection(agent);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  agent.agentName,
                                  style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            provider.selectSalesExecutiveAll
                                ? "All Sales Executives"
                                : provider.selectedExecutive.map((a) => a.agentName).join(', '),
                            style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          if (provider.selectedExecutive.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please assign to at least one staff"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            Navigator.pop(context); // close the dialog
                            // Proceed with assignment logic here
                          }

                          // Send selected agents logic
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.indigo,
                          radius: 22,
                          child: const Icon(Icons.send, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );


  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}