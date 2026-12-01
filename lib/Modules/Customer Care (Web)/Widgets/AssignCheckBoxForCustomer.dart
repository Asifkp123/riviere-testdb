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
import '../modalClass/jobRoles.dart';
import '../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

/// Preselects the customer's route in [provider] when no route is selected yet.
void _preselectCustomerRoute(
  CustomerCareWebMainProvider provider,
  ActivityLogsProvider activityProvider, {
  String? preferredRoute,
  String? preferredRouteId,
}) {
  if (provider.selectedPhoneOrderRouteId != null &&
      provider.selectedPhoneOrderRouteId!.isNotEmpty) {
    return;
  }

  final candidates = [
    preferredRoute ?? '',
    activityProvider.selectedCustomerRouteName,
    provider.customerDetailsForExistingCustomer?['ROUTE_NUMBER']?.toString() ?? '',
    provider.customerDetailsForExistingCustomer?['ROUTE']?.toString() ?? '',
    activityProvider.selectedCustomerRouteNO,
    preferredRouteId ?? '',
    activityProvider.selectedCustomerRouteId,
  ];

  String routeNo = '';
  for (final candidate in candidates) {
    final trimmed = candidate.trim();
    if (trimmed.isNotEmpty && trimmed != '-') {
      routeNo = trimmed;
      break;
    }
  }
  if (routeNo.isEmpty) return;

  final matchedRoute = provider.phoneOrderRoutesList.firstWhere(
    (r) =>
        r['routeNumber']?.toString() == routeNo ||
        r['routeId']?.toString() == routeNo,
    orElse: () => <String, dynamic>{},
  );
  if (matchedRoute.isNotEmpty) {
    provider.selectedPhoneOrderRouteId =
        matchedRoute['routeNumber']?.toString() ?? routeNo;
    final rId = matchedRoute['regionId']?.toString() ?? '';
    final rName = matchedRoute['regionName']?.toString() ?? '';
    if (rId.isNotEmpty) {
      provider.selectedPhoneOrderRegionId = rId;
    }
    if (rName.isNotEmpty) {
      provider.selectedPhoneOrderRegionName = rName;
    }
  } else {
    provider.selectedPhoneOrderRouteId = routeNo;
  }
  provider.notifyListeners();
}

class Assigncheckboxforcustomer extends StatelessWidget {
  String from;
  String? customerRoute;

  Assigncheckboxforcustomer({required this.from, this.customerRoute, super.key});

  @override
  Widget build(BuildContext context) {
    print(from + "kfmglnmflnmlf nblfgm");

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

        final displayIndices = <int>[];
        for (int idx = 0; idx < provider.jobRollsList.length; idx++) {
          final role = provider.jobRollsList[idx];
          if (role.jobRollName == 'Sales Executive' &&
              from != 'newcustomer' &&
              from != 'edit' &&
              from != 'new_connection') {
            continue;
          }
          displayIndices.add(idx);
        }

        return Column(
          children: [
            for (int i = 0; i < displayIndices.length; i += 4)
              Row(
                children: [
                  for (int j = 0;
                      j < 4 && (i + j) < displayIndices.length;
                      j++) ...[
                    _buildCheckbox(
                        context, provider, displayIndices[i + j], from),
                    if (j < 4 && (i + j + 1) < displayIndices.length)
                      sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context,
      CustomerCareWebMainProvider provider, int index, String from) {
    print(from + "mhhltmlnmtlnm");
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child:
              Consumer<ActivityLogsProvider>(builder: (context, value, child) {
            print(provider.jobRollsList.map(
              (e) => e.jobRollName,
            ));
            print("provider.jobRollsList.map((e) => e.jobRollName,)");
            return Checkbox(
                value: provider.jobRollsList[index].isJobRollSelected,
                activeColor: blue8ED0,
                onChanged: (bool? newValue) async {
                  if (newValue == false) {
                    provider.selectedAgents.clear();
                    provider.selectedExecutive.clear();
                    provider.selectedPhoneOrderRouteId = null;
                    provider.selectedAll = false;
                    provider.selectSalesExecutiveAll = false;
                    provider.jobRollsList[index].isJobRollSelected = false;
                    provider.notifyListeners();
                    return;
                  }
                  if (newValue == true &&
                      provider.jobRollsList[index].jobRollName == 'Route' &&
                      from == 'newcustomer' &&
                      provider.routeController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a route first."),
                      ),
                    );
                    return;
                  }
                  bool loaderShown = false;
                  try {
                    provider.selectedAgents.clear();
                    provider.selectedExecutive.clear();
                    provider.selectedPhoneOrderRouteId = null;
                    provider.selectedAll = false;
                    provider.selectSalesExecutiveAll = false;
                    provider.notifyListeners();
                    provider.selectSingleRole(index);
                    showLoaderDialog(context);
                    loaderShown = true;

                    final targetRegion = (from == 'newcustomer')
                        ? provider.regionName
                        : (provider.selectedPhoneOrderRegionName != null &&
                                provider
                                    .selectedPhoneOrderRegionName!.isNotEmpty)
                            ? provider.selectedPhoneOrderRegionName!
                            : (value.selectedCustomerRegion.isNotEmpty
                                ? value.selectedCustomerRegion
                                : provider.regionName);

                    if (provider.jobRollsList[index].jobRollName ==
                        'Sales Manager') {
                      await provider.fetchSalesMangerData(
                          '', context, value.selectedCustomerRouteId,
                          region: targetRegion);
                      hideLoader(context);
                      loaderShown = false;
                      selectStaffList(context, '',
                          jobRolesList: provider.jobRollsList);
                    } else if (provider.jobRollsList[index].jobRollName ==
                        'Route') {
                      if (from == 'newcustomer' &&
                          provider.routeController.text.trim().isNotEmpty) {
                        provider.selectedPhoneOrderRouteId =
                            provider.routeController.text.trim();
                      } else if (from != 'newcustomer') {
                        provider.routeController.clear();
                      }
                      await provider.fetchRoutesData(context);
                      if (from == 'service_request') {
                        _preselectCustomerRoute(
                          provider,
                          value,
                          preferredRoute: customerRoute,
                        );
                      }
                      hideLoader(context);
                      loaderShown = false;
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (context.mounted) {
                          showRouteSelectionAlert(context, provider,
                              customerRegion: targetRegion,
                              jobRolesList: provider.jobRollsList);
                        }
                      });
                    } else if (provider.jobRollsList[index].jobRollName ==
                        'Sales Executive') {
                      print(
                          "provider.fetchShiftLocationJobRolesList[index].jobRollName");
                      print("${value.selectedCustomerRouteName}dhdkfkhdfjk");
                      print(
                          "${value.selectedCustomerRouteNO}7465783468t3u4ygu");
                      print(
                          "${value.selectedCustomerRouteId}635gfjwefjwevfjewvfjh");
                      if (from == "newcustomer") {
                        await provider.fetchSalesExecitiveAddCustomer(
                            '', context,
                            region: targetRegion);
                      } else {
                        String selectedRouteNo =
                            (provider.selectedPhoneOrderRouteId != null &&
                                    provider
                                        .selectedPhoneOrderRouteId!.isNotEmpty)
                                ? provider.selectedPhoneOrderRouteId!
                                : value.selectedCustomerRouteName;

                        String selectedRouteId = value.selectedCustomerRouteId;
                        if (provider.selectedPhoneOrderRouteId != null &&
                            provider.selectedPhoneOrderRouteId!.isNotEmpty) {
                          final matchedRoute =
                              provider.phoneOrderRoutesList.firstWhere(
                            (r) =>
                                r['routeNumber'] ==
                                provider.selectedPhoneOrderRouteId,
                            orElse: () => <String, dynamic>{},
                          );
                          if (matchedRoute.isNotEmpty &&
                              matchedRoute['routeId'] != null) {
                            selectedRouteId =
                                matchedRoute['routeId']!.toString();
                          }
                        }

                        final targetRegion = (from == 'newcustomer')
                            ? provider.regionName
                            : (value.selectedCustomerRegion.isNotEmpty
                                ? value.selectedCustomerRegion
                                : (provider.selectedPhoneOrderRegionName !=
                                            null &&
                                        provider.selectedPhoneOrderRegionName!
                                            .isNotEmpty
                                    ? provider.selectedPhoneOrderRegionName!
                                    : provider.regionName));

                        await provider.fetchSalesExecitiveData(
                          '',
                          context,
                          selectedRouteId,
                          selectedRouteNo,
                          region: targetRegion,
                        );
                      }

                      hideLoader(context);
                      loaderShown = false;
                      selectStaffListShiftLocationSalesExecutive(context, '',
                          jobRolesList: provider.jobRollsList);
                    } else {
                      hideLoader(context);
                      loaderShown = false;
                    }
                  } catch (e) {
                    print("Exception in checkbox onChanged: $e");
                    if (loaderShown) {
                      hideLoader(context);
                    }
                  }
                });
          }),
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
  String from;
  String routeId, routeNo;

  AssignCheckBoxForOtherCall(
      {required this.from,
      required this.routeId,
      required this.routeNo,
      super.key});

  @override
  Widget build(BuildContext context) {
    print(from + "kfmglnmflnmlf nblfgm");

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context123, provider, child) {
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
            for (int i = 0;
                i < provider.fetchOtherCallJobRolesList.length;
                i += 4)
              Row(
                children: [
                  !provider.showRouteDropdown
                      ? const SizedBox()
                      : routeSelectionDropdown(context, provider,
                          customerRegion: context
                              .read<ActivityLogsProvider>()
                              .selectedCustomerRegion),
                  for (int j = 0;
                      j < 4 &&
                          (i + j) < provider.fetchOtherCallJobRolesList.length;
                      j++) ...[
                    _buildCheckbox(
                        context, provider, i + j, from, routeId, routeNo),
                    if (j < 4 &&
                        (i + j + 1) <
                            provider.fetchOtherCallJobRolesList.length)
                      sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(
      BuildContext context,
      CustomerCareWebMainProvider provider,
      int index,
      String from,
      String routeId,
      String routeNo) {
    print(from + "mhhltmlnmtlnm");
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Consumer<ActivityLogsProvider>(
              builder: (context23, value, child) {
            print(provider.fetchOtherCallJobRolesList.map(
              (e) => e.jobRollName,
            ));
            print("provider.jobRollsList.map((e) => e.jobRollName,)");
            return Checkbox(
                value: provider
                    .fetchOtherCallJobRolesList[index].isJobRollSelected,
                activeColor: blue8ED0,
                onChanged: (bool? newValue) async {
                  if (newValue == false) {
                    provider.selectedAgents.clear();
                    provider.selectedExecutive.clear();
                    provider.selectedPhoneOrderRouteId = null;
                    provider.selectedAll = false;
                    provider.selectSalesExecutiveAll = false;
                    provider.fetchOtherCallJobRolesList[index]
                        .isJobRollSelected = false;
                    provider.notifyListeners();
                    return;
                  }

                  provider.selectedAgents.clear();
                  provider.selectedExecutive.clear();
                  provider.selectedAll = false;
                  provider.selectSalesExecutiveAll = false;
                  provider.notifyListeners();
                  provider.selectOtherCallSingleRole(index);
                  showLoaderDialog(context);

                  print("dddddddddd");
                  print(provider.fetchOtherCallJobRolesList[index].jobRollName);

                  if (provider.fetchOtherCallJobRolesList[index].jobRollName ==
                      'Sales Manager') {
                    final targetRegion = (from == 'newcustomer')
                        ? provider.regionName
                        : (value.selectedCustomerRegion.isNotEmpty
                            ? value.selectedCustomerRegion
                            : (provider.selectedPhoneOrderRegionName != null &&
                                    provider.selectedPhoneOrderRegionName!
                                        .isNotEmpty
                                ? provider.selectedPhoneOrderRegionName!
                                : provider.regionName));
                    await provider.fetchSalesMangerData(
                        '', context, value.selectedCustomerRouteId,
                        region: targetRegion);
                    hideLoader(context);

                    selectStaffList(context, '',
                        jobRolesList: provider.fetchOtherCallJobRolesList);
                  } else if (provider
                          .fetchOtherCallJobRolesList[index].jobRollName ==
                      'Route') {
                    print("efffffffffff");
                    provider.routeController.clear();
                    await provider.fetchRoutesData(context);
                    _preselectCustomerRoute(
                      provider,
                      value,
                      preferredRoute: routeNo,
                      preferredRouteId: routeId,
                    );

                    print("efffffffffff");

                    hideLoader(context);
                    print("vvvvvvvvvvv");

                    // WidgetsBinding.instance.addPostFrameCallback((_) {
                    //   if (context.mounted) {
                    // selectStaffList(context,'');
                    // await provider.fetchRoutesData(context);

                    print("ssssssssssss");

                    showRouteSelectionAlert(context23, provider,
                        customerRegion: value.selectedCustomerRegion.isNotEmpty
                            ? value.selectedCustomerRegion
                            : provider.selectedPhoneOrderRegionName,
                        jobRolesList: provider.fetchOtherCallJobRolesList);
                    // }
                    // });
                  } else if (provider
                          .fetchOtherCallJobRolesList[index].jobRollName ==
                      'Sales Executive') {
                    print(
                        "provider.fetchShiftLocationJobRolesList[index].jobRollName");
                    print(value.selectedCustomerRouteName + "dhdkfkhdfjk");
                    print(value.selectedCustomerRouteNO + "7465783468t3u4ygu");
                    print(value.selectedCustomerRouteId +
                        "635gfjwefjwevfjewvfjh");
                    if (from == "newcustomer") {
                      print("fghekgjhghehgiehgi");
                      await provider.fetchSalesExecitiveAddCustomer('', context,
                          region: provider.regionName);
                    } else {
                      String selectedRouteNo =
                          (provider.selectedPhoneOrderRouteId != null &&
                                  provider
                                      .selectedPhoneOrderRouteId!.isNotEmpty)
                              ? provider.selectedPhoneOrderRouteId!
                              : value.selectedCustomerRouteName;

                      String selectedRouteId = value.selectedCustomerRouteId;
                      if (provider.selectedPhoneOrderRouteId != null &&
                          provider.selectedPhoneOrderRouteId!.isNotEmpty) {
                        final matchedRoute =
                            provider.phoneOrderRoutesList.firstWhere(
                          (r) =>
                              r['routeNumber'] ==
                              provider.selectedPhoneOrderRouteId,
                          orElse: () => <String, dynamic>{},
                        );
                        if (matchedRoute.isNotEmpty &&
                            matchedRoute['routeId'] != null) {
                          selectedRouteId = matchedRoute['routeId']!.toString();
                        }
                      }

                      final targetRegion = (from == 'newcustomer')
                          ? provider.regionName
                          : (value.selectedCustomerRegion.isNotEmpty
                              ? value.selectedCustomerRegion
                              : (provider.selectedPhoneOrderRegionName !=
                                          null &&
                                      provider.selectedPhoneOrderRegionName!
                                          .isNotEmpty
                                  ? provider.selectedPhoneOrderRegionName!
                                  : provider.regionName));

                      await provider.fetchSalesExecitiveData(
                        '',
                        context,
                        selectedRouteId,
                        selectedRouteNo,
                        region: targetRegion,
                      );
                    }

                    print("im seletceddddddd1111111111 ");
                    hideLoader(context);

                    selectStaffListShiftLocationSalesExecutive(context, '',
                        jobRolesList: provider.fetchOtherCallJobRolesList);
                  } else {
                    hideLoader(context);
                  }

                  print(
                      "vmbjdd ${provider.jobRollsList[index].jobRollID}"); // Call method to select only this role
                }
                // },
                );
          }),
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

Widget routeSelectionDropdown(
  BuildContext context,
  CustomerCareWebMainProvider provider, {
  String? customerRegion,
}) {
  String searchQuery = '';

  return StatefulBuilder(
    builder: (context, setState) {
      final targetRegion =
          (customerRegion != null && customerRegion.trim().isNotEmpty)
              ? customerRegion.trim().toLowerCase()
              : (provider.selectedPhoneOrderRegionName != null &&
                      provider.selectedPhoneOrderRegionName!.trim().isNotEmpty)
                  ? provider.selectedPhoneOrderRegionName!.trim().toLowerCase()
                  : provider.regionName.trim().isNotEmpty
                      ? provider.regionName.trim().toLowerCase()
                      : provider.regionId.trim().toLowerCase();

      final filteredRoutes = provider.phoneOrderRoutesList.where((route) {
        final routeNumber =
            route['routeNumber']?.toString().toLowerCase() ?? '';
        final routeRegionId =
            route['regionId']?.toString().trim().toLowerCase() ?? '';
        final routeRegionName =
            route['regionName']?.toString().trim().toLowerCase() ?? '';

        bool matchesRegion = true;
        if (targetRegion.isNotEmpty) {
          final cleanTarget = targetRegion.replaceAll(' ', '');
          final cleanRouteRegion = routeRegionName.replaceAll(' ', '');
          final cleanRouteRegionId = routeRegionId.replaceAll(' ', '');

          matchesRegion = (routeRegionName == targetRegion ||
              routeRegionId == targetRegion ||
              cleanRouteRegion == cleanTarget ||
              cleanRouteRegionId == cleanTarget ||
              routeRegionName.contains(targetRegion) ||
              targetRegion.contains(routeRegionName));
        }

        return matchesRegion && routeNumber.contains(searchQuery.toLowerCase());
      }).toList();

      return Container(
        width: 300,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔍 SEARCH
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search route',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => searchQuery = v),
            ),

            const SizedBox(height: 8),

            provider.routesLoader
                ? const CircularProgressIndicator()
                : SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: filteredRoutes.length,
                      itemBuilder: (context, index) {
                        final route = filteredRoutes[index];
                        final routeNo = route['routeNumber'].toString();

                        final isSelected =
                            provider.selectedPhoneOrderRouteId == routeNo;

                        return InkWell(
                          onTap: () {
                            provider.selectedPhoneOrderRouteId = routeNo;
                            provider.selectedPhoneOrderRegionId =
                                route['regionId'] ?? '';
                            provider.selectedPhoneOrderRegionName =
                                route['regionName'] ?? '';

                            provider.toggleRouteDropdown(false);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.symmetric(vertical: 3),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blue.shade50 : null,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "Route : $routeNo",
                              style: TextStyle(
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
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

class AssignCheckBoxForRaiseTicket extends StatelessWidget {
  String from;
  String? selectedComplaint;
  // String routeId,routeNo;

  AssignCheckBoxForRaiseTicket(
      {required this.from,
      required this.selectedComplaint,
      // required this.routeId,required this.routeNo,
      super.key});

  @override
  Widget build(BuildContext context) {
    print(from + "kfmglnmflnmlf nblfgm");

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
            for (int i = 0;
                i < provider.fetchRaiseTicketJobRolesList.length;
                i += 4)
              Row(
                children: [
                  for (int j = 0;
                      j < 4 &&
                          (i + j) <
                              provider.fetchRaiseTicketJobRolesList.length;
                      j++) ...[
                    _buildCheckbox(context, provider, i + j, from,
                        provider.chosenComplaint), //,routeId,routeNo),
                    if (j < 4 &&
                        (i + j + 1) <
                            provider.fetchRaiseTicketJobRolesList.length)
                      sizedBoxWT25,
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
  ) {
    print(
        "$from mhhltmlnmtlnm provider.chosenComplaint ${provider.chosenComplaint}");

    final bool isRouteAllowed = provider.chosenComplaint == 'Other' ||
        provider.chosenComplaint == 'Replacement';

    //  Only show Route if complaint is Other or Replacement
    if (provider.fetchRaiseTicketJobRolesList[index].jobRollName == 'Route') {
      if (!isRouteAllowed) {
        return const SizedBox.shrink();
      }
    }

    if (provider.fetchRaiseTicketJobRolesList[index].jobRollName ==
        'Sales Executive') {
      if (provider.chosenComplaint == null ||
          !(provider.chosenComplaint == 'Other')) {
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
                value: provider
                    .fetchRaiseTicketJobRolesList[index].isJobRollSelected,
                activeColor: blue8ED0,
                onChanged: (bool? newValue) async {
                  if (newValue == false) {
                    provider.selectedAgents.clear();
                    provider.selectedExecutive.clear();
                    provider.selectedPhoneOrderRouteId = null;
                    provider.selectedAll = false;
                    provider.selectSalesExecutiveAll = false;
                    provider.fetchRaiseTicketJobRolesList[index]
                        .isJobRollSelected = false;
                    provider.notifyListeners();
                    return;
                  }

                  provider.selectedAgents.clear();
                  provider.selectedExecutive.clear();
                  provider.selectedAll = false;
                  provider.selectSalesExecutiveAll = false;
                  provider.notifyListeners();

                  provider.selectRaiseTicketSingleRole(index);

                  // 🔵 Show route selection alert only when Route checkbox is checked
                  if (provider.fetchRaiseTicketJobRolesList[index]
                              .jobRollName ==
                          'Route' &&
                      newValue == true &&
                      isRouteAllowed) {
                    provider.routeController.clear();
                    await provider.fetchRoutesData(context);
                    _preselectCustomerRoute(provider, value);
                    final routeCustomerRegion =
                        value.selectedCustomerRegion.isNotEmpty
                            ? value.selectedCustomerRegion
                            : (provider.selectedPhoneOrderRegionName != null &&
                                    provider
                                        .selectedPhoneOrderRegionName!.isNotEmpty
                                ? provider.selectedPhoneOrderRegionName!
                                : provider.regionName);
                    // Show route selection alert only once when checkbox is checked
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (context.mounted) {
                        showRouteSelectionAlert(context, provider,
                            customerRegion: routeCustomerRegion,
                            jobRolesList:
                                provider.fetchRaiseTicketJobRolesList);
                      }
                    });
                  }

                  final targetRegion = (from == 'newcustomer')
                      ? provider.regionName
                      : (value.selectedCustomerRegion.isNotEmpty
                          ? value.selectedCustomerRegion
                          : (provider.selectedPhoneOrderRegionName != null &&
                                  provider
                                      .selectedPhoneOrderRegionName!.isNotEmpty
                              ? provider.selectedPhoneOrderRegionName!
                              : provider.regionName));

                  if (provider
                          .fetchRaiseTicketJobRolesList[index].jobRollName ==
                      'Sales Manager') {
                    await provider.fetchSalesMangerData(
                        '', context, value.selectedCustomerRouteId,
                        region: targetRegion);
                    selectStaffList(context, '',
                        jobRolesList: provider.fetchRaiseTicketJobRolesList);
                  } else if (provider
                          .fetchRaiseTicketJobRolesList[index].jobRollName ==
                      'Sales Executive') {
                    if (from == "newcustomer") {
                      await provider.fetchSalesExecitiveAddCustomer('', context,
                          region: targetRegion);
                    } else {
                      String selectedRouteNo =
                          (provider.selectedPhoneOrderRouteId != null &&
                                  provider
                                      .selectedPhoneOrderRouteId!.isNotEmpty)
                              ? provider.selectedPhoneOrderRouteId!
                              : value.selectedCustomerRouteName;

                      String selectedRouteId = value.selectedCustomerRouteId;
                      if (provider.selectedPhoneOrderRouteId != null &&
                          provider.selectedPhoneOrderRouteId!.isNotEmpty) {
                        final matchedRoute =
                            provider.phoneOrderRoutesList.firstWhere(
                          (r) =>
                              r['routeNumber'] ==
                              provider.selectedPhoneOrderRouteId,
                          orElse: () => <String, dynamic>{},
                        );
                        if (matchedRoute.isNotEmpty &&
                            matchedRoute['routeId'] != null) {
                          selectedRouteId = matchedRoute['routeId']!.toString();
                        }
                      }

                      final targetRegion = (from == 'newcustomer')
                          ? provider.regionName
                          : (value.selectedCustomerRegion.isNotEmpty
                              ? value.selectedCustomerRegion
                              : (provider.selectedPhoneOrderRegionName !=
                                          null &&
                                      provider.selectedPhoneOrderRegionName!
                                          .isNotEmpty
                                  ? provider.selectedPhoneOrderRegionName!
                                  : provider.regionName));

                      await provider.fetchSalesExecitiveData(
                        '',
                        context,
                        selectedRouteId,
                        selectedRouteNo,
                        region: targetRegion,
                      );
                    }
                    selectStaffListRaiseTicketSalesExecutive(context, '',
                        jobRolesList: provider.fetchRaiseTicketJobRolesList);
                  }

                  print(
                      "Selected JobRoleID: ${provider.fetchRaiseTicketJobRolesList[index].jobRollID}");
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

void selectStaffList(BuildContext context, String customer,
    {List<JobRolls>? jobRolesList}) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: Colors.transparent, // to avoid double shadow
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                // Filter the salesAgentList based on searchQuery
                final filteredAgents = provider.salesAgentList.where((agent) {
                  return agent.agentName
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase());
                }).toList();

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
                              final activeList =
                                  jobRolesList ?? provider.jobRollsList;
                              if (activeList.isNotEmpty) {
                                final managerRoleIndex = activeList.indexWhere(
                                    (r) => r.jobRollName == 'Sales Manager');
                                if (managerRoleIndex != -1) {
                                  activeList[managerRoleIndex]
                                      .isJobRollSelected = false;
                                }

                                provider.selectedAgents.clear();
                                provider.selectedAll = false;
                                provider.notifyListeners();
                              }
                              Navigator.pop(context);
                            },
                            child: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search sales manager...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      provider.isLoadingAgents
                          ? const Center(
                              child:
                                  CircularProgressIndicator(color: Colors.blue))
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                child: filteredAgents.isEmpty
                                    ? const Center(
                                        child: Text('No Sales Managers found'))
                                    : ListView.builder(
                                        shrinkWrap: true,
                                        physics: const ScrollPhysics(),
                                        itemCount: filteredAgents.length +
                                            (searchQuery.isEmpty
                                                ? 1
                                                : 0), // +1 for "All" only when not searching
                                        itemBuilder: (context, index) {
                                          if (searchQuery.isEmpty &&
                                              index == 0) {
                                            // All Option
                                            final isSelected =
                                                provider.selectedAll;
                                            return GestureDetector(
                                              onTap: () {
                                                provider.selectAllAgents();
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                        horizontal: 10),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? const Color(0xffDBF3FF)
                                                      : Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: const Text(
                                                  "All Sales Managers",
                                                  style: TextStyle(
                                                      color: Color(0xff545454),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            );
                                          } else {
                                            final agent = filteredAgents[index -
                                                (searchQuery.isEmpty ? 1 : 0)];
                                            final isSelected =
                                                provider.isAgentSelected(agent);

                                            return GestureDetector(
                                              onTap: () {
                                                print(agent.agentID);
                                                print("dsfdsdgffsg");
                                                provider.toggleAgentSelection(
                                                    agent);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                        horizontal: 10),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? const Color(0xffDBF3FF)
                                                      : Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  agent.agentName,
                                                  style: const TextStyle(
                                                      color: Color(0xff545454),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14),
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                provider.selectedAll
                                    ? "All Sales Managers"
                                    : provider.selectedAgents
                                        .map((a) => a.agentName)
                                        .join(', '),
                                style: const TextStyle(
                                    color: Color(0xff545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              if (provider.selectedAgents.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please assign to at least one staff"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else {
                                Navigator.pop(context); // close the dialog
                                // Proceed with assignment logic here
                              }

                              // Send selected agents logic
                            },
                            child: const CircleAvatar(
                              backgroundColor: Colors.indigo,
                              radius: 22,
                              child: Icon(Icons.send, color: Colors.white),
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
    },
  );
}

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

void selectStaffListShiftLocationSalesExecutive(
    BuildContext context, String customer,
    {List<JobRolls>? jobRolesList}) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: Colors.transparent, // to avoid double shadow
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                final isSearching = searchQuery.trim().isNotEmpty;
                final fullSearchList = provider.allSalesExecutiveList.isNotEmpty
                    ? provider.allSalesExecutiveList
                    : provider.salesExecutiveList;
                final sourceList = isSearching
                    ? fullSearchList
                    : provider.recommendedExecutiveList;

                final query = searchQuery.trim().toLowerCase();
                final filteredExecutives = sourceList.where((agent) {
                  return agent.agentName.toLowerCase().contains(query) ||
                      agent.agentPhone.toLowerCase().contains(query);
                }).toList();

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
                              final activeList =
                                  jobRolesList ?? provider.jobRollsList;
                              if (activeList.isNotEmpty) {
                                final execRoleIndex = activeList.indexWhere(
                                    (r) => r.jobRollName == 'Sales Executive');
                                if (execRoleIndex != -1) {
                                  activeList[execRoleIndex].isJobRollSelected =
                                      false;
                                }
                                provider.selectedAgents.clear();
                                provider.selectedAll = false;
                                provider.selectSalesExecutiveAll = false;
                                provider.selectedExecutive.clear();
                                provider.notifyListeners();
                              }
                              Navigator.pop(context);
                            },
                            child: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search sales executive...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      provider.isLoadingExecutive
                          ? const Center(
                              child:
                                  CircularProgressIndicator(color: Colors.blue))
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (!isSearching &&
                                        provider.recommendedExecutiveList
                                            .isNotEmpty)
                                      const Padding(
                                        padding:
                                            EdgeInsets.only(bottom: 6, left: 4),
                                        child: Text(
                                          "Recommended Executives",
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff3F9DFF),
                                          ),
                                        ),
                                      ),
                                    Expanded(
                                      child: filteredExecutives.isEmpty
                                          ? Center(
                                              child: Text(
                                                isSearching
                                                    ? 'No Sales Executives found'
                                                    : 'No recommended Sales Executives for this route.\nSearch above to find any Sales Executive.',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                              ),
                                            )
                                          : ListView.builder(
                                              shrinkWrap: true,
                                              physics: const ScrollPhysics(),
                                              itemCount: filteredExecutives
                                                      .length +
                                                  (searchQuery.isEmpty
                                                      ? 1
                                                      : 0), // +1 for "All" only when not searching
                                              itemBuilder: (context, index) {
                                                if (searchQuery.isEmpty &&
                                                    index == 0) {
                                                  // All Option
                                                  final isSelected = provider
                                                      .selectSalesExecutiveAll;
                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .selectAllExecutive();
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: const Text(
                                                        "All Sales Executives",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                } else {
                                                  final agent =
                                                      filteredExecutives[index -
                                                          (searchQuery.isEmpty
                                                              ? 1
                                                              : 0)];
                                                  final isSelected = provider
                                                      .isSalesExecutiveSelectedFun(
                                                          agent);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .toggleSalesExecutiveSelection(
                                                              agent);
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Text(
                                                        agent.agentName,
                                                        style: const TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                provider.selectSalesExecutiveAll
                                    ? "All Sales Executives"
                                    : provider.selectedExecutive
                                        .map((a) => a.agentName)
                                        .join(', '),
                                style: const TextStyle(
                                    color: Color(0xff545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              if (provider.selectedExecutive.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please assign to at least one staff"),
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
                              child:
                                  const Icon(Icons.send, color: Colors.white),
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
    },
  );
}

void selectStaffListRaiseTicketSalesExecutive(
    BuildContext context, String customer,
    {List<JobRolls>? jobRolesList}) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: Colors.transparent, // to avoid double shadow
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                final isSearching = searchQuery.trim().isNotEmpty;
                final fullSearchList = provider.allSalesExecutiveList.isNotEmpty
                    ? provider.allSalesExecutiveList
                    : provider.salesExecutiveList;
                final sourceList = isSearching
                    ? fullSearchList
                    : provider.recommendedExecutiveList;

                final query = searchQuery.trim().toLowerCase();
                final filteredExecutives = sourceList.where((agent) {
                  return agent.agentName.toLowerCase().contains(query) ||
                      agent.agentPhone.toLowerCase().contains(query);
                }).toList();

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
                              final activeList = jobRolesList ??
                                  provider.fetchRaiseTicketJobRolesList;
                              if (activeList.isNotEmpty) {
                                final execRoleIndex = activeList.indexWhere(
                                    (r) => r.jobRollName == 'Sales Executive');
                                if (execRoleIndex != -1) {
                                  activeList[execRoleIndex].isJobRollSelected =
                                      false;
                                }
                                provider.selectedAgents.clear();
                                provider.selectedAll = false;
                                provider.selectSalesExecutiveAll = false;
                                provider.selectedExecutive.clear();
                                provider.notifyListeners();
                              }
                              Navigator.pop(context);
                            },
                            child: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search sales executive...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      provider.isLoadingExecutive
                          ? const Center(
                              child:
                                  CircularProgressIndicator(color: Colors.blue))
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (!isSearching &&
                                        provider.recommendedExecutiveList
                                            .isNotEmpty)
                                      const Padding(
                                        padding:
                                            EdgeInsets.only(bottom: 6, left: 4),
                                        child: Text(
                                          "Recommended Executives",
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff3F9DFF),
                                          ),
                                        ),
                                      ),
                                    Expanded(
                                      child: filteredExecutives.isEmpty
                                          ? Center(
                                              child: Text(
                                                isSearching
                                                    ? 'No Sales Executives found'
                                                    : 'No recommended Sales Executives for this route.\nSearch above to find any Sales Executive.',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                              ),
                                            )
                                          : ListView.builder(
                                              shrinkWrap: true,
                                              physics: const ScrollPhysics(),
                                              itemCount: filteredExecutives
                                                      .length +
                                                  (searchQuery.isEmpty
                                                      ? 1
                                                      : 0), // +1 for "All" only when not searching
                                              itemBuilder: (context, index) {
                                                if (searchQuery.isEmpty &&
                                                    index == 0) {
                                                  // All Option
                                                  final isSelected = provider
                                                      .selectSalesExecutiveAll;
                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .selectAllExecutive();
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: const Text(
                                                        "All Sales Executives",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                } else {
                                                  final agent =
                                                      filteredExecutives[index -
                                                          (searchQuery.isEmpty
                                                              ? 1
                                                              : 0)];
                                                  final isSelected = provider
                                                      .isSalesExecutiveSelectedFun(
                                                          agent);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .toggleSalesExecutiveSelection(
                                                              agent);
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Text(
                                                        agent.agentName,
                                                        style: const TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                provider.selectSalesExecutiveAll
                                    ? "All Sales Executives"
                                    : provider.selectedExecutive
                                        .map((a) => a.agentName)
                                        .join(', '),
                                style: const TextStyle(
                                    color: Color(0xff545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              if (provider.selectedExecutive.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please assign to at least one staff"),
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
                              child:
                                  const Icon(Icons.send, color: Colors.white),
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
    },
  );
}

void selectStaffListPhoneOrderSalesExecutive(
    BuildContext context, String customer,
    {List<JobRolls>? jobRolesList}) {
  print("asfdsacxzasdzxzxc");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: Colors.transparent, // to avoid double shadow
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                final isSearching = searchQuery.trim().isNotEmpty;
                final fullSearchList = provider.allSalesExecutiveList.isNotEmpty
                    ? provider.allSalesExecutiveList
                    : provider.salesExecutiveList;
                final sourceList = isSearching
                    ? fullSearchList
                    : provider.recommendedExecutiveList;

                final query = searchQuery.trim().toLowerCase();
                final filteredExecutives = sourceList.where((agent) {
                  return agent.agentName.toLowerCase().contains(query) ||
                      agent.agentPhone.toLowerCase().contains(query);
                }).toList();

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
                              final activeList = jobRolesList ??
                                  provider.fetchPhoneOrderJobRolesList;
                              if (activeList.isNotEmpty) {
                                final execRoleIndex = activeList.indexWhere(
                                    (r) => r.jobRollName == 'Sales Executive');
                                if (execRoleIndex != -1) {
                                  activeList[execRoleIndex].isJobRollSelected =
                                      false;
                                }
                              }
                              provider.selectedExecutive.clear();
                              provider.selectSalesExecutiveAll = false;
                              provider.notifyListeners();
                              Navigator.pop(context);
                            },
                            child: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search sales executive...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      provider.isLoadingExecutive
                          ? const Center(
                              child:
                                  CircularProgressIndicator(color: Colors.blue))
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (!isSearching &&
                                        provider.recommendedExecutiveList
                                            .isNotEmpty)
                                      const Padding(
                                        padding:
                                            EdgeInsets.only(bottom: 6, left: 4),
                                        child: Text(
                                          "Recommended Executives",
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff3F9DFF),
                                          ),
                                        ),
                                      ),
                                    Expanded(
                                      child: filteredExecutives.isEmpty
                                          ? Center(
                                              child: Text(
                                                isSearching
                                                    ? 'No Sales Executives found'
                                                    : 'No recommended Sales Executives for this route.\nSearch above to find any Sales Executive.',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                              ),
                                            )
                                          : ListView.builder(
                                              shrinkWrap: true,
                                              physics: const ScrollPhysics(),
                                              itemCount: filteredExecutives
                                                      .length +
                                                  (searchQuery.isEmpty
                                                      ? 1
                                                      : 0), // +1 for "All" only when not searching
                                              itemBuilder: (context, index) {
                                                if (searchQuery.isEmpty &&
                                                    index == 0) {
                                                  // All Option
                                                  final isSelected = provider
                                                      .selectSalesExecutiveAll;
                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .selectAllExecutive();
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: const Text(
                                                        "All Sales Executives",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                } else {
                                                  final agent =
                                                      filteredExecutives[index -
                                                          (searchQuery.isEmpty
                                                              ? 1
                                                              : 0)];
                                                  final isSelected = provider
                                                      .isSalesExecutiveSelectedFun(
                                                          agent);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      provider
                                                          .toggleSalesExecutiveSelection(
                                                              agent);
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? const Color(
                                                                0xffDBF3FF)
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Text(
                                                        agent.agentName,
                                                        style: const TextStyle(
                                                            color: Color(
                                                                0xff545454),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                provider.selectSalesExecutiveAll
                                    ? "All Sales Executives"
                                    : provider.selectedExecutive
                                        .map((a) => a.agentName)
                                        .join(', '),
                                style: const TextStyle(
                                    color: Color(0xff545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              if (provider.selectedExecutive.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please assign to at least one staff"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else {
                                Navigator.pop(context); // close the dialog
                                // Proceed with assignment logic here
                              }

                              // Send selected agents logic
                            },
                            child: const CircleAvatar(
                              backgroundColor: Colors.indigo,
                              radius: 22,
                              child: Icon(Icons.send, color: Colors.white),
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
    },
  );
}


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

