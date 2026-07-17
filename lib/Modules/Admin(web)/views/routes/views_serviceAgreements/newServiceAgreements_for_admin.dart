import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/report_section_widgets.dart';
import '../../../controllers/admin_controllers.dart';
import '../../../models/RoutesModel.dart';

class NewServiceAgreementsForAdmin extends StatelessWidget {
  final List<ServiceAgreementModelForAdmin> agreements;

  NewServiceAgreementsForAdmin({super.key, required this.agreements});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    print('Height: $height, Width: $width');

    final adminProvider = Provider.of<AdminProvider>(context);

    // Filter agreements for 'New' category
    final newAgreements = agreements
        .where((agreement) => agreement.agreementType == 'NEW')
        .toList();

    // Calculate dynamic counts with explicit int casting
    final customerCount = newAgreements.length;
    final bottleCount = newAgreements.fold<int>(
        0,
        (sum, agreement) =>
            sum + (agreement.fiveGallonBottle.totalCount?.toInt() ?? 0));

    return Column(
      children: [
        SizedBox(height: height / 29),
        SizedBox(
          height: height / 18,
          child: Row(
            children: [
              Expanded(
                child: SearchBar_Widget(
                  length: width / 4,
                  borderRadius: width / 160,
                  borderColor: whiteEBEB,
                  label: 'Search Customer',
                  iconSize: width / 80,
                  iconColor: grey8181,
                  fontSize: width / 137,
                ),
              ),
              SizedBox(width: width / 70),
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Consumer<AdminProvider>(
                      builder: (context, adPro, _) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              adPro.selectFromDateMA(context);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: width / 20,
                              padding: EdgeInsets.all(width / 140),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius:
                                    BorderRadius.circular(width / 160),
                                border: Border.all(color: whiteEBEB),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.calendar_month_outlined,
                                      size: width / 112),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: adPro.selectedFromDateMA != null
                                        ? Text(
                                            DateFormat('dd/MM/yyyy').format(
                                                adPro.selectedFromDateMA!),
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                                fontSize: width / 137),
                                          )
                                        : Text(
                                            "From Date",
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              color: grey5454,
                                              fontWeight: wt400,
                                              fontSize: width / 137,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 10),
                    Consumer<AdminProvider>(
                      builder: (context, adPro, _) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              adPro.selectToDateMA(context);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: width / 25,
                              padding: EdgeInsets.all(width / 160),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius:
                                    BorderRadius.circular(width / 160),
                                border: Border.all(color: whiteEBEB),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.calendar_month_outlined,
                                      size: width / 112),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: adPro.selectedToDateMA != null
                                        ? Text(
                                            DateFormat('dd/MM/yyyy').format(
                                                adPro.selectedToDateMA!),
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                                fontSize: width / 137),
                                          )
                                        : Text(
                                            "To Date",
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              color: grey5454,
                                              fontWeight: wt400,
                                              fontSize: width / 137,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                // Row(
                //               mainAxisSize: MainAxisSize.min,
                //               children: [
                //                 Consumer<AdminProvider>(
                //                   builder: (context,adPro,_) {
                //
                //                     return Expanded(
                //                       child: InkWell(
                //                         onTap: (){
                //                           adminProvider.selectFromDateMA(context,adPro.regionIdDynamic,adPro.routeNoDynamic,"New",);
                //                           },
                //                         child: AnimatedContainer(
                //                           duration: const Duration(milliseconds: 300),
                //                           width: width / 20,
                //                           padding: EdgeInsets.all(width / 140),
                //                           decoration: BoxDecoration(
                //                             color: whiteFFFF,
                //                             borderRadius: BorderRadius.circular(width / 160),
                //                             border: Border.all(color: whiteEBEB),
                //                           ),
                //                           child: Row(
                //                             mainAxisSize: MainAxisSize.min,
                //                             children: [
                //                               Icon(
                //                                 Icons.calendar_month_outlined,
                //                                 color: black0000,
                //                                 size: width / 112,
                //                               ),
                //                               const SizedBox(width: 8),
                //                               Flexible(
                //                                 child: adminProvider.selectedFromDateMA != null
                //                                     ? Text(
                //                                   DateFormat('dd/MM/yyyy').format(adminProvider.selectedFromDateMA!),
                //                                   overflow: TextOverflow.ellipsis,
                //                                   style: GoogleFonts.poppins(fontSize: width / 137),
                //                                 )
                //                                     : Text(
                //                                   "From Date",
                //                                   overflow: TextOverflow.ellipsis,
                //                                   style: GoogleFonts.poppins(
                //                                     color: grey5454,
                //                                     fontWeight: wt400,
                //                                     fontSize: width / 137,
                //                                   ),
                //                                 ),
                //                               ),
                //                             ],
                //                           ),
                //                         ),
                //                       ),
                //                     );
                //                   }
                //                 ),
                //                 const SizedBox(width: 10),
                //                 Consumer<AdminProvider>(
                //                   builder: (context,adPro,_) {
                //                     return Expanded(
                //                       child: InkWell(
                //                         onTap: () {
                //                           adminProvider.selectToDateMA(context,adPro.regionIdDynamic,adPro.routeNoDynamic,"New",);
                //                           },
                //                         child: AnimatedContainer(
                //                           duration: const Duration(milliseconds: 300),
                //                           width: width / 25,
                //                           padding: EdgeInsets.all(width / 160),
                //                           decoration: BoxDecoration(
                //                             color: whiteFFFF,
                //                             borderRadius: BorderRadius.circular(width / 160),
                //                             border: Border.all(color: whiteEBEB),
                //                           ),
                //                           child: Row(
                //                             mainAxisSize: MainAxisSize.min,
                //                             children: [
                //                               Icon(
                //                                 Icons.calendar_month_outlined,
                //                                 color: black0000,
                //                                 size: width / 112,
                //                               ),
                //                               const SizedBox(width: 8),
                //                               Flexible(
                //                                 child: adminProvider.selectedToDateMA != null
                //                                     ? Text(
                //                                   DateFormat('dd/MM/yyyy').format(adminProvider.selectedToDateMA!),
                //                                   overflow: TextOverflow.ellipsis,
                //                                   style: GoogleFonts.poppins(fontSize: width / 137),
                //                                 )
                //                                     : Text(
                //                                   "To Date",
                //                                   overflow: TextOverflow.ellipsis,
                //                                   style: GoogleFonts.poppins(
                //                                     color: grey5454,
                //                                     fontWeight: wt400,
                //                                     fontSize: width / 137,
                //                                   ),
                //                                 ),
                //                               ),
                //                             ],
                //                           ),
                //                         ),
                //                       ),
                //                     );
                //                   }
                //                 ),
                //               ],
                //             ),
              ),
              SizedBox(width: width / 70),
              Consumer<AdminProvider>(
                builder: (context,adPro,_) {
                  return Expanded(
                    child: Row(
                      children: [
                        SearchButton(
                          onTap: () {
                            adPro.applyDateFilter(adPro.regionIdDynamic, adPro.routeNoDynamic, 'New');
                        }
                        ),
                        sizedBoxWT12,
                        RefreshButton(onTap: (){
                          adPro. fetchServiceAgreementsForAdmin(
                            adPro.regionIdDynamic,
                            adPro.routeNoDynamic,
                            'New',
                            DateTime.now(),
                            DateTime.now(),
                          );
                        }),
                      ],
                    ),
                  );
                }
              ),
            ],
          ),
        ),
        SizedBox(height: height / 29),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: width / 2.1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: width / 4.5,
                  padding: EdgeInsets.all(width / 91.42),
                  decoration: BoxDecoration(
                    color: blueDAEE,
                    borderRadius: BorderRadius.circular(width / 128),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/user-group.png",
                        width: width / 38.78,
                        height: width / 38.78,
                        color: blue008E,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: customerCount.toString(),
                              fontSize: width / 80,
                              fontweight: wt600,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                            Text_Widget(
                              text: "Customers",
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: width / 142.22,
                              color: grey5454,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: width / 4.5,
                  padding: EdgeInsets.all(width / 91.42),
                  decoration: BoxDecoration(
                    color: blueDAEE,
                    borderRadius: BorderRadius.circular(width / 128),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/web/icons/emptyGallonBottleNew.png",
                        width: width / 38.78,
                        height: width / 38.78,
                        color: blue008E,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: bottleCount.toString(),
                              fontSize: width / 80,
                              fontweight: wt600,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                            Text_Widget(
                              text: "5 Gallon Bottles",
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: width / 142.22,
                              color: grey5454,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: height / 29),
        Consumer<AdminProvider>(
          builder: (context, adminProvider, child) {
            // Apply date filter if dates are selected
            final filteredAgreements =
                adminProvider.selectedFromDateMA != null &&
                        adminProvider.selectedToDateMA != null
                    ? newAgreements
                        .where((agreement) =>
                            agreement.addedDate
                                .isAfter(adminProvider.selectedFromDateMA!) &&
                            agreement.addedDate.isBefore(adminProvider
                                .selectedToDateMA!
                                .add(const Duration(days: 1))))
                        .toList()
                    : newAgreements;

            return filteredAgreements.isEmpty
                ? Center(
                    child: Text_Widget(
                      text: 'No New Service Agreements',
                      fontSize: width / 100,
                      fontweight: wt400,
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredAgreements.length,
                    itemBuilder: (context, index) {
                      final agreement = filteredAgreements[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Container(
                          padding: EdgeInsets.all(width / 160),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(width / 106.66),
                            border: Border.all(color: whiteEBEB),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Five Gallon Bottle',
                                          fontSize: width / 120,
                                          color: blue3F9D,
                                          fontweight: wt500,
                                        ),
                                        Text_Widget(
                                          text:
                                              '${agreement.fiveGallonBottle.totalPrice.toStringAsFixed(2)} AED / Bottle',
                                          fontSize: width / 120,
                                          color: blue3F9D,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 63),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Deposit',
                                          fontSize: width / 120,
                                          color: black0000,
                                          fontweight: wt600,
                                        ),
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text:
                                                  '${agreement.fiveGallonBottle.deposit.toStringAsFixed(2)} AED',
                                              fontSize: width / 120,
                                              color: black0000,
                                              fontweight: wt500,
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16),
                                              child: Container(
                                                height: height / 70,
                                                width: width / 1900,
                                                color: grey5454,
                                              ),
                                            ),
                                            Text_Widget(
                                              text:
                                                  '${agreement.fiveGallonBottle.depositPrice.toStringAsFixed(2)} AED',
                                              fontSize: width / 120,
                                              color: black0000,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 118),
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              CupertinoIcons.person,
                                              color: black0000,
                                              size: width / 96,
                                            ),
                                            SizedBox(width: width / 240),
                                            Text_Widget(
                                              text: agreement.customerName,
                                              fontSize: width / 137.14,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 78),
                                    Container(
                                      padding: EdgeInsets.all(width / 160),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                        border: Border.all(color: whiteEBEB),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image(
                                            image: const AssetImage(
                                                'assets/images/pdf_Img.png'),
                                            width: width / 137,
                                          ),
                                          SizedBox(width: width / 192),
                                          Text_Widget(
                                            text: 'Agreement PDF',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: width / 48),
                              Container(
                                height: height / 6,
                                width: width / 1920,
                                color: grey9B9B,
                              ),
                              SizedBox(width: width / 48),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image(
                                          image: const AssetImage(
                                              'assets/icons/person2_Icon.png'),
                                          width: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text: agreement.customerName,
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 75),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.phone_outlined,
                                          color: black0000,
                                          size: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text: agreement.customerPhone,
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 75),
                                    Row(
                                      children: [
                                        Icon(
                                          CupertinoIcons.building_2_fill,
                                          color: black0000,
                                          size: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text:
                                              '${agreement.buildingName} - ${agreement.roomNumber}',
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height / 75),
                                    Row(
                                      children: [
                                        Image(
                                          image: const AssetImage(
                                              'assets/icons/bottleOutlined.png'),
                                          width: width / 200,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text:
                                              '${agreement.fiveGallonBottle.totalCount.toInt()}',
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width / 80),
                                        Icon(
                                          CupertinoIcons.square_stack_3d_up,
                                          color: black0000,
                                          size: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text:
                                              '5', // Placeholder, replace with actual product count if needed
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width / 80),
                                        Icon(
                                          Icons.bed_outlined,
                                          color: black0000,
                                          size: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text: agreement.roomNumber,
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width / 80),
                                        Image(
                                          image: const AssetImage(
                                              'assets/icons/location.png'),
                                          width: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text: agreement.landMark,
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width / 80),
                                        Image(
                                          image: const AssetImage(
                                              'assets/icons/route-03New.png'),
                                          color: black0000,
                                          width: width / 106.66,
                                        ),
                                        SizedBox(width: width / 192),
                                        Text_Widget(
                                          text: agreement.route,
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: DateFormat('dd-MM-yyyy')
                                              .format(agreement.addedDate),
                                          fontSize: width / 137.14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
          },
        ),
      ],
    );
  }
}
