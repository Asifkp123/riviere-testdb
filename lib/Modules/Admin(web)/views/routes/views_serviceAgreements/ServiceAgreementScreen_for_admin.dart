import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/cancellServiceAgreement_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/extraServiceAgriment_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/returnServiceAgreement_for_admin.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import 'lostServiceAgreement_for_admin.dart';
import 'newServiceAgreements_for_admin.dart';

class ServiceAgreementScreenForAdmin extends StatefulWidget {
  const ServiceAgreementScreenForAdmin({super.key});

  @override
  _ServiceAgreementScreenForAdminState createState() => _ServiceAgreementScreenForAdminState();
}

class _ServiceAgreementScreenForAdminState extends State<ServiceAgreementScreenForAdmin> {
  late Future<void> _initialDataFuture;

  @override
  void initState() {
    super.initState();
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    final dashboardProvider = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

    _initialDataFuture = adminProvider.fetchServiceAgreementsForAdmin(
      dashboardProvider.selectedRegionForAgreements ?? '',
      dashboardProvider.selectedRouteForAgreements ?? '',


      "NEW", // Initial fetch for 'New' tab
      DateTime.now(),
      DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final dashboardProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminProvider = Provider.of<AdminProvider>(context);

    return FutureBuilder<void>(
      future: _initialDataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text_Widget(
              text: 'Error: ${snapshot.error}',
              fontSize: width / 100,
              fontweight: wt400,
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                dashboardProvider.backToRoutScreen();
              },
              icon: const Icon(CupertinoIcons.back),
              color: black0000,
              iconSize: width / 60,
            ),
            title: Text_Widget(
              text: 'Service Agreements',
              fontSize: width / 87,
              fontweight: wt500,
            ),
          ),
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(width / 106.66),
              border: Border.all(color: whiteEBEB),
            ),
            child: SingleChildScrollView(
              physics: const ScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    SizedBox(height: height / 29),
                    FilterButtons(),
                    dashboardProvider.currentServiceTab == 'New'
                        ? NewServiceAgreementsForAdmin(agreements: adminProvider.filterserviceAgreementsByAdmin)
                        : dashboardProvider.currentServiceTab == 'Extra'
                        ? ExtraserviceagrimentForAdmin(agreements: adminProvider.filterserviceAgreementsByAdmin)
                        : dashboardProvider.currentServiceTab == 'Return'
                        ? ReturnServiceAgreementsForAdmin(agreements: adminProvider.filterserviceAgreementsByAdmin)
                        : dashboardProvider.currentServiceTab == 'Lost'
                        ? LostServiceAgreementsForAdmin(agreements: adminProvider.filterserviceAgreementsByAdmin)
                        : CancelServiceAgreementsForAdmin(agreements: adminProvider.filterserviceAgreementsByAdmin),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class FilterButtons extends StatelessWidget {
  final List<String> categories = ['New', 'Extra', 'Return', 'Lost', 'Cancel'];

  FilterButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final dashboardProvider = Provider.of<DashboardScreenProviderForAdmin>(context,listen: false);
    final adminProvider = Provider.of<AdminProvider>(context,listen: false);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ScrollPhysics(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.map((category) {
          final count = adminProvider.filterserviceAgreementsByAdmin
              .where((agreement) => agreement.agreementType == category.toUpperCase())
              .length;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                dashboardProvider.updateServiceTab(category);
                final adminProvider = Provider.of<AdminProvider>(context, listen: false);
                adminProvider.fetchServiceAgreementsForAdmin(
                  dashboardProvider.selectedRegionForAgreements ?? '',
                  dashboardProvider.selectedRouteForAgreements ?? '',
                  category.toUpperCase(),
                  adminProvider.selectedFromDateMA ?? DateTime.now(),
                  adminProvider.selectedToDateMA ?? DateTime.now(),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width / 20,
                  vertical: height / 96,
                ),
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                      color: whiteEBEB,
                      spreadRadius: 0.5,
                      blurRadius: 1,
                      offset: Offset(1, 1),
                    )
                  ],
                  borderRadius: BorderRadius.circular(width / 20),
                  color: dashboardProvider.currentServiceTab == category
                      ? blue8ED0
                      : Colors.white,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Image(
                        image: const AssetImage('assets/web/icons/documentSign.png'),
                        width: width / 180,
                        color: dashboardProvider.currentServiceTab == category
                            ? Colors.white
                            : Colors.black,
                      ),
                      SizedBox(width: width / 192),
                      Text_Widget(
                        text: category,
                        fontSize: width / 130,
                        color: dashboardProvider.currentServiceTab == category
                            ? Colors.white
                            : Colors.black,
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                          color: dashboardProvider.currentServiceTab == category
                              ? whiteop2FF
                              : whiteF5F5,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 3,
                          horizontal: 8,
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: count.toString(),
                            fontSize: width / 130,
                            color: dashboardProvider.currentServiceTab == category
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
