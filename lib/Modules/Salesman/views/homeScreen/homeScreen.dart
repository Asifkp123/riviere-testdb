import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/compactModeCompletedDeliveryCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/salesmanSalesBuildings.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/complactModeCancelledDEliveryCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCancelDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCompletedDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
import 'package:riviere/Widgets/PhoneOrdersHeaderSection_Widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../controllers/salesManProvider.dart';

class HomeScreenForSalesMan extends StatefulWidget {
  final String userName, route, userId, userPhone, userDesignation, regionId, routeId;
  const HomeScreenForSalesMan({
    super.key,
    required this.userName,
    required this.route,
    required this.userId,
    required this.userPhone,
    required this.userDesignation,
    required this.regionId,
    required this.routeId,
  });

  @override
  State<HomeScreenForSalesMan> createState() => _HomeScreenForSalesManState();
}

class _HomeScreenForSalesManState extends State<HomeScreenForSalesMan> {
  Stream<int>? _pendingOrdersStream;

  @override
  Widget build(BuildContext context) {
    String userName = widget.userName;
    String route = widget.route;
    String userId = widget.userId;
    String userPhone = widget.userPhone;
    String userDesignation = widget.userDesignation;
    String regionId = widget.regionId;
    String routeId = widget.routeId;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer2<SalesmenHomescreenProvider, SalesManProvider>(
            builder: (context15, salesHomePro, salesManPro, child) {
          // MEMOIZATION & STATE STORE FIX: Previous code called salesManPro.getNotViewedPendingOrdersStreamSalesMan(...)
          // inline inside StreamBuilder.stream on every build(). Each rebuild created a NEW Firestore .snapshots() stream.
          // Now we retrieve the memoized stream and store it in state, ensuring StreamBuilder reuses the exact same stream across rebuilds.
          _pendingOrdersStream ??= salesManPro.getNotViewedPendingOrdersStreamSalesMan(
              route, regionId, userId);

          return Column(
            children: [
              StreamBuilder<int>(
                  stream: _pendingOrdersStream,
                  initialData: 0,
                  builder: (context, snapshot) {
                    int notViewedCount = snapshot.data ?? 0;
                    return Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(top: 5, right: 5),
                          child: Row(
                            children: [
                              Expanded(
                                child: Consumer2<SalesManProvider,
                                        SalesmenHomescreenProvider>(
                                    builder: (context23, salesManPro,
                                        homeProvider, child) {
                                  bool isPending =
                                      homeProvider.selectedStatusCategory ==
                                          "Pending";
                                  return InkWell(
                                    onTap: () {
                                      salesManPro.selectDateDialogue(
                                        context: context,
                                        lastDate: isPending
                                            ? DateTime(2100)
                                            : DateTime.now(),
                                        firstDate: DateTime(2015),
                                        initialDate: DateTime.now(),
                                        iconColor: blue3F9D,
                                        onDateSelected:
                                            (DateTime selectedDate) async {
                                          final prefs = await SharedPreferences
                                              .getInstance();
                                          String section =
                                              prefs.getString('section') ?? "";
                                          String route =
                                              prefs.getString('route') ?? "";
                                          String regionId =
                                              prefs.getString('regionId') ?? "";
                                          final routeIdList = prefs.getStringList('routeId');
                                          String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                                              ? routeIdList.first
                                              : '';
                                          DateTime firstDate = DateTime(
                                              selectedDate.year,
                                              selectedDate.month,
                                              selectedDate.day);
                                          DateTime endDate = firstDate.add(
                                              const Duration(
                                                  hours: 23,
                                                  seconds: 59,
                                                  minutes: 59));
                                          salesManPro.buildingSearchClear();
                                          switch (homeProvider
                                              .selectedStatusCategory) {
                                            case "Pending":
                                              await salesManPro
                                                  .fetchSaleBuildings(
                                                      'pending',
                                                      firstDate,
                                                      endDate,
                                                      routeId,
                                                      route,
                                                      regionId,
                                                      section);
                                              if (salesManPro
                                                  .filterSalesBuildingsData!
                                                  .buildings
                                                  .isNotEmpty) {
                                                if (homeProvider.selectedMode !=
                                                    "Expand") {
                                                  salesManPro
                                                      .collapseAllBuildings();
                                                } else {
                                                  salesManPro
                                                      .expandAllBuildings();
                                                  salesHomePro.toggleMode();
                                                }
                                              }
                                              break;
                                            case "Completed":
                                              await salesManPro
                                                  .fetchSaleBuildings(
                                                      'completed',
                                                      firstDate,
                                                      endDate,
                                                      routeId,
                                                      route,
                                                      regionId,
                                                      section);
                                              if (salesManPro
                                                  .filterSalesBuildingsData!
                                                  .buildings
                                                  .isNotEmpty) {
                                                salesManPro
                                                    .collapseAllBuildings();
                                              }
                                              break;
                                            default:
                                              await salesManPro
                                                  .fetchSaleBuildings(
                                                      'cancelled',
                                                      firstDate,
                                                      endDate,
                                                      routeId,
                                                      route,
                                                      regionId,
                                                      section);
                                              if (salesManPro
                                                  .filterSalesBuildingsData!
                                                  .buildings
                                                  .isNotEmpty) {
                                                salesManPro
                                                    .collapseAllBuildings();
                                              }
                                              break;
                                          }
                                        },
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text_Widget(
                                            text: salesManPro
                                                    .dateController.text.isEmpty
                                                ? DateFormat('E,dd MMM')
                                                    .format(DateTime.now())
                                                : salesManPro
                                                    .dateController.text,
                                            fontSize: 14,
                                          ),
                                          const SizedBox(width: 8),
                                          const Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Consumer2<SalesManProvider,
                                        SalesmenHomescreenProvider>(
                                    builder: (context58, salesManPro,
                                        salesHomePro, child) {
                                  return InkWell(
                                    onTap: () async {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (dialogContext) =>
                                            WillPopScope(
                                          onWillPop: () async => false,
                                          child: Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                scale: 5),
                                          ),
                                        ),
                                      );

                                      try {
                                        final prefs = await SharedPreferences
                                            .getInstance();
                                        String? region =
                                            prefs.getString('region');
                                        String? regionId =
                                            prefs.getString('regionId');
                                        String? routeNumber =
                                            prefs.getString('route');
                                        String? jobRole =
                                            prefs.getString('job_role');
                                        DateTime now = DateTime.now();
                                        DateTime firstDate = DateTime(
                                            now.year, now.month, now.day);
                                        DateTime endDate = firstDate.add(
                                            const Duration(
                                                hours: 23,
                                                minutes: 59,
                                                seconds: 59));

                                        salesManPro.buildingSearchClear();
                                        salesManPro.updatePhoneOrderDate(now);
                                        salesManPro.resetSaleState();
                                        await salesManPro
                                            .fetchPhoneOrdersForSalesMan(
                                          regionId!,
                                          jobRole!,
                                          routeNumber ?? "",
                                          "PENDING",
                                          firstDate,
                                          endDate,
                                        );

                                        salesHomePro.selectCategoryPhoneOrder(
                                            'Pending');

                                        if (Navigator.canPop(context)) {
                                          Navigator.pop(context);
                                        }

                                        if (!context.mounted) return;

                                        callNext(
                                          PhoneOrderScreen(
                                            addedByName: userName,
                                            addedById: userId,
                                            addedByPhone: userPhone,
                                            userRouteNumber: route,
                                            fromWhere: 'SALESMAN',
                                            userDesignation: userDesignation,
                                          ),
                                          context,
                                        );

                                        try {
                                          await salesManPro
                                              .markOrdersAsViewed(userId);
                                        } catch (e) {
                                          print("Error in markOrdersAsViewed: $e");
                                        }
                                      } catch (e) {
                                        // Close loader on error
                                        if (Navigator.canPop(context)) {
                                          Navigator.pop(context);
                                        }

                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content: Text(
                                                    'Error: ${e.toString()}')),
                                          );
                                        }

                                        print("Phone Orders Error: $e");
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      decoration: BoxDecoration(
                                        color: blue8ED0,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/icons/order.png',
                                            scale: 1.5,
                                          ),
                                          const SizedBox(width: 8),
                                          Text_Widget(
                                            text: "Phone Orders",
                                            fontSize: 14,
                                            fontweight: wt400,
                                            color: whiteFFFF,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                        if (notViewedCount > 0)
                          Positioned(
                            right: 1,
                            top: 1,
                            child: CircleAvatar(
                              backgroundColor:
                                  const Color.fromARGB(255, 250, 78, 78),
                              radius: 9,
                              child: Text(
                                notViewedCount.toString(),
                                style: const TextStyle(
                                    color: whiteFFFF, fontSize: 10),
                              ),
                            ),
                          )
                      ],
                    );
                  }),
              sizedBoxHT10,
              // CustomTabBar(onCategorySelected: salesHomePro.selectCategory,
              //   listLength:'',),
              CustomTabBar(
                onCategorySelected: (category) {
                  salesHomePro.selectCategory(category);
                  salesHomePro.toggleModeBuildingList();
                },
                listLength: '',
              ),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    sizedBoxHT10,
                    SizedBox(
                      height: 43,
                      child: Row(
                        children: [
                          Expanded(
                            child: Consumer<SalesManProvider>(
                              builder: (context32, salesmanPro, child) {
                                return Selector<SalesManProvider, String?>(
                                    selector: (_, provider) =>
                                        provider.searchQuery,
                                    builder: (context, searchQuery, child) {
                                      final controller = context
                                          .read<SalesManProvider>()
                                          .searchController;
                                      if (searchQuery != null &&
                                          controller.text != searchQuery) {
                                        controller.text =
                                            searchQuery; // Sync controller with provider
                                      }

                                      return TextFormField(
                                        controller: controller,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide.none,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          hintText:
                                              "Search Customer or Buildings",
                                          contentPadding:
                                              const EdgeInsets.only(top: 5),
                                          hintStyle: const TextStyle(
                                            fontSize: 11,
                                            color: grey5454,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          fillColor: whiteFFFF,
                                          filled: true,
                                          prefixIcon: const Icon(Icons.search),
                                        ),
                                        onChanged: (value) {
                                          salesmanPro
                                              .searchCustomerOrBuildings(value);
                                        },
                                      );
                                    });
                              },
                            ),
                          ),
                          sizedBoxWT10,
                          Consumer<SalesManProvider>(
                            builder: (context, salesmanPro, child) {
                              return GestureDetector(
                                onTap: () {
                                  salesmanPro.isLocationSearch =
                                      !salesmanPro.isLocationSearch;
                                  salesmanPro.notifyListeners();
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: salesmanPro.isLocationSearch
                                        ? Colors.blue
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.location_on,
                                    color: salesmanPro.isLocationSearch
                                        ? Colors.white
                                        : Colors.grey,
                                  ),
                                ),
                              );
                            },
                          ),
                          sizedBoxWT10,
                          Modesection(),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: PhoneordersheadersectionWidgets(),
                    ),
                    BuildingWithFloorsCardList(
                      addedByPhone: userPhone,
                      addedById: userId,
                      addedByName: userName,
                      isShareButtonHide: false,
                    ),
                  ],
                ),
              )
            ],
          );
        }),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      SalesmenHomescreenProvider provider,
      SalesManProvider salesmanPro,
      String addedById,
      String addedByName,
      String addedByPhone) {
    switch (provider.selectedStatusCategory) {
      case "Pending":
        return BuildingWithFloorsCardList(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName);
      case "Completed":
        return BuildingWithFloorsCardList(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName);
      // if (provider.selectedMode == "Compact") {
      //   return const CompactModeCompletedDeliveryCardList();
      // }
      // return ExpandedModeCompletedDeliveryList();

      case "Cancelled":
        return BuildingWithFloorsCardList(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName);
      // if (provider.selectedMode == "Compact") {
      //   return  CompactModeCancelledDeliveryCardList(addedByPhone: addedByPhone,addedById: addedById,addedByName: userName,);
      // }
      // return ExpandedModeCancelDeliveryList(addedById: addedById,addedByName: userName,addedByPhone: addedByPhone,);

      default:
        // if (provider.selectedMode == "Compact") {
        return BuildingWithFloorsCardList(
            addedById: addedById,
            addedByName: addedByName,
            addedByPhone: addedByPhone);
      // }
      // return ExpandedModePendingDeliveryList(addedById: addedById,addedByName: userName,addedByPhone: addedByPhone,);
    }
  }
}
