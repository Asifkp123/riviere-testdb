import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Offers_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/order_trace_roadmap_dialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/utils/SearchCustomerWidget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/active_customers_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/profile/cc_profile_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../../../Providers/MainProvider.dart';
import '../../../Providers/ServiceAgrementProvider.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/authProviderForCustomerCare.dart';
import '../Controllers/callback_alert_provider.dart';
import '../Controllers/cc_profile_provider.dart';
import '../Controllers/home_screen_provider.dart';
import '../Controllers/pendingTaskProviderNew.dart';
import '../modalClass/customerSearch.dart';
import 'activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';

// Current local app version (increment this to e.g. "2" before building and deploying)
const String localCCVersion = "29";

///cc_version asif lock

class HomeScreen_CustomerCare extends StatefulWidget {
  HomeScreen_CustomerCare({super.key});

  @override
  State<HomeScreen_CustomerCare> createState() =>
      _HomeScreen_CustomerCareState();
}

class _HomeScreen_CustomerCareState extends State<HomeScreen_CustomerCare> {
  bool _isPrecached = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final params = Uri.base.queryParameters;
      if (params['screen'] == 'advancedSearch') {
        _autoOpenAdvancedSearch();
      }
      final dbProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);
      // final careProvider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      dbProvider.getPendingTasksHeaderCount();

      // Start listening for assigned tasks
      final alertProvider =
          Provider.of<CallbackAlertProvider>(context, listen: false);
      final homeProvider =
          Provider.of<HomeScreenProviderForCC>(context, listen: false);
      // final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      alertProvider.callbackAssignedListenAlert(homeProvider.agentId);

      // Fetch customer care profile details
      final ccProfileProvider =
          Provider.of<CustomerCareProfileProvider>(context, listen: false);
      ccProfileProvider.fetchProfile();
    });
  }

  void _autoOpenAdvancedSearch() {
    final careProRead = context.read<CustomerCareWebMainProvider>();
    careProRead.loadMoreCount = 10;
    clearProValues(context);
    careProRead.setDeliveryDayName(null, -1);
    careProRead.toggleRegion('', '');
    callNext(const AdvancedSearch(), context);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isPrecached) {
      // precacheImage(const AssetImage("assets/web/waterDrop.gif"), context);
      precacheImage(const AssetImage("assets/web/waterDrop-ezgif.com-gif-to-webp-converter.webp"), context);
      precacheImage(
          const AssetImage("assets/web/homescreen_asset.png"), context);
      precacheImage(const AssetImage("assets/web/icons/offers.png"), context);
      _isPrecached = true;
    }
  }

  @override
  void dispose() {
    // Stop the Firestore listener when leaving the page
    final alertProvider =
        Provider.of<CallbackAlertProvider>(context, listen: false);
    alertProvider.disposeListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    final size = MediaQuery.sizeOf(context);
    final height = size.height;
    final width = size.width;

    return Scaffold(
      // backgroundColor: whiteF7F7,
      body: Stack(
        children: [
          Container(
            height: height / 1,
            width: width / 1,
            decoration: BoxDecoration(
              image: const DecorationImage(
                  // image: AssetImage("assets/web/waterDrop.gif"),
                  image: AssetImage("assets/web/waterDrop-ezgif.com-gif-to-webp-converter.webp"),
                  fit: BoxFit.cover,
                  opacity: 0.2),
              color: Colors.white.withAlpha(5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1st container
                Container(
                  height: height / 9,
                  width: width / 1,
                  color: whiteFFFF,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) =>
                                    const OrderTraceRoadmapDialog(),
                              );
                            },
                            child: Image.asset(
                              "assets/riviere.png",
                              scale: 3,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 3.3,
                        ),
                        InkWell(
                          onTap: () async {
                            context
                                .read<CustomerCareWebMainProvider>()
                                .getOffersForCC();
                            final adminPro = Provider.of<AdminProvider>(context,
                                listen: false);
                            await adminPro.fetchCompositions();
                            showGeneralDialog(
                              barrierLabel: "Label",
                              barrierDismissible: true,
                              barrierColor: Colors.black.withOpacity(0.5),
                              transitionDuration:
                                  const Duration(milliseconds: 700),
                              context: context,
                              pageBuilder: (context, anim1, anim2) {
                                return const Align(
                                  alignment: Alignment.bottomCenter,
                                  child:
                                      waterCombinations_TransparentContainer(),
                                );
                              },
                              transitionBuilder:
                                  (context, anim1, anim2, child) {
                                return SlideTransition(
                                  position: Tween(
                                          begin: const Offset(0, 1),
                                          end: const Offset(0, 0))
                                      .animate(anim1),
                                  child: child,
                                );
                              },
                            );

                            // showDialog(
                            //   context: context,
                            //   builder: (context) {
                            //     return Information_TransparentContainer();
                            //   },
                            // );
                          },
                          child: Container(
                            width: width / 6.6,
                            height: height / 16,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: -4,
                                    blurRadius: 13,
                                    offset: const Offset(0, 5),
                                  ),
                                ]),
                            // color: whiteFFFF,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.water_drop,
                                  color: blue3F9D,
                                  size: 20,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Compositions",
                                  fontSize: font14,
                                  fontweight: wt700,
                                  color: black0000,
                                )
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            context
                                .read<CustomerCareWebMainProvider>()
                                .getOffersForCC();
                            showGeneralDialog(
                              barrierLabel: "Label",
                              barrierDismissible: true,
                              barrierColor: Colors.black.withOpacity(0.5),
                              transitionDuration:
                                  const Duration(milliseconds: 700),
                              context: context,
                              pageBuilder: (context, anim1, anim2) {
                                return const Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Offers_TransparentContainer(),
                                );
                              },
                              transitionBuilder:
                                  (context, anim1, anim2, child) {
                                return SlideTransition(
                                  position: Tween(
                                          begin: const Offset(0, 1),
                                          end: const Offset(0, 0))
                                      .animate(anim1),
                                  child: child,
                                );
                              },
                            );

                            // showDialog(
                            //   context: context,
                            //   builder: (context) {
                            //     return Information_TransparentContainer();
                            //   },
                            // );
                          },
                          child: Container(
                            width: width / 6.6,
                            height: height / 16,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: -4,
                                    blurRadius: 13,
                                    offset: const Offset(0, 5),
                                  ),
                                ]),
                            // color: whiteFFFF,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/web/icons/offers.png",
                                  scale: 5.5,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Offers",
                                  fontSize: font14,
                                  fontweight: wt700,
                                  color: black0000,
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        InkWell(
                          onTap: () async {
                            await context
                                .read<CustomerCareWebMainProvider>()
                                .fetchNotifications();
                            showGeneralDialog(
                              barrierLabel: "Label",
                              barrierDismissible: true,
                              barrierColor: Colors.black.withOpacity(0.5),
                              transitionDuration:
                                  const Duration(milliseconds: 700),
                              context: context,
                              pageBuilder: (context, anim1, anim2) {
                                return const Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Information_TransparentContainer(),
                                );
                              },
                              transitionBuilder:
                                  (context, anim1, anim2, child) {
                                return SlideTransition(
                                  position: Tween(
                                          begin: const Offset(0, 1),
                                          end: const Offset(0, 0))
                                      .animate(anim1),
                                  child: child,
                                );
                              },
                            );
                          },
                          child: Container(
                            width: width / 6.6,
                            height: height / 16,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: -4,
                                    blurRadius: 13,
                                    offset: const Offset(0, 5),
                                  ),
                                ]),
                            // color: whiteFFFF,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.info,
                                  color: blue3F9D,
                                  size: 20,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Notifications",
                                  fontSize: font14,
                                  fontweight: wt700,
                                  color: black0000,
                                )
                              ],
                            ),
                          ),
                        ),
                        Selector<HomeScreenProviderForCC, String>(
                          selector: (_, p) => p.agentName,
                          builder: (context, agentName, child) {
                            return Selector<HomeScreenProviderForCC, String>(
                              selector: (_, p) => p.agentPhone,
                              builder: (context, agentPhone, child) {
                                return Consumer<CustomerCareProfileProvider>(
                                  builder: (context, ccProfilePro, child) {
                                    final profile = ccProfilePro.profileModel;
                                    final displayName = (profile != null &&
                                            profile.displayName
                                                .trim()
                                                .isNotEmpty)
                                        ? profile.displayName
                                        : agentName;
                                    final designationText = (profile != null &&
                                            profile.designation
                                                .trim()
                                                .isNotEmpty)
                                        ? profile.designation
                                        : "";
                                    final rawImage = profile?.imageStr ?? "";

                                    String avatarUrl = rawImage;
                                    if (kIsWeb &&
                                        avatarUrl.isNotEmpty &&
                                        avatarUrl.startsWith('http') &&
                                        !avatarUrl.contains('cors-anywhere')) {
                                      avatarUrl =
                                          'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$avatarUrl';
                                    }

                                    return InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => Dialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            clipBehavior: Clip.antiAlias,
                                            child: const SizedBox(
                                              width: 700,
                                              height: 650,
                                              child:
                                                  CustomerCareProfileScreen(),
                                            ),
                                          ),
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text_Widget(
                                                text: displayName.length > 20
                                                    ? "${displayName.substring(0, 20)}..."
                                                    : displayName,
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: blue3F9D,
                                              ),
                                              Text_Widget(
                                                text: designationText,
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: blue3F9D,
                                              ),
                                              FutureBuilder<DataSnapshot>(
                                                future: FirebaseDatabase
                                                    .instance
                                                    .ref()
                                                    .child("0")
                                                    .child("CC_VERSION")
                                                    .get(),
                                                builder: (context, snapshot) {
                                                  if (snapshot.connectionState ==
                                                          ConnectionState
                                                              .done &&
                                                      snapshot.hasData &&
                                                      snapshot.data!.value !=
                                                          null) {
                                                    final serverVersion =
                                                        snapshot.data!.value
                                                            .toString();
                                                    if (serverVersion !=
                                                        localCCVersion) {
                                                      return PulsingUpdateBadge(
                                                        currentVersion:
                                                            localCCVersion,
                                                        latestVersion:
                                                            serverVersion,
                                                      );
                                                    } else {
                                                      return Container(
                                                        margin: const EdgeInsets
                                                            .only(top: 4),
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 8,
                                                                vertical: 3),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: blueF3FF
                                                              .withOpacity(0.8),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          border: Border.all(
                                                              color: blue3F9D
                                                                  .withOpacity(
                                                                      0.3),
                                                              width: 1),
                                                        ),
                                                        child: Text_Widget(
                                                          text:
                                                              "Version: $localCCVersion",
                                                          fontSize: font9,
                                                          fontweight: wt700,
                                                          color: blue3F9D,
                                                        ),
                                                      );
                                                    }
                                                  }
                                                  // Fallback while loading
                                                  return Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            top: 4),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 8,
                                                        vertical: 3),
                                                    decoration: BoxDecoration(
                                                      color: blueF3FF
                                                          .withOpacity(0.8),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      border: Border.all(
                                                          color: blue3F9D
                                                              .withOpacity(0.3),
                                                          width: 1),
                                                    ),
                                                    child: Text_Widget(
                                                      text:
                                                          "Version: $localCCVersion",
                                                      fontSize: font9,
                                                      fontweight: wt700,
                                                      color: blue3F9D,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                          sizedBoxWT5,
                                          CircleAvatar(
                                            radius: 18,
                                            backgroundColor: whiteFFFF,
                                            child: ClipOval(
                                              child: avatarUrl.isNotEmpty
                                                  ? Image.network(
                                                      avatarUrl,
                                                      width: 36,
                                                      height: 36,
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (context,
                                                              error,
                                                              stackTrace) =>
                                                          Image.asset(
                                                        "assets/person.png",
                                                        scale: 2,
                                                      ),
                                                    )
                                                  : Image.asset(
                                                      "assets/person.png",
                                                      scale: 2,
                                                    ),
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // 2nd container
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30)),
                  child: Container(
                    width: width / 1,
                    height: height / 10,
                    child: Stack(
                      children: [
                        Image.asset(
                          "assets/web/homescreen_asset.png",
                          width: width / 1,
                          height: height / 10,
                          fit: BoxFit.fill,
                          frameBuilder:
                              (context, child, frame, wasSynchronouslyLoaded) {
                            if (wasSynchronouslyLoaded) return child;
                            return frame != null
                                ? child
                                : Shimmer.fromColors(
                                    baseColor: Colors.blue[900]!,
                                    highlightColor: Colors.blue[400]!,
                                    child: Container(
                                      width: width / 1,
                                      height: height / 10,
                                      color: Colors.white,
                                    ),
                                  );
                          },
                        ),
                        Center(
                          child: Text_Widget(
                            text:
                                "Like water, great support should be clear, essential, and reach everyone who needs it.",
                            fontSize: font20,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                //3rd Container
                Align(
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                          padding: const EdgeInsets.only(
                              left: 45, right: 45, top: 120),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: height / 12,
                                    width: width / 2.13,
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: const Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [SearchCustomerWidget()],
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  InkWell(
                                    onTap: () {
                                      final careProRead = context
                                          .read<CustomerCareWebMainProvider>();
                                      careProRead.loadMoreCount = 10;
                                      clearProValues(context);
                                      careProRead.setDeliveryDayName(null,
                                          -1); // Reset to null to show hint
                                      careProRead.toggleRegion(
                                          '', ''); // Reset to empty strings
                                      // _customerFormData.emiratesController.clear(); // Clear the controller
                                      // _customerMessageController.clear();
                                      callNext(const AdvancedSearch(), context);
                                    },
                                    child: Container(
                                      height: height / 12,
                                      width: width / 2.27,
                                      decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/web/icons/AdvancedSearch.png",
                                              scale: 5.5,
                                            ),
                                            sizedBoxWT8,
                                            Text_Widget(
                                              text: "Advanced Search",
                                              fontSize: font14,
                                              fontweight: wt700,
                                              color: blue3F9D,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT16,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  sizedBoxWT10,
                                  InkWell(
                                    onTap: () {
                                      final carePro = context
                                          .read<CustomerCareWebMainProvider>();
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .fetchActivityRegions();
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .getAllProducts("", "");
                                      // context
                                      //     .read<CustomerCareWebMainProvider>()
                                      //     .fetchAllActivitiesPhoneOrderCount();

                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .selectCategoryListing();
                                      // context.read<CustomerCareWebMainProvider>().fetchInitalActivities("TICKET");
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .fetchInitalActivities("ALL");
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .fetchTicketCounts();
                                      // context
                                      //     .read<CustomerCareWebMainProvider>()
                                      //     .fetchAllActivitiesTicketRaisedCount();
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .fetchAllActivitiesCount();
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .fetchAgentsData("", context);
                                      // context.read<CustomerCareWebMainProvider>(). selectedTabIndex = 0;
                                      // context.read<CustomerCareWebMainProvider>().isActivityFilterActive = false;
                                      // callNext(const ActivitiesCustomTabCareWeb(), context);
                                      callNext(const ActivitiesNewStructure(),
                                          context);
                                    },
                                    child: Container(
                                      width: width / 6.8,
                                      height: height / 16,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: -4,
                                              blurRadius: 13,
                                              offset: const Offset(0, 5),
                                            ),
                                          ]),
                                      // color: whiteFFFF,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/web/icons/activities.png",
                                            scale: 5.5,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Activities",
                                            fontSize: font14,
                                            fontweight: wt700,
                                            color: black0000,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  // Consumer2<MainProvider,PendingTasksProvider>(
                                  //     builder: (context1,mainPro,pendingTaskPro,child) {
                                  //       return InkWell(
                                  //           onTap: () async {
                                  //
                                  //             mainPro.setSelectedCategory('Call Back');
                                  //             await pendingTaskPro. getPendingTasksHeaderCount();
                                  //             pendingTaskPro.fetchInitalPendingTasks("CALL_BACK",context);
                                  //             mainPro.setSecondFilter("Tickets Raised",0);
                                  //             pendingTaskPro.setCallBackAsselectedCallTypeNotifier();
                                  //             mainPro.selectFirstIndex(0,"Call Back");
                                  //             pendingTaskPro.isPendingTskFilterActive = false;
                                  //
                                  //             callNext(const PendingTasksHomeForCustomerCare(), context);
                                  //             // callNext(const PendingTasksDashboard(), context);
                                  //           },
                                  //           child: Stack(
                                  //             clipBehavior: Clip.none,
                                  //             children: [
                                  //               Container(
                                  //                 width: width / 6.8,
                                  //                 height: height / 16,
                                  //                 decoration: BoxDecoration(
                                  //                   color: whiteFFFF,
                                  //                   borderRadius: BorderRadius.circular(8),
                                  //                   boxShadow: [
                                  //                     BoxShadow(
                                  //                       color: Colors.grey.withOpacity(0.5),
                                  //                       spreadRadius: -4,
                                  //                       blurRadius: 13,
                                  //                       offset: const Offset(0, 5),
                                  //                     ),
                                  //                   ],
                                  //                 ),
                                  //                 child: Row(
                                  //                   mainAxisAlignment: MainAxisAlignment.center,
                                  //                   children: [
                                  //                     Image.asset(
                                  //                       "assets/web/icons/pendingTaskBlue.png",
                                  //                       scale: 5.5,
                                  //                     ),
                                  //                     sizedBoxWT5,
                                  //                     Text_Widget(
                                  //                       text: "Pending Task",
                                  //                       fontSize: font14,
                                  //                       fontweight: wt700,
                                  //                       color: black0000,
                                  //                     ),
                                  //                   ],
                                  //                 ),
                                  //               ),
                                  //
                                  //               // Positioned badge
                                  //               if (pendingTaskPro.totalallCount > 0)
                                  //                 Positioned(
                                  //                   top: 0,
                                  //                   right: 1,
                                  //                   child: Container(
                                  //                     padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  //                     constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                                  //                     decoration: const BoxDecoration(
                                  //                       color: Colors.red,
                                  //                       borderRadius: BorderRadius.only(
                                  //                         topRight: Radius.circular(10),
                                  //                         bottomLeft: Radius.circular(10),),),
                                  //                     child: Text(
                                  //                       '${pendingTaskPro.totalallCount}',
                                  //                       style: const TextStyle(
                                  //                         color: Colors.white,
                                  //                         fontSize: 10,
                                  //                         fontWeight: FontWeight.bold,
                                  //                       ),
                                  //                       textAlign: TextAlign.center,
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //             ],
                                  //           )
                                  //
                                  //       );
                                  //     }
                                  // ),

                                  Consumer3<MainProvider, PendingTasksProvider,
                                          PendingTaskProviderNew>(
                                      builder: (context1,
                                          mainPro,
                                          pendingTaskPro,
                                          pendingTaskProNew,
                                          child) {
                                    return InkWell(
                                        onTap: () async {
                                          final careProRead = context.read<
                                              CustomerCareWebMainProvider>();
                                          final pendingTaskProRead = context
                                              .read<PendingTasksProvider>();
                                          final pendingTaskProNewRead = context
                                              .read<PendingTaskProviderNew>();
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (BuildContext context) {
                                              return Center(
                                                child: Image.asset(
                                                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                  height: 300,
                                                  width: 300,
                                                ),
                                              );
                                            },
                                          );
                                          // Reset filters
                                          pendingTaskPro
                                              .isPendingTskFilterActive = false;

                                          // Parallelize independent operations
                                          await Future.wait([
                                            careProRead.fetchAgentsData(
                                                "", context),
                                            pendingTaskPro
                                                .getPendingTasksHeaderCount(),
                                            pendingTaskPro
                                                .fetchAllStatusCounts(), // Fetch all status counts for dashboard
                                          ]);

                                          // Trigger initial data fetch (depends on above operations)
                                          await pendingTaskProNew
                                              .selectCategory('All', context);

                                          // Navigate to dashboard
                                          if (context.mounted) {
                                            Navigator.of(context)
                                                .pop(); // Close loading dialog
                                            callNext(
                                                const PendingTasksDashboard(),
                                                context);
                                          }
                                        },
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Container(
                                              width: width / 6.8,
                                              height: height / 16,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.5),
                                                    spreadRadius: -4,
                                                    blurRadius: 13,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/web/icons/pendingTaskBlue.png",
                                                    scale: 5.5,
                                                  ),
                                                  sizedBoxWT5,
                                                  Text_Widget(
                                                    text: "Pending Task",
                                                    fontSize: font14,
                                                    fontweight: wt700,
                                                    color: black0000,
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Positioned badge
                                            if (pendingTaskPro
                                                .isLoadingHeaderCount)
                                              Positioned(
                                                top: 0,
                                                right: 1,
                                                child: Shimmer.fromColors(
                                                  baseColor: Colors.grey[300]!,
                                                  highlightColor:
                                                      Colors.grey[100]!,
                                                  child: Container(
                                                    width: 25,
                                                    height: 18,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            else if (pendingTaskPro
                                                    .totalallCount >
                                                0)
                                              Positioned(
                                                top: 0,
                                                right: 1,
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                                  constraints:
                                                      const BoxConstraints(
                                                          minWidth: 16,
                                                          minHeight: 16),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Colors.red,
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomLeft:
                                                          Radius.circular(10),
                                                    ),
                                                  ),
                                                  child: Text(
                                                    '${pendingTaskPro.totalallCount}',
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ));
                                  }),
                                  sizedBoxWT10,
                                  Consumer<CustomerCareWebMainProvider>(
                                      builder: (context1, val, child) {
                                    return InkWell(
                                      onTap: () {
                                        final valRead = context.read<
                                            CustomerCareWebMainProvider>();
                                        // val.getCustomerStatusCounts();
                                        valRead.resetFilters();
                                        valRead.clearDateFilters();
                                        valRead.resetActiveCusFilter();
                                        valRead.refreshCustomers();
                                        valRead.isActiveCustomerFilterBool =
                                            false;
                                        valRead.hasCustomerFilterApplied =
                                            false;
                                        callNext(
                                            ActiveCustomersScreen(), context);
                                      },
                                      child: Container(
                                        width: width / 6.8,
                                        height: height / 16,
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.5),
                                                spreadRadius: -4,
                                                blurRadius: 13,
                                                offset: const Offset(0, 5),
                                              ),
                                            ]),
                                        // color: whiteFFFF,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/web/icons/activeCustomers.png",
                                              scale: 5.5,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: "Customers",
                                              fontSize: font14,
                                              fontweight: wt700,
                                              color: black0000,
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                                  sizedBoxWT10,
                                  Consumer<SalesExecutiveProvider>(builder:
                                      (context26, salesProvider, child) {
                                    return Row(
                                      children: [
                                        InkWell(
                                          onTap: () async {
                                            // final carePro = context.read<
                                            //     CustomerCareWebMainProvider>();
                                            // final mobPro = context
                                            //     .read<MobileNumberProvider>();
                                            // final adminPro =
                                            //     context.read<AdminProvider>();
                                            // final salesPro = context
                                            //     .read<SalesExecutiveProvider>();
                                            //
                                            // // Fetch regions first
                                            //  carePro
                                            //     .getRegionsForAddNewCustomer();
                                            //
                                            // if (carePro.regionList.isNotEmpty) {
                                            //   final firstRegion = carePro
                                            //       .regionList.first.regionName;
                                            //
                                            //   // Batch initial data fetching
                                            //   salesPro
                                            //       .fetchPetBottlesAndAccessories(
                                            //           firstRegion);
                                            //   carePro.getCoupenProducts(
                                            //       firstRegion);
                                            //   carePro.fetchRoutes(
                                            //       context, firstRegion);
                                            //
                                            //   await carePro
                                            //       .getBuldingNameByLocationCCForNew(
                                            //           firstRegion, '', '',
                                            //           filterByRoute: false);
                                            //
                                            //   carePro
                                            //       .fetchFiveGallonBottlePrice(
                                            //           firstRegion);
                                            //   carePro.getCoupenProducts(
                                            //       firstRegion);
                                            // }
                                            //
                                            // // Reset and fetch general data
                                            // mobPro.clearAll();
                                            // carePro.fetchAllProducts();
                                            // carePro.fetchCoupons();
                                            // carePro.changeTab(0);
                                            // carePro.cleardata();
                                            // carePro.jobrollSelectionFalse();
                                            // carePro.fetchBottlePriceCalculation(
                                            //     "0");
                                            // carePro
                                            //     .fetchJobRolesForNewConnection();
                                            //
                                            // adminPro.getSuppliers();
                                            // mobPro.setIsPrimaryWhatsapp(false);

                                            if (context.mounted) {
                                              callNext(
                                                  const AddNewCustomerScreen(),
                                                  context);
                                            }
                                          },
                                          child: Container(
                                            width: width / 6.8,
                                            height: height / 16,
                                            decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.5),
                                                    spreadRadius: -4,
                                                    blurRadius: 13,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ]),
                                            // color: whiteFFFF,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/web/icons/NewCustomer.png",
                                                  scale: 5.5,
                                                ),
                                                sizedBoxWT5,
                                                Text_Widget(
                                                  text: "Add Customer",
                                                  fontSize: font14,
                                                  fontweight: wt700,
                                                  color: black0000,
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        InkWell(
                                          onTap: () async {
                                            // print("calledsdfw2222");

                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .resetPendingFilters();
                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .fetchActivityRegions();
                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .initializeTabOptions(
                                                    context, 'home');
                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .fetchCountOfTotalAgreements(
                                                    "ALL", 'home', context);
                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .fetchInitalPendingTasks(
                                                    "ALL", 'home', context);
                                            context
                                                .read<
                                                    ServiceAgreementProvider>()
                                                .isAgreementFilterBool = false;

                                            callNext(
                                                const ServiceAgremenScreen(
                                                  fromWhere: 'home',
                                                ),
                                                context);
                                          },
                                          child: Container(
                                            width: width / 6.8,
                                            height: height / 16,
                                            decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.5),
                                                    spreadRadius: -4,
                                                    blurRadius: 13,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ]),
                                            // color: whiteFFFF,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/icons/agreement.png",
                                                  scale: 5.5,
                                                ),
                                                sizedBoxWT5,
                                                Text_Widget(
                                                  text: "Agreements",
                                                  fontSize: font14,
                                                  fontweight: wt700,
                                                  color: black0000,
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                  sizedBoxWT10,
                                  sizedBoxWT10,

                                  InkWell(
                                    onTap: () {
                                      callNext(
                                          CallLoggs(
                                            fromWhere: 'home',
                                          ),
                                          context);
                                    },
                                    child: Container(
                                      width: width / 6.8,
                                      height: height / 16,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: -4,
                                              blurRadius: 13,
                                              offset: const Offset(0, 5),
                                            ),
                                          ]),
                                      // color: whiteFFFF,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/web/icons/call_log.png",
                                            scale: 5.5,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Call Logs",
                                            fontSize: font14,
                                            fontweight: wt700,
                                            color: black0000,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT25,
                            ],
                          )),
                      const SizedBox(
                        height: 67,
                      ),
                      Container(
                        // color: Colors.red,
                        height:
                            220, // Fixed height for 2 rows with smaller items
                        child: GridView.count(
                          crossAxisCount: 5, // 5 items per row
                          crossAxisSpacing:
                              20, // Spacing between items horizontally
                          mainAxisSpacing:
                              10, // Reduced spacing between items vertically
                          childAspectRatio: 5,
                          shrinkWrap:
                              true, // Ensure the GridView takes only the space it needs
                          physics:
                              const NeverScrollableScrollPhysics(), // Disable scrolling if you want it to fit within a parent
                          children: () {
                            final rawSearches = context
                                .watch<CustomerCareWebMainProvider>()
                                .recentSearches;

                            bool hasValidCode(CustomerSearch c) {
                              final code = c.customerCode?.trim();
                              if (code != null &&
                                  code.isNotEmpty &&
                                  !code.toUpperCase().startsWith('CCE')) {
                                return true;
                              }
                              final id = c.custId.trim();
                              if (id.isNotEmpty &&
                                  !id.toUpperCase().startsWith('CCE') &&
                                  id.length <= 10) {
                                return true;
                              }
                              return false;
                            }

                            String getValidCode(CustomerSearch c) {
                              final code = c.customerCode?.trim();
                              if (code != null &&
                                  code.isNotEmpty &&
                                  !code.toUpperCase().startsWith('CCE')) {
                                return code;
                              }
                              final id = c.custId.trim();
                              if (id.isNotEmpty &&
                                  !id.toUpperCase().startsWith('CCE') &&
                                  id.length <= 10) {
                                return id;
                              }
                              return '';
                            }

                            String normalizeName(String name) =>
                                name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

                            CustomerSearch mergeEntries(
                                CustomerSearch primary, CustomerSearch secondary) {
                              return CustomerSearch(
                                primary.custId.isNotEmpty ? primary.custId : secondary.custId,
                                primary.customerName.trim().isNotEmpty
                                    ? primary.customerName
                                    : secondary.customerName,
                                primary.customerPhone.trim().isNotEmpty
                                    ? primary.customerPhone
                                    : secondary.customerPhone,
                                primary.customerRegion.trim().isNotEmpty
                                    ? primary.customerRegion
                                    : secondary.customerRegion,
                                primary.customerLocation.trim().isNotEmpty
                                    ? primary.customerLocation
                                    : secondary.customerLocation,
                                primary.buildingName.trim().isNotEmpty
                                    ? primary.buildingName
                                    : secondary.buildingName,
                                primary.buildingNumber.trim().isNotEmpty
                                    ? primary.buildingNumber
                                    : secondary.buildingNumber,
                                primary.routeNumber.trim().isNotEmpty
                                    ? primary.routeNumber
                                    : secondary.routeNumber,
                                primary.floorNumber.trim().isNotEmpty
                                    ? primary.floorNumber
                                    : secondary.floorNumber,
                                primary.roomNumber.trim().isNotEmpty
                                    ? primary.roomNumber
                                    : secondary.roomNumber,
                                primary.deliveryDay.isNotEmpty
                                    ? primary.deliveryDay
                                    : secondary.deliveryDay,
                                (primary.customerCode != null &&
                                        primary.customerCode!.trim().isNotEmpty)
                                    ? primary.customerCode
                                    : secondary.customerCode,
                              );
                            }

                            final List<MapEntry<int, CustomerSearch>> uniqueEntries =
                                [];
                            for (int i = 0; i < rawSearches.length; i++) {
                              final entry = rawSearches[i];
                              int existingIdx = uniqueEntries.indexWhere((u) {
                                final existing = u.value;

                                // 1. Match by customer code
                                final codeA = getValidCode(entry);
                                final codeB = getValidCode(existing);
                                if (codeA.isNotEmpty &&
                                    codeB.isNotEmpty &&
                                    codeA.toUpperCase() == codeB.toUpperCase()) {
                                  return true;
                                }

                                // 2. Match by normalized phone
                                final phoneA =
                                    entry.customerPhone.replaceAll(RegExp(r'\D'), '');
                                final phoneB =
                                    existing.customerPhone.replaceAll(RegExp(r'\D'), '');
                                if (phoneA.isNotEmpty && phoneB.isNotEmpty) {
                                  if (phoneA == phoneB ||
                                      (phoneA.length >= 7 && phoneB.endsWith(phoneA)) ||
                                      (phoneB.length >= 7 && phoneA.endsWith(phoneB))) {
                                    return true;
                                  }
                                }

                                // 3. Match by custId
                                if (entry.custId.trim().isNotEmpty &&
                                    existing.custId.trim().isNotEmpty &&
                                    entry.custId.trim() == existing.custId.trim()) {
                                  return true;
                                }

                                // 4. Match if same name
                                final nameA = normalizeName(entry.customerName);
                                final nameB = normalizeName(existing.customerName);
                                if (nameA.isNotEmpty && nameA != '-' && nameA == nameB) {
                                  return true;
                                }

                                return false;
                              });

                              if (existingIdx == -1) {
                                uniqueEntries.add(MapEntry(i, entry));
                              } else {
                                final existing = uniqueEntries[existingIdx].value;
                                final existingHasCode = hasValidCode(existing);
                                final currentHasCode = hasValidCode(entry);

                                if (!existingHasCode && currentHasCode) {
                                  // Entry has customer code: replace non-code entry, merge details
                                  uniqueEntries[existingIdx] =
                                      MapEntry(i, mergeEntries(entry, existing));
                                } else if (existingHasCode && !currentHasCode) {
                                  // Existing already has customer code: keep existing, merge details
                                  uniqueEntries[existingIdx] = MapEntry(
                                      uniqueEntries[existingIdx].key,
                                      mergeEntries(existing, entry));
                                } else {
                                  // Both have code or neither has code: keep existing, merge details
                                  uniqueEntries[existingIdx] = MapEntry(
                                      uniqueEntries[existingIdx].key,
                                      mergeEntries(existing, entry));
                                }
                              }
                            }

                            return uniqueEntries.take(10).map((mapEntry) {
                              int originalIndex = mapEntry.key;
                              CustomerSearch customer = mapEntry.value;
                              final validCode = getValidCode(customer);

                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: InkWell(
                                  onTap: () async {
                                    handleSearch(
                                        context,
                                        validCode.isNotEmpty
                                            ? validCode
                                            : (customer.customerPhone.trim().isNotEmpty
                                                ? customer.customerPhone.trim()
                                                : customer.custId),
                                        context
                                            .read<CustomerCareWebMainProvider>(),
                                        context.read<ActivityLogsProvider>(),
                                        context.read<CustomerDetailsProvider>(),
                                        context.read<SalesExecutiveProvider>());
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal:
                                            10), // Adjust padding if needed
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: width /
                                              4.6, // Adjust width to fit 5 items
                                          height: height /
                                              10, // Even smaller height for each item
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                    Colors.grey.withOpacity(0.5),
                                                spreadRadius: -4,
                                                blurRadius: 13,
                                                offset: const Offset(0, 5),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              const Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: CircleAvatar(
                                                  backgroundColor: blue3F9D,
                                                  radius: 15,
                                                  child: Icon(
                                                    Icons.person_2_outlined,
                                                    color: whiteFFFF,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT5,
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.only(
                                                      right: 35),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Text_Widget(
                                                        text: validCode.isNotEmpty
                                                            ? validCode
                                                            : (customer.customerPhone.trim().isNotEmpty
                                                                ? customer.customerPhone
                                                                : customer.custId),
                                                        fontSize: font10,
                                                        fontweight: wt500,
                                                        color: blue3F9D,
                                                      ),
                                                      Text_Widget(
                                                        text:
                                                            "${customer.customerName}, ${customer.customerRegion}, ${customer.customerLocation}",
                                                        fontSize: font12,
                                                        fontweight: wt500,
                                                        color: blue3F9D,
                                                        textOverflow:
                                                            TextOverflow.ellipsis,
                                                        maxLine: 1,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Positioned(
                                          right: 8,
                                          top: 8,
                                          child: GestureDetector(
                                            onTap: () {
                                              context
                                                  .read<
                                                      CustomerCareWebMainProvider>()
                                                  .removeRecentSearch(originalIndex);
                                            },
                                            child: const Icon(
                                              Icons.cancel,
                                              color: blue8ED0,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList();
                          }(),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> handleSearch(
  BuildContext context,
  String searchText,
  CustomerCareWebMainProvider carePro,
  ActivityLogsProvider activityLogPro,
  CustomerDetailsProvider customerPro,
  SalesExecutiveProvider salesProvider,
) async {
  print("handleSearch called with input: $searchText");
  if (searchText.isNotEmpty) {
    print("Starting search process");
    carePro.tempCustomerMessageController.clear();
    carePro.messageSavedBool = false;
    carePro.messageController.clear();
    carePro.notifyListeners();

    try {
      final collectionName =
          searchText.toUpperCase().startsWith("EN") ? "ENQUIRIES" : "CUSTOMERS";
      var customers = await carePro.fetchCustomerDetailsNewStructure(
        searchText,
        context,
        collectionName: collectionName,
      );
      print(customers);
      print("Customers fetched: $customers");
      if (customers != null && customers.isNotEmpty) {
        String? customerStatus = (customers.first['CUSTOMER_STATUS'] ??
                    customers.first['ENQUIRY_STATUS'])
                ?.toString() ??
            '-';
        String? region = customers.first['REGION']?.toString() ?? '-';
        String? cusID =
            (customers.first['CUSTOMER_ID'] ?? customers.first['ENQUIRY_ID'])
                    ?.toString() ??
                '-';
        String? routeID = (customers.first['ROUTE_ID'] != null &&
                customers.first['ROUTE_ID'].toString().isNotEmpty)
            ? customers.first['ROUTE_ID'].toString()
            : customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? customerPrice =
            customers.first['CUSTOMER_PRICE']?.toString() ?? '-';

        // String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '0';
        int? customerDsrBottles = customers.first['DSR_BOTTLES'] ?? 0;
        // String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';

        await carePro.setCustomerID(
          customerStatus,
          cusID,
          context,
          region.isNotEmpty ? region : '-', // Simplified ternary
          routeID.isNotEmpty ? routeID : '-', // Simplified ternary
          routNumber.isNotEmpty ? routNumber : '-', // Simplified ternary
          customerPrice.isNotEmpty ? customerPrice : '0', // Simplified ternary
          (customerDsrBottles != null ? customerDsrBottles ?? 0 : 0),
        );

        print("Customer ID set: ${activityLogPro.selectedCustomerID}");
        print("Customer ID set: ${activityLogPro.selectedCustomerRouteId}");
        // carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.fetchLast3ConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.fetchAllConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.getGreetingMessage();
        carePro.getAllProducts(region, customerPrice);
        // carePro.getCoupenProducts(region);

        activityLogPro.applyInitalActivityLogs("");
        activityLogPro
            .fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
        activityLogPro.getUserName();
        final regionName = carePro.regionList.isNotEmpty
            ? carePro.regionList[0].regionName
            : region;
        salesProvider.fetchPetBottlesAndAccessories(regionName);
        salesProvider
            .weeklyAverageConsumption(activityLogPro.selectedCustomerID);

        await customerPro
            .loadInHandProductData(activityLogPro.selectedCustomerID);
        print("Navigating to ExistingCustomer_Details");
        print(activityLogPro.selectedCustomerRegion);

        callNext(
          ExistingCustomer_Details(
            customer: activityLogPro.selectedCustomerID,
            region: activityLogPro.selectedCustomerRegion,
            customers: customers,
            from: "Customer Care",
          ),
          context,
        );
      } else {
        print("No customers found or fetch failed");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text('No customers found for the provided data.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (error) {
      print("Error in handleSearch for home: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Error: $error'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  } else {
    print("Search input is empty");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text('Please enter a valid phone number or customer ID.'),
        duration: Duration(seconds: 3),
      ),
    );
  }
  // Re-request focus after search
}

class PulsingUpdateBadge extends StatefulWidget {
  final String currentVersion;
  final String latestVersion;
  const PulsingUpdateBadge({
    super.key,
    required this.currentVersion,
    required this.latestVersion,
  });

  @override
  State<PulsingUpdateBadge> createState() => _PulsingUpdateBadgeState();
}

class _PulsingUpdateBadgeState extends State<PulsingUpdateBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.only(top: 4),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.12 * _animation.value),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.red.withOpacity(0.6 * _animation.value),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.red.withOpacity(0.15 * _animation.value),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text_Widget(
                text:
                    "Version: ${widget.currentVersion}\n(Please Refresh to ${widget.latestVersion}!)",
                fontSize: font9,
                fontweight: wt700,
                color: Colors.red[700],
              ),
            ],
          ),
        );
      },
    );
  }
}
