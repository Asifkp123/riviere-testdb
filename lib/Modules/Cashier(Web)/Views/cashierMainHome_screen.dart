import 'package:flutter/foundation.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/regionSalesReport.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/searchSelectField.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care (Web)/Controllers/authProviderForCustomerCare.dart';
import '../../General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../Controllers/authProviderForCashier.dart';
import '../Controllers/casher_controller.dart';
import '../Controllers/cashierSettlementProvider.dart';
import '../Controllers/cashier_profile_provider.dart';
import '../models/searchRoute_Model.dart';
import 'CashierCouponStockPage.dart';
import 'LoginScreen/loginScreenForCashier.dart';
import 'cashier_homescreen.dart';
import 'cashier_settlementreport.dart';
import 'credit_settlement_screen.dart';
// import 'invalidCouponLogsScreen.dart';
import 'profile/cashier_profile_screen.dart';
import 'notifications.dart';

const String localCashierVersion = "14";

class CashierMainHomeScreen extends StatelessWidget {
  String userName, userId, userPhone, regionId, regionName, routeNumber;
  CashierMainHomeScreen({
    super.key,
    required this.userName,
    required this.userId,
    required this.userPhone,
    required this.regionId,
    required this.regionName,
    required this.routeNumber,
  });

  Widget _buildSidebarImage(String imageStr) {
    if (imageStr.isNotEmpty) {
      String finalUrl = imageStr;
      if (kIsWeb && finalUrl.startsWith('http') && !finalUrl.contains('cors-anywhere')) {
        finalUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$finalUrl';
      }
      return SizedBox(
        width: 35,
        height: 35,
        child: ClipOval(
          child: Image.network(
            finalUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Image.asset(
              "assets/web/icons/prof.png",
              scale: 5,
            ),
          ),
        ),
      );
    }
    return Image.asset(
      "assets/web/icons/prof.png",
      scale: 5,
    );
  }

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    HeadCashierDashboardScreenProvider headProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context);
    HeadCashierMainProvider value =
        Provider.of<HeadCashierMainProvider>(context);
    ServiceAgreementProviderGM dateProvider =
        Provider.of<ServiceAgreementProviderGM>(context, listen: false);
    return ChangeNotifierProvider<CashierProfileProvider>(
      create: (context) => CashierProfileProvider()
        ..fetchProfile(
          context: context,
          userPhone: userPhone,
          userId: userId,
          userName: userName,
        ),
      child: Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/web/images/webbg.png"), fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: whiteFFFF,
          actions: [
            Row(
              children: [
                FutureBuilder<DataSnapshot>(
                  future: FirebaseDatabase.instance
                      .ref()
                      .child("0")
                      .child("CASHIER_VERSION")
                      .get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.hasData &&
                        snapshot.data!.value != null) {
                      final serverVersion = snapshot.data!.value.toString();

                      if (serverVersion != localCashierVersion) {
                        return PulsingUpdateBadge(
                          currentVersion: localCashierVersion,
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
                        text: "Version: $localCashierVersion",
                        fontSize: font9,
                        fontweight: wt700,
                        color: blue3F9D,
                      ),
                    );
                  },
                ),
                sizedBoxWT10,
                Consumer<CashierProvider>(builder: (context4, value4, child) {
                  return Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          value4.markNotificationsAsRead();
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NotificationScreen_Cash(),
                              ));
                        },
                        child: const Icon(
                          Icons.notifications_outlined,
                          size: 32,
                          color: blue3F9D,
                        ),
                      ),
                      Consumer<CashierProvider>(
                        builder: (context1, value, child) {
                          if (value.unreadCount > 0) {
                            return Positioned(
                              right: 0,
                              top: 0,
                              child: CircleAvatar(
                                radius: 7,
                                backgroundColor: red3B30,
                                child: Center(
                                  child: Text_Widget(
                                    text: value.unreadCount.toString(),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ],
                  );
                }),
                sizedBoxWT20,
                Consumer<CashierProfileProvider>(
                  builder: (context, profileProvider, child) {
                    final profile = profileProvider.profileModel;
                    final displayName = (profile != null && profile.displayName.isNotEmpty)
                        ? profile.displayName
                        : (profile?.fullName.isNotEmpty == true
                            ? profile!.fullName
                            : userName);
                   
                    final designation = (profile != null && profile.designation.isNotEmpty)
                        ? profile.designation
                        : '';
                    final imageStr = profile?.imageStr ?? '';

                    return InkWell(
                      onTap: () {
                        callNext(
                          CashierProfileScreen(
                            userName: userName,
                            userPhone: userPhone,
                            userId: userId,
                          ),
                          context,
                        );
                      },
                      child: Container(
                        child: Row(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  displayName,
                                  style: GoogleFonts.poppins(
                                    color: blue2C3F,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  designation,
                                  style: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: _buildSidebarImage(imageStr),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Consumer<CashierProvider>(builder: (context58, val, child) {
              return Column(
                children: [
                  Container(
                    height: 60,
                    width: width,
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(30),
                          bottomLeft: Radius.circular(30),
                        ),
                        image: DecorationImage(
                            image: AssetImage("assets/web/images/bluebg.png"),
                            fit: BoxFit.cover)),
                    child: Center(
                      child: Text(
                        "Like water, great support should be clear, essential, and reach everyone who needs it.",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height / 15,
                  ),
                  Image.asset(
                    "assets/images/imagesplash.png",
                    scale: 6,
                  ),
                  SizedBox(
                    height: height / 18,
                  ),
                  SearchSelectWidget(
                    regionId: regionId,
                    userId: userId,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Consumer<CashierSettlementProvider>(
                          builder: (context, value10, child) {
                        return InkWell(
                          onTap: () {
                            value10.setDefaultTodayDate();
                            value10.resetAndFetchPendingTaskProvider(
                                from: 'cashier');
                            callNext(CashierSettlementReport(), context);
                          },
                          child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9),
                                  image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/web/images/settlebg.png"),
                                      fit: BoxFit.cover)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.list_alt,
                                    color: whiteFFFF,
                                    size: 20,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    "Settlement Report",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: whiteFFFF,
                                    ),
                                  ),
                                ],
                              )),
                        );
                      }),
                      const SizedBox(
                        width: 40,
                      ),
                      Material(
                        color: Colors
                            .transparent, // so your background image remains visible
                        child: InkWell(
                          borderRadius: BorderRadius.circular(9),
                          onTap: () {
                            CashierProvider cashierProvider =
                                Provider.of<CashierProvider>(context,
                                    listen: false);
                            // cashierProvider.filterStartDate = null;
                            // cashierProvider.filterEndDate = null;


                            cashierProvider.setDefaultTodayDateCredit();
                            cashierProvider.clearFiltersForCredit();
                            cashierProvider.getCreditSettlementReport(regionId);
                            callNext(
                              CreditSettlementScreen(
                                  regionid: regionId, fromWhere: 'HOME'),
                              context,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              image: const DecorationImage(
                                image: AssetImage("assets/web/images/settlebg.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.credit_card,
                                  color: whiteFFFF,
                                  size: 20,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "Credit Settlement",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 40,
                      ),
                      Consumer2<HeadCashierDashboardScreenProvider,
                              CashierProvider>(
                          builder: (contextd, val, cashierPro, childd) {
                        return value.isFetchingSalesReport
                            ? const Center(
                                child: SizedBox(
                                    width: 80,
                                    height: 90,
                                    child: Center(
                                        child: CircularProgressIndicator(
                                      color: Colors.blue,
                                    ))))
                            : InkWell(
                                onTap: () async {
                                  await value.setSelectedRoute(null);
                                  await headProvider
                                      .clearDateAndSetTodayForRegionReport();
                                  // DateTime firstDate = DateTime(
                                  //   dateProvider.selectedDate.year,
                                  //   dateProvider.selectedDate.month,
                                  //   dateProvider.selectedDate.day,
                                  // );
                                  // DateTime endDate = DateTime(
                                  //   dateProvider.selectedDate.year,
                                  //   dateProvider.selectedDate.month,
                                  //   dateProvider.selectedDate.day,
                                  //   23, 59, 59, 999,
                                  // );
                                  DateTime day =
                                      cashierPro.selectedCashierDateTime;
                                  headProvider
                                      .fetchHeadCashierRoutesByRegionForCash(
                                          regionName);
                                  headProvider
                                      .fetchExecutiveDetailsByRegionForCash(
                                          regionName);
                                  value.fetchRoutesByRegion(regionId);
                                  headProvider
                                      .fetchSettlementCountForDateForCash(
                                          headProvider
                                              .startDateForRegionSalesReport!,
                                          headProvider
                                              .endDateForRegionSalesReport!,
                                          regionId,
                                          '');
                                  value.fetchCouponSalesForHeadCashier(
                                      regionId,
                                      headProvider
                                          .startDateForRegionSalesReport!,
                                      headProvider.endDateForRegionSalesReport!,
                                      null);
                                  await value
                                      .fetchSeOrRouteSalesReportForCashier(
                                          regionId,
                                          headProvider
                                              .startDateForRegionSalesReport!,
                                          headProvider
                                              .endDateForRegionSalesReport!,
                                          null);
                                  await cashierPro
                                      .fetchSettlementDetailsForRegion(
                                    userId,
                                    headProvider.startDateForRegionSalesReport!,
                                    headProvider.endDateForRegionSalesReport!,
                                  );
                                  await cashierPro
                                      .fetchSalesExecutive(regionId);
                                  print(userId);
                                  print("dssssssssssssssssssssfsdf");
                                  callNext(
                                      RegionsalesReport(
                                        adminRegionId: regionId,
                                        routeNumber: routeNumber,
                                        regionName: regionName,
                                        cashierId: userId,
                                      ),
                                      context);
                                },
                                child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        image: const DecorationImage(
                                            image: AssetImage(
                                                "assets/web/images/settlebg.png"),
                                            fit: BoxFit.cover)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.credit_card,
                                          color: whiteFFFF,
                                          size: 20,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          "Region Sales Reports",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                            color: whiteFFFF,
                                          ),
                                        ),
                                      ],
                                    )),
                              );
                      }),
                      SizedBox(
                        width: 40,
                      ),
                      Consumer2<HeadCashierDashboardScreenProvider,
                          CashierProvider>(
                        builder: (contextd, val, cashierPro, childd) {
                          return InkWell(
                            onTap: () async {
                              cashierPro.startCouponsDate = DateTime.now();
                              cashierPro.endCouponsDate = DateTime.now();

                              await cashierPro.getCashierPendingCoupons(userId);

                              callNext(
                                CashierCouponStockPage(
                                  staffId: userId,
                                  regionId: regionId,
                                ),
                                context,
                              );
                            },
                            child: Stack(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/web/images/settlebg.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/web/couponcolorimage.png',
                                        height: 20,
                                        width: 20,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        "Coupons",
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (cashierPro.isLoadingCouponPending)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        color: Colors.black.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                      /*
                      const SizedBox(width: 40),
                      InkWell(
                        onTap: () {
                          callNext(
                            InvalidCouponLogsScreen(
                              initialRegionName: regionName,
                              initialRegionId: regionId,
                            ),
                            context,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            image: const DecorationImage(
                              image: AssetImage(
                                  "assets/web/images/settlebg.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.warning_amber_rounded,
                                color: whiteFFFF,
                                size: 20,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "Invalid Coupon Logs",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: whiteFFFF,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      */
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Consumer<CashierProvider>(
                        builder: (context, cashierPro, child) {
                          return InkWell(
                            onTap: cashierPro.isFetchingStaff ||
                                    cashierPro.isFetchingCoupons
                                ? null
                                : () async {
                                    if (userId != null && regionId != null) {
                                      cashierPro.selectedStaff = null;
                                      await cashierPro.fetchAllStaff(regionId);
                                      await cashierPro.fetchCoupons(userId);

                                      callNext(
                                        CashierCouponTransferPage(
                                          regionId: regionId,
                                          cashierId: userId,
                                        ),
                                        context,
                                      );
                                    }
                                  },
                            child: Stack(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/web/images/settlebg.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.swap_horiz,
                                        color: whiteFFFF,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        "Coupon Transfer",
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Loading overlay
                                if (cashierPro.isFetchingStaff ||
                                    cashierPro.isFetchingCoupons)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        color: Colors.black.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height / 8,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Consumer<CashierProvider>(
                        builder: (context32, cashierPro, child) {
                      print('F REOFERJKERF ');

                      return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 5,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 20,
                            mainAxisExtent: 70,
                            childAspectRatio: 5,
                          ),
                          itemCount: cashierPro.cashierSearchedTabList.length,
                          itemBuilder: (BuildContext context69, int index) {
                            var item = cashierPro.cashierSearchedTabList[index];

                            return Stack(
                              clipBehavior: Clip.none,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    print("clikedd//////////////////");
                                    DateTime day = DateTime.now();
                                    DateTime firstDate =
                                        DateTime(day.year, day.month, day.day);
                                    DateTime endDate = DateTime(day.year,
                                        day.month, day.day, 23, 59, 59, 999);
                                    cashierPro.clearHomeSearchCt();
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (_) => const Center(
                                          child: CircularProgressIndicator()),
                                    );
                                    try {
                                      cashierPro.notifySelectedSearchTab(index);
                                      cashierPro.checkSettlementStatus(
                                          item.staffId, firstDate, endDate);
                                      if (item.queryCategory != "ROUTE") {
                                        cashierPro.clearSettlementControllers();
                                        cashierPro.selectCashierDate(day);
                                        await cashierPro
                                            .fetchSeOrRouteSalesReport(
                                                item.staffId,
                                                firstDate,
                                                endDate,
                                                isSalesmenRequired: false);
                                        cashierPro.setSearchFocused(false);
                                        FocusScope.of(context).unfocus();

                                        cashierPro
                                            .fetchCreditAmount(item.staffId);

                                        await cashierPro
                                            .fetchStoreStatusForCashier(
                                          item.regionId,
                                          '',
                                          item.staffId,
                                          'SALES_EXECUTIVE',
                                          firstDate,
                                          endDate,
                                        );
                                        Navigator.of(context).pop();
                                        cashierPro.setSearchStaffDetails(
                                            item.staffJobRole,
                                            item.staffName,
                                            item.staffId,
                                            item.staffPhone,
                                            'SALES_EXECUTIVE',
                                            item.routeNumber,
                                            item.creditLimit);
                                        SearchRouteAndSEModel searchModel =
                                            SearchRouteAndSEModel(
                                                item.staffId,
                                                item.staffName,
                                                item.staffId,
                                                item.staffPhone,
                                                item.creditLimit,
                                                item.routeNumber,
                                                item.region,
                                                item.regionId,
                                                item.queryCategory,
                                                item.staffJobRole);
                                        cashierPro.clearRouteBool();

                                        callNext(
                                          CashierHomeScreen(
                                            docId: item.staffId,
                                            fromWhere: 'SALES_EXECUTIVE',
                                            regionId: item.regionId,
                                            routeNumber: item.routeNumber.first,
                                            // searchedModel: item,
                                            searchedModel: searchModel,
                                            queryId: item.queryId,
                                            cashierId: userId,
                                            staffName: item.staffName,
                                            routeList:
                                                item.routeNumber.join(','),
                                            staffJobRole: item.staffJobRole,
                                          ),
                                          context,
                                        );
                                      } else {
                                        print('F REOFERJKERF ');
                                        String selectedRoute = cashierPro
                                                .selectedRouteNumber.isNotEmpty
                                            ? cashierPro.selectedRouteNumber
                                            : item.routeNumber.first;
                                        await cashierPro
                                            .checkSalesmanExistOrNotInRoute(
                                                item.regionId, selectedRoute);
                                        if (cashierPro
                                            .searchedSalesMansList.isNotEmpty) {
                                          cashierPro
                                              .clearSettlementControllers();
                                          final firstDoc = cashierPro
                                              .searchedSalesMansList
                                              .first
                                              .docId;
                                          await cashierPro
                                              .fetchSeOrRouteSalesReport(
                                                  firstDoc, firstDate, endDate,
                                                  isSalesmenRequired: true);
                                          cashierPro.fetchCreditAmount(
                                              cashierPro.searchedSalesMansList
                                                  .first.staffName);
                                          cashierPro.checkSettlementStatus(
                                              cashierPro.searchedSalesMansList
                                                  .first.staffName,
                                              firstDate,
                                              endDate);
                                          cashierPro.setSearchFocused(false);
                                          cashierPro.setSalesmanSelection();
                                          FocusScope.of(context).unfocus();
                                          await cashierPro
                                              .fetchStoreStatusForCashier(
                                            item.regionId,
                                            item.routeNumber.first,
                                            item.staffId,
                                            'ROUTE',
                                            firstDate,
                                            endDate,
                                          );

                                          cashierPro.setSearchStaffDetails(
                                              cashierPro.searchedSalesMansList
                                                  .first.staffJobRole,
                                              cashierPro.searchedSalesMansList
                                                  .first.staffName,
                                              cashierPro.searchedSalesMansList
                                                  .first.staffId,
                                              cashierPro.searchedSalesMansList
                                                  .first.staffPhone,
                                              "ROUTE",
                                              item.routeNumber,
                                              cashierPro.searchedSalesMansList
                                                  .first.creditLimit);
                                          Navigator.of(context).pop();

                                          SearchRouteAndSEModel searchModel =
                                              SearchRouteAndSEModel(
                                                  item.staffId,
                                                  item.staffName,
                                                  item.staffId,
                                                  item.staffPhone,
                                                  item.creditLimit,
                                                  item.routeNumber,
                                                  item.region,
                                                  item.regionId,
                                                  item.queryCategory,
                                                  item.staffJobRole);
                                          cashierPro.clearRouteBool();
                                          callNext(
                                            CashierHomeScreen(
                                              docId: firstDoc,
                                              fromWhere: 'ROUTE',
                                              regionId: item.regionId,
                                              routeNumber: selectedRoute,
                                              searchedModel: searchModel,
                                              queryId: item.queryId,
                                              cashierId: userId,
                                              staffName: item.staffName,
                                              routeList:
                                                  item.routeNumber.join(','),
                                              staffJobRole: item.staffJobRole,
                                              isSalesmenRequired: true,
                                            ),
                                            context,
                                          );
                                          // if(item.queryCategory == "ROUTE"){
                                          //   cashierPro.setDriverSelected(true);
                                          // }
                                        } else {
                                          Navigator.of(context)
                                              .pop(); // Close if no results
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    'No salesman found for this route.')),
                                          );
                                        }
                                      }
                                    } catch (e) {
                                      Navigator.of(context)
                                          .pop(); // Ensure dialog is closed on error
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(content: Text('Error: $e')),
                                      );
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    decoration: BoxDecoration(
                                      color: blueDBF3,
                                      boxShadow: [
                                        // First shadow
                                        BoxShadow(
                                          offset: const Offset(0,
                                              4), // X offset: var(--sds-size-depth-0), Y offset: var(--sds-size-depth-100)
                                          blurRadius:
                                              4, // Blur radius: var(--sds-size-depth-100)
                                          spreadRadius:
                                              -1, // Spread radius: var(--sds-size-depth-negative-100)
                                          color: Colors.black.withOpacity(
                                              0.1), // Color: var(--sds-color-black-100)
                                        ),
                                        // Second shadow
                                        BoxShadow(
                                          offset: const Offset(0,
                                              8), // X offset: var(--sds-size-depth-0), Y offset: var(--sds-size-depth-400)
                                          blurRadius:
                                              8, // Blur radius: var(--sds-size-depth-400)
                                          spreadRadius:
                                              -2, // Spread radius: var(--sds-size-depth-negative-200)
                                          color: Colors.black.withOpacity(
                                              0.2), // Color: var(--sds-color-black-200)
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      // mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Column(
                                          // mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Route : ${item.routeNumber.join(", ")}",
                                              // val.items[index]['route']!,
                                              style: TextStyle(
                                                  fontSize: width / 100,
                                                  fontWeight: FontWeight.w600,
                                                  color: black1111),
                                            ),
                                            SizedBox(
                                              width: width * .16,
                                              child: Text(
                                                item.staffJobRole ==
                                                        "Sales Executive"
                                                    ? item.staffName
                                                    : "${item.staffJobRole}: ${item.staffNameList.join(", ")}",
                                                maxLines: 2,
                                                style: TextStyle(
                                                    fontSize: width / 110,
                                                    fontWeight: FontWeight.w400,
                                                    color: black2129),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: -6,
                                  top: -6,
                                  child: GestureDetector(
                                    onTap: () {
                                      val.clearSearchTabInHome(
                                          item.queryId, userId);
                                    },
                                    child: const Icon(
                                      Icons.cancel,
                                      color: blue8ED0,
                                    ),
                                  ),
                                ),
                              ],
                            );
                            // SizedBox(
                            //   height: height / 8,
                            //   child: ListView.builder(
                            //       itemCount: 3,
                            //       scrollDirection: Axis.horizontal,
                            //       shrinkWrap: true,
                            //       physics: const NeverScrollableScrollPhysics(),
                            //       itemBuilder: (BuildContext context, int index) {
                            //         return Stack(
                            //           children: [
                            //             Container(
                            //               padding: EdgeInsets.only(right: 20, top: 20),
                            //               child: Container(
                            //                 width: 350,
                            //                 height: 80,
                            //                 decoration: BoxDecoration(
                            //                   image: DecorationImage(
                            //                       image: AssetImage(
                            //                           "assets/web/images/waterbg.png"),
                            //                       fit: BoxFit.fill),
                            //                   borderRadius: BorderRadius.circular(8),
                            //                 ),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment: MainAxisAlignment.center,
                            //                   children: [
                            //                     Column(
                            //                       mainAxisAlignment:
                            //                           MainAxisAlignment.center,
                            //                       crossAxisAlignment:
                            //                           CrossAxisAlignment.start,
                            //                       children: [
                            //                         Text_Widget(
                            //                           text: "Root No :105 A",
                            //                           fontSize: 14,
                            //                           fontweight: wt500,
                            //                           color: black1111,
                            //                         ),
                            //                         Text_Widget(
                            //                           text:
                            //                               "Salesman :Sainul Abid,Muhammed Naushad",
                            //                           fontSize:12,
                            //                           fontweight: wt400,
                            //                           color: black2129,
                            //                         ),
                            //                       ],
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //             Positioned(
                            //                 right: 12,
                            //                 top: 13,
                            //                 child: Icon(
                            //                   Icons.cancel,
                            //                   color: blue8ED0,
                            //                 )),
                            //           ],
                            //         );
                            //       }),
                            // ),;
                          });
                    }),
                  )
                ],
              );
            }),
          ),
        ),
      ),
    ),
  );
  }
}

void showProfileDialog2(BuildContext context, String name, String phone) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Stack(
        children: [
          Container(
            width: 300,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Text_Widget(
                  text: name,
                  fontSize: 20,
                  fontweight: wt600,
                  color: black3333,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text_Widget(
                  text: phone,
                  fontSize: 16,
                  color: grey6666,
                  fontweight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                SecondaryButton_Widget(
                  text: "Logout",
                  onPressed: () async {
                    AuthProviderForCustomerCare log =
                        Provider.of<AuthProviderForCustomerCare>(context,
                            listen: false);
                    AuthProviderForCashier authCashier =
                        Provider.of<AuthProviderForCashier>(context,
                            listen: false);
                    authCashier.stopLoading();
                    authCashier.mobileController.clear();
                    authCashier.otpController.clear();
                    authCashier.notifyOtpSendValue(false);
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.clear();

                    log.usernameController.clear();
                    log.passwordController.clear();

                    // Navigate back to login screen
                    pushAndRemoveUntil(const LoginScreenForCashier(), context);
                  },
                  borderColor: whiteFFFF,
                  textColor: red3B30,
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.black87),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    ),
  );
}
