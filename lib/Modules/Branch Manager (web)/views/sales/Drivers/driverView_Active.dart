import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Driver%20GM/Widget/Damaged%20Container.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/Views/cashier_homescreen.dart';
import '../../../../Cashier(Web)/models/searchRoute_Model.dart';
import '../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Driver/views/salesmanAssigned/views/reportScreen/reportsScreen_ForDriver.dart';
import '../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Store Operator/modals/class.dart';
import '../../../Providers/branch_manager_provider.dart';
import '../Provider/branchManager_sales_provider.dart';
import '../Sales Executives/Widgets/cards.dart';

class DriverViewActive extends StatelessWidget {
  String? from;
  DriverViewActive({super.key,this.from});

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesManProvider salesManPro = Provider.of<SalesManProvider>(context, listen: true);
    SalesmenHomescreenProvider salesHomePro = Provider.of<SalesmenHomescreenProvider>(context, listen: true);

    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT16,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    height: 65,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            from=="GM"?
                                back(context):
                            provider.backToPreviousScreen();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34)),
                                    shape: BoxShape.circle),
                                child: IconButton(
                                  icon: Center(
                                    child: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: grey4F4F,
                                      size: 16,
                                    ),
                                  ),
                                  onPressed: () {
                                    from=="GM"?
                                    back(context):
                                    provider.backToPreviousScreen();
                                  },
                                )),
                          ),
                        ),
                        sizedBoxWT15,
                        Consumer<BranchManagerProvider>(
                          builder: (context, bmPro, child) {
                            return Text_Widget(
                              text: bmPro.driverItem.staffName,
                              fontSize: 18,
                              fontweight: FontWeight.w600,
                              color: black1111,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT13,
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // view container...............
                            sizedBoxHT16,
                            Consumer<BranchManagerProvider>(
                                builder: (context12,bmPro,child) {
                                return SizedBox(
                                  height: 180,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Left Profile Container
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          width: 650,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                              color: CupertinoColors.inactiveGray
                                                  .withOpacity(0.34),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(15),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // Profile Info Row
                                                Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Profile Image
                                              Container(
                                              height: 85,
                                              width: 85,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                image: DecorationImage(
                                                  image: bmPro.driverItem.settingsimage != null
                                                      ? bmPro.driverItem.settingsimage!
                                                      : const AssetImage("assets/images/personimg.png") as ImageProvider,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                                    const SizedBox(width: 15),
                                                    // Profile Details
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                bmPro.driverItem.staffName,
                                                                style: const TextStyle(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color:
                                                                      Colors.black,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(height: 8),
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: "EMP ID ",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize: 10,
                                                                    color:
                                                                        Colors.grey,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: bmPro.driverItem.staffEmployeeId,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize: 12,
                                                                    color:
                                                                        Colors.blue,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(height: 4),
                                                          Text(
                                                            bmPro.driverItem.staffPhoneNumber,
                                                            style: const TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight.w400,
                                                              color: Colors.grey,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 4),
                                                          Text(
                                                            bmPro.driverItem.staffEmiratesId,
                                                            style: const TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight.w400,
                                                              color: Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 15),
                                                // Route Info Row
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    // In charge Route Container
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          horizontal: 15,
                                                          vertical: 6),
                                                      decoration: const BoxDecoration(
                                                        color: Color(0xFFDBF3FF),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topRight:
                                                              Radius.circular(26),
                                                          bottomRight:
                                                              Radius.circular(26),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          const Text(
                                                            "In charge Route",
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              color:
                                                                  Color(0xFF2C3F7E),
                                                              fontWeight:
                                                                  FontWeight.w400,
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            padding: const EdgeInsets
                                                                .symmetric(
                                                                    horizontal: 10,
                                                                    vertical: 4),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(18),
                                                            ),
                                                            child: Text(
                                                              bmPro.driverItem.staffRoute.isNotEmpty
                                                                  ? bmPro.driverItem.staffRoute.first
                                                                  : 'None',
                                                              style: const TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight.w400,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 40),
                                      // Right Side Containers
                                      Expanded(
                                          flex: 1,
                                          child: Consumer5<BranchManagerProvider,DriverProvider,DashboardScreenProviderForBM,SaleReportScreenProvider,MainProvider>(
                                              builder: (context5,bmPro,driverPro,dashboardPro,salesReportPro,mainPro,child) {
                                              return GridView(
                                                shrinkWrap: true,
                                                gridDelegate:
                                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                                        crossAxisCount: 2,
                                                        mainAxisExtent: 80,
                                                        crossAxisSpacing: 10,
                                                        mainAxisSpacing: 10),
                                                children: [
                                                  buildColumn(
                                                      "Sales Report",
                                                      "assets/icons/report.png",
                                                      double.infinity,
                                                      context,
                                                          () async {
                                                        BranchManagerSalesProvider bmSalesProvider=Provider.of<BranchManagerSalesProvider>(context,listen: false);
                                                        driverPro.fetchCreditAmountForBM(dashboardPro.selectedRegionId,dashboardPro.selectedRouteNumber);
                                                        driverPro.fetchDailyClosingStatusForBM(dashboardPro.selectedRouteId!);
                                                        driverPro.fetchAccountClosingStatusForBM(dashboardPro.selectedStaffId!);
                                                        driverPro.clearSharedDataCt();
                                                        salesReportPro.setSalesDashboardDateDefault();
                                                        mainPro.updateString('Dashboard');
                                                        DateTime day=DateTime.now();
                                                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                        DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                                                        salesReportPro.setDashboardDate(day);
                                                        salesReportPro.fetchDashboardReportForSalesman(dashboardPro.selectedStaffId!,firstDate,endDate);
                                                        driverPro.getExcessShortageDataForSalesReport();
                                                        callNext(ReportScreenForDriver(userId: dashboardPro.selectedStaffId!,), context);
                                                        // DateTime day = DateTime.now();
                                                        // DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                        // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                        //
                                                        // CashierProvider cashierProvider=Provider.of<CashierProvider>(context,listen: false);
                                                        // cashierProvider.setDriverSelected(true);
                                                        // SearchRouteAndSEModel searchedModel = SearchRouteAndSEModel(
                                                        //   '', '', '', '', 0.0, [], '', '', '', 'Driver',
                                                        // );
                                                        // bmSalesProvider.fetchCreditAmount(bmPro.driverItem.staffId,bmPro.driverItem.staffRoute.first);
                                                        // bmSalesProvider.fetchTotalPaidCreditAmount(bmPro.driverItem.staffRoute.first);
                                                        // cashierProvider.fetchCreditAmount(bmPro.driverItem.staffId);
                                                        // cashierProvider.clearRouteBool();
                                                        //
                                                        // callNext(CashierHomeScreen(docId: bmPro.driverItem.staffId, fromWhere: 'BRANCH_MANAGER',
                                                        //   regionId: '', routeNumber: '',searchedModel: searchedModel,
                                                        //   queryId: '', cashierId: '', staffName: '', routeList: '',
                                                        //   staffJobRole: 'Driver',), context);
                                                        // await cashierProvider.fetchSeOrRouteSalesReport(bmPro.driverItem.staffId,
                                                        //     firstDate, endDate,isSalesmenRequired: false);

                                                      }),
                                                  // buildColumn(
                                                  //     "Customers",
                                                  //     "assets/icons/report.png",
                                                  //     double.infinity,
                                                  //     context,
                                                  //     () {}),
                                                  buildColumn(
                                                      "Phone Orders",
                                                      "assets/web/icons/phoneorder.png",
                                                      double.infinity,
                                                      context,
                                                      () async {
                                                        DateTime now = DateTime.now();
                                                        DateTime firstDate = DateTime(now.year, now.month, now.day);
                                                        DateTime endDate =
                                                        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                                                        salesManPro.updatePhoneOrderDate(now);
                                                        final routeNumber = bmPro.driverItem.staffRoute.isNotEmpty ? bmPro.driverItem.staffRoute.first : '';
                                                        await salesManPro.fetchPhoneOrdersForSalesMan(bmPro.driverItem.staffRegionId,'Salesman',
                                                            routeNumber, "PENDING",firstDate,endDate);
                                                        salesHomePro.selectCategoryPhoneOrder('Pending');
                                                        callNext(
                                                            PhoneOrderScreen(
                                                              addedByName: bmPro.driverItem.staffName,
                                                              addedById: bmPro.driverItem.staffId,
                                                              addedByPhone: bmPro.driverItem.staffPhoneNumber,
                                                              userRouteNumber: routeNumber,
                                                              fromWhere: 'BRANCH_MANAGER',
                                                              userDesignation: 'Salesman',
                                                            ),
                                                            context);
                                                        await salesManPro.markOrdersAsViewed(bmPro.driverItem.staffId);
                                                      }),
                                                ],
                                              );
                                            }
                                          )),
                                    ],
                                  ),
                                );
                              }
                            ),

                            sizedBoxHT18,
                            Consumer<DriverProvider>(
                                builder: (context12,driverPro,child) {
                                  final status = driverPro.driverCurrentStatus;
                                  if (status == null) {
                                    return const Center(
                                      child: SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: CircularProgressIndicator(color: blue2C3F,)),
                                    ); // or a placeholder widget
                                  }
                                return Column(
                                  children: [
                                    Bottlestatus_GM_Widget(
                                        showDamagedSection: true,
                                        title: '5 Gallon Bottles',
                                        filledCount: '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
                                        emptyCount:'${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                        damagedCount:  '${driverPro.totalDamagedCountHome}',),
                                    sizedBoxHT18,
                                    _buildMainContent(context, width, height),
                                  ],
                                );
                              }
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ));
    });
  }

  Widget _buildMainContent(BuildContext context, double width, double height) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: Column(
        children: [
          // _buildDateSelection(context, width, height),
          const SizedBox(height: 20),
          _buildProductList(width, height),
        ],
      ),
    );
  }

  Widget _buildProductList(double width, double height) {
    return  Consumer<DriverProvider>(
        builder: (context12,driverPro,child) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width / 80,
            vertical: width / 80,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFEBEBEB)),
          ),
          child: Column(
            children: [
              _buildSectionHeader(),
              const SizedBox(height: 15),
              _buildProductSection(
                title: "Pet Bottles",
                products:  driverPro.driverCurrentStatus!.petBottles,
                width: width,
                height: height,
              ),
              const SizedBox(height: 15),
              _buildProductSection(
                title: "Accessories",
                products: driverPro.driverCurrentStatus!.accessories,
                width: width,
                height: height,
              ),
              const SizedBox(height: 15),
              _buildProductSection(
                title: "Others",
                products: driverPro.driverCurrentStatus!.others,
                width: width,
                height: height,
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildProductSection({
    required String title,
    required List<StockItem> products,
    required double width,
    required double height,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      Row(
      children: [
      Expanded(
      flex: 2,
        child: Text(title,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            )),
      ),

      ],
    ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) => _buildProductRow(
              product: products[index],
              width: width,
              height: height,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text('Product',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              )),
        ),
        Expanded(
          child: Center(
            child: Text('Stock',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Color(0xFF545454),
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                )),
          ),
        ),

      ],
    );
  }

  Widget _buildProductRow({
    required StockItem product,
    required double width,
    required double height,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                _buildProductImage(
                  product.productImage,
                  width: width,
                  height: height,
                ),
                Text(product.name,
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Text('${product.stock}',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  )),
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildProductImage(
    String image, {
    required double width,
    required double height,
  }) {
    return Container(
      height: height / 19,
      width: width / 20,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0D0D0D),
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ],
        color: Colors.white,
      ),
      child: Image.network(
        "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$image" ,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final generalController = Provider.of<BranchProvider>(context);
    final isSelected = generalController.selectedToggleIndex == index;

    return GestureDetector(
      onTap: () {
        generalController.updateToggleIndex(index);
      },
      child: Container(
        height: 45,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            // Display count only if it's selected
            if (isSelected && count != null) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
