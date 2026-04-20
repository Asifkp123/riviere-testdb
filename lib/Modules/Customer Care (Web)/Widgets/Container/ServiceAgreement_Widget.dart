import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/customer_service_agremen_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../views/serviceAgrementScreen/service_agremen_screen.dart';

class ServiceAgreementWidget extends StatefulWidget {
  final String customerId;
  const ServiceAgreementWidget({super.key, required this.customerId});

  @override
  State<ServiceAgreementWidget> createState() => _ServiceAgreementWidgetState();
}

class _ServiceAgreementWidgetState extends State<ServiceAgreementWidget> {
  @override
  void initState() {
    super.initState();

    if (widget.customerId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CustomerCareWebProvider>()
            .loadCustomerAgreements(widget.customerId);
      });
    }
  }

  @override
  void didUpdateWidget(ServiceAgreementWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.customerId != widget.customerId &&
        widget.customerId.isNotEmpty) {

      context.read<CustomerCareWebProvider>()
          .loadCustomerAgreements(widget.customerId);
    }
  }

  Color _getAgreementTypeColor(String type) {
    switch (type) {
      case 'EXTRA':
        return Colors.green;
      case 'LOST':
        return Colors.orange;
      case 'RETURN':
        return Colors.blue;
      case 'CANCEL':
        return Colors.red;
      default:
        return grey5454;
    }
  }

  String _getBottleTypeName(String? key) {
    if (key == null) return "";
    switch (key) {
      case 'DEPOSIT':
        return "Deposit";
      case 'FACILITY':
        return "Facility";
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 2,
      // width: width / 2.35,
      width: width / 1.95,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              border: Border(
                bottom: BorderSide(color: greyE9E9, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.description, color: blue3F9D, size: 20),
                    const SizedBox(width: 8),
                    Text_Widget(
                      text: "Service Agreements",
                      fontSize: font16,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ],
                ),
                Consumer<ServiceAgreementProvider>(
                    builder: (context,servicePro,child) {
                    return InkWell(
                        onTap: () {

                        // callNext(
                        //     CustomerServiceAgremenScreen(
                        //         customerId: widget.customerId),
                        //     context);


                          servicePro.resetPendingFilters();
                          servicePro.fetchActivityRegions();
                          servicePro.initializeTabOptions(context, '');

                          servicePro.fetchInitalPendingTasks("ALL",'',context);
                          servicePro.fetchCountOfTotalAgreements("ALL",'',context);
                          callNext( const ServiceAgremenScreen(fromWhere: '',), context);


                      },


                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: blue3F9D.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "View All",
                              fontSize: font12,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_forward,
                                color: blue3F9D, size: 14),
                          ],
                        ),
                      ),
                    );
                  }
                ),
              ],
            ),
          ),

          // Agreement List
          Expanded(
            child: Selector<CustomerCareWebProvider, bool>(
              selector: (_, p) => p.isLoadingAgreements,
              builder: (context, isLoading, _) {
                if (isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Selector<CustomerCareWebProvider, String?>(
                  selector: (_, p) => p.agreementError,
                  builder: (context, error, _) {
                    if (error != null) {
                      if (error != null) {
                        return Container(
                          height: height / 2.8,
                          // width: width / 2.35,
                          width: width / 1.95,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.error_outline, color: Colors.red, size: 40),
                                sizedBoxHT10,
                                Text_Widget(
                                  text: "Error loading agreements",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                                sizedBoxHT5,
                                Text_Widget(
                                  text:error,
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    }

                    return Selector<CustomerCareWebProvider,
                        Map<String, List<ServiceAgreementModel>>>(
                      selector: (_, p) => p.customerAgreements,
                      builder: (context, agreements, _) {

                        final items = _buildAgreementSections(agreements);

                        return items.isEmpty
                            ? _buildEmptyState()
                            : ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          itemCount: items.length,
                          itemBuilder: (_, i) => items[i],
                        );
                      },
                    );
                  },
                );
              },
            ),
          )


        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined,
              size: 40, color: grey5454.withOpacity(0.5)),
          sizedBoxHT10,
          Text_Widget(
            text: "No service agreements found",
            fontSize: font14,
            fontweight: wt500,
            color: grey5454,
          ),
          sizedBoxHT5,
          Text_Widget(
            text: "This customer has no service agreements yet",
            fontSize: font12,
            fontweight: wt400,
            color: grey5454.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAgreementSections(
      Map<String, List<ServiceAgreementModel>> agreements) {
    List<Widget> sections = [];

    // Count total agreements
    int total = 0;
    if(agreements.isNotEmpty){
      agreements.forEach((key, list) {
        total += list.length;
      });
    }


    // Add summary if there are many agreements
    if (total > 2) {
      sections.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Text_Widget(
            text: "$total Total Agreements",
            fontSize: font12,
            fontweight: wt500,
            color: grey5454,
          ),
        ),
      );
    }

    // Add each type that has agreements
    if(agreements.isNotEmpty){
      agreements.forEach((type, typeAgreements) {
        if (typeAgreements.isEmpty) return;

        // Take only the first agreement per type to keep the widget compact
        final displayedAgreements = typeAgreements.take(1).toList();

        for (var agreement in displayedAgreements) {
          sections.add(AgreementCard(agreement: agreement,));
        }
      });
    }

    return sections;
  }

  // Widget _buildAgreementCard(ServiceAgreementModel agreement) {
  //   final agreementDate =
  //       DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
  //   // final formattedDate = DateFormat('dd MMM yyyy').format(agreementDate);
  //   final formattedDate = DateFormat('dd-MM-yyyy  hh:mm a').format(agreementDate);
  //   final formattedTime = DateFormat('hh:mm a').format(agreementDate);
  //
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
  //     padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 13),
  //     decoration: BoxDecoration(
  //       color: whiteFFFF,
  //       borderRadius: BorderRadius.circular(15),
  //       border: Border.all(color: greyE9E9),
  //       boxShadow: [
  //         BoxShadow(
  //           color: black0000.withOpacity(0.05),
  //           spreadRadius: 0,
  //           blurRadius: 6,
  //           offset: const Offset(0, 2),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         /// Header with agreement type
  //         Text_Widget(
  //           text: "${agreement.agreementType} Agreement",
  //           fontSize: font14,
  //           fontweight: wt600,
  //           color: black1111,
  //         ),
  //         sizedBoxHT10,
  //         if (agreement.fiveGallonBottle != null)
  //         Row(
  //           children: [
  //             Text_Widget(
  //               text: "Five Gallon - ${agreement.derivedSaleType}",
  //               fontSize: font14,
  //               fontweight: wt500,
  //               color: black1111,
  //             ),
  //             const Spacer(),
  //             if (agreement.derivedSaleType.isNotEmpty)
  //             Text_Widget(
  //               text: agreement.derivedSaleType == "DEPOSIT, FACILITY"
  //               ?"${agreement.fiveGallonBottle!['DEPOSIT']} , ${agreement.fiveGallonBottle!['FACILITY']}"
  //               :agreement.derivedSaleType == "DEPOSIT"
  //               ?"${agreement.fiveGallonBottle!['DEPOSIT']}"
  //               :"${agreement.fiveGallonBottle!['FACILITY']}",
  //               fontSize: font14,
  //               fontweight: wt500,
  //               color: black1111,
  //             ),
  //             sizedBoxWT10,
  //             Container(
  //               height: 15,
  //               width: 1,
  //               color: grey5454,
  //             ),
  //             sizedBoxWT10,
  //             Text_Widget(
  //               text: "${agreement.totalPrice.toStringAsFixed(2)} AED",
  //               fontSize: font14,
  //               fontweight: wt500,
  //               color: black1111,
  //             ),
  //
  //           ],
  //         ),
  //         sizedBoxHT10,
  //         Text_Widget(
  //           text: formattedDate,
  //           fontSize: font12,
  //           fontweight: wt400,
  //           color: grey5454,
  //         ),
  //         // Container(
  //         //   padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
  //         //   decoration: BoxDecoration(
  //         //     color: _getAgreementTypeColor(agreement.agreementType)
  //         //         .withOpacity(0.1),
  //         //     borderRadius: BorderRadius.only(
  //         //       topLeft: Radius.circular(15),
  //         //       topRight: Radius.circular(15),
  //         //     ),
  //         //   ),
  //         //   child: Row(
  //         //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         //     children: [
  //         //       Row(
  //         //         children: [
  //         //           Container(
  //         //             padding: EdgeInsets.all(6),
  //         //             decoration: BoxDecoration(
  //         //               color: _getAgreementTypeColor(agreement.agreementType)
  //         //                   .withOpacity(0.2),
  //         //               borderRadius: BorderRadius.circular(8),
  //         //             ),
  //         //             child: Icon(
  //         //               _getAgreementIcon(agreement.agreementType),
  //         //               color: _getAgreementTypeColor(agreement.agreementType),
  //         //               size: 16,
  //         //             ),
  //         //           ),
  //         //           SizedBox(width: 8),
  //         //           Text_Widget(
  //         //             text: "${agreement.agreementType} Agreement",
  //         //             fontSize: font13,
  //         //             fontweight: wt600,
  //         //             color: _getAgreementTypeColor(agreement.agreementType),
  //         //           ),
  //         //         ],
  //         //       ),
  //         //       Container(
  //         //         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  //         //         decoration: BoxDecoration(
  //         //           color: blue3F9D.withOpacity(0.1),
  //         //           borderRadius: BorderRadius.circular(12),
  //         //         ),
  //         //         child: Text_Widget(
  //         //           text: "${agreement.totalPrice.toStringAsFixed(2)} AED",
  //         //           fontSize: font12,
  //         //           fontweight: wt600,
  //         //           color: blue3F9D,
  //         //         ),
  //         //       ),
  //         //     ],
  //         //   ),
  //         // ),
  //
  //         // Details
  //         // Padding(
  //         //   padding: EdgeInsets.all(15),
  //         //   child: Column(
  //         //     crossAxisAlignment: CrossAxisAlignment.start,
  //         //     children: [
  //         //       // Location info if available
  //         //       if (agreement.floorNumber != null ||
  //         //           agreement.roomNumber != null)
  //         //         Container(
  //         //           padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //         //           margin: EdgeInsets.only(bottom: 8),
  //         //           decoration: BoxDecoration(
  //         //             color: greyE9E9.withOpacity(0.3),
  //         //             borderRadius: BorderRadius.circular(8),
  //         //           ),
  //         //           child: Row(
  //         //             mainAxisSize: MainAxisSize.min,
  //         //             children: [
  //         //               Icon(Icons.location_on_outlined,
  //         //                   size: 14, color: grey5454),
  //         //               SizedBox(width: 4),
  //         //               Text_Widget(
  //         //                 text: [
  //         //                   if (agreement.buildingName.isNotEmpty)
  //         //                     agreement.buildingName,
  //         //                   if (agreement.floorNumber != null)
  //         //                     "Floor: ${agreement.floorNumber}",
  //         //                   if (agreement.roomNumber != null)
  //         //                     "Room: ${agreement.roomNumber}",
  //         //                 ].join(', '),
  //         //                 fontSize: font11,
  //         //                 fontweight: wt400,
  //         //                 color: grey5454,
  //         //               ),
  //         //             ],
  //         //           ),
  //         //         ),
  //         //
  //         //       // Bottle type information
  //         //       if (agreement.derivedSaleType.isNotEmpty)
  //         //         Row(
  //         //           children: [
  //         //             Icon(Icons.info_outline, size: 14, color: black1111),
  //         //             SizedBox(width: 6),
  //         //             Text_Widget(
  //         //               text: agreement.derivedSaleType,
  //         //               fontSize: font13,
  //         //               fontweight: wt500,
  //         //               color: black1111,
  //         //             ),
  //         //           ],
  //         //         ),
  //         //       sizedBoxHT8,
  //         //
  //         //       // Bottle details
  //         //       if (agreement.fiveGallonBottle != null)
  //         //         Container(
  //         //           padding: EdgeInsets.all(8),
  //         //           decoration: BoxDecoration(
  //         //             color: greyE9E9.withOpacity(0.3),
  //         //             borderRadius: BorderRadius.circular(8),
  //         //           ),
  //         //           child: Row(
  //         //             mainAxisAlignment: MainAxisAlignment.spaceAround,
  //         //             children: _buildBottleItems(agreement.fiveGallonBottle!),
  //         //           ),
  //         //         ),
  //         //
  //         //       // Required and DSR bottles
  //         //       if (agreement.requiredBottle > 0 || agreement.dsrBottle > 0)
  //         //         Container(
  //         //           padding: EdgeInsets.all(8),
  //         //           margin: EdgeInsets.only(top: 8),
  //         //           decoration: BoxDecoration(
  //         //             color: greyE9E9.withOpacity(0.3),
  //         //             borderRadius: BorderRadius.circular(8),
  //         //           ),
  //         //           child: Row(
  //         //             mainAxisAlignment: MainAxisAlignment.spaceAround,
  //         //             children: [
  //         //               if (agreement.requiredBottle > 0)
  //         //                 _buildInfoItem(
  //         //                   "Required",
  //         //                   "${agreement.requiredBottle}",
  //         //                   Icons.water_drop_outlined,
  //         //                 ),
  //         //               if (agreement.dsrBottle > 0)
  //         //                 _buildInfoItem(
  //         //                   "DSR Bottles",
  //         //                   "${agreement.dsrBottle}",
  //         //                   Icons.inventory_2_outlined,
  //         //                 ),
  //         //             ],
  //         //           ),
  //         //         ),
  //         //
  //         //       sizedBoxHT10,
  //         //
  //         //       // Date and added by info
  //         //       Row(
  //         //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         //         children: [
  //         //           Row(
  //         //             children: [
  //         //               Icon(Icons.calendar_today, size: 12, color: grey5454),
  //         //               SizedBox(width: 4),
  //         //               Text_Widget(
  //         //                 text: formattedDate,
  //         //                 fontSize: font11,
  //         //                 fontweight: wt400,
  //         //                 color: grey5454,
  //         //               ),
  //         //               SizedBox(width: 8),
  //         //               Icon(Icons.access_time, size: 12, color: grey5454),
  //         //               SizedBox(width: 4),
  //         //               Text_Widget(
  //         //                 text: formattedTime,
  //         //                 fontSize: font11,
  //         //                 fontweight: wt400,
  //         //                 color: grey5454,
  //         //               ),
  //         //             ],
  //         //           ),
  //         //           Text_Widget(
  //         //             text: "By: ${agreement.addedByName}",
  //         //             fontSize: font11,
  //         //             fontweight: wt400,
  //         //             color: grey5454,
  //         //           ),
  //         //         ],
  //         //       ),
  //         //     ],
  //         //   ),
  //         // ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildAgreementCardOld(ServiceAgreementModel agreement) {
    final agreementDate =
        DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
    final formattedDate = DateFormat('dd MMM yyyy').format(agreementDate);
    final formattedTime = DateFormat('hh:mm a').format(agreementDate);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: greyE9E9),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with agreement type
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: _getAgreementTypeColor(agreement.agreementType)
                  .withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: _getAgreementTypeColor(agreement.agreementType)
                            .withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _getAgreementIcon(agreement.agreementType),
                        color: _getAgreementTypeColor(agreement.agreementType),
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text_Widget(
                      text: "${agreement.agreementType} Agreement",
                      fontSize: font13,
                      fontweight: wt600,
                      color: _getAgreementTypeColor(agreement.agreementType),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: blue3F9D.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text_Widget(
                    text: "${agreement.totalPrice.toStringAsFixed(2)} AED",
                    fontSize: font12,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Location info if available
                if (agreement.floorNumber != null ||
                    agreement.roomNumber != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: greyE9E9.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 14, color: grey5454),
                        const SizedBox(width: 4),
                        Text_Widget(
                          text: [
                            if (agreement.buildingName.isNotEmpty)
                              agreement.buildingName,
                            if (agreement.floorNumber != null)
                              "Floor: ${agreement.floorNumber}",
                            if (agreement.roomNumber != null)
                              "Room: ${agreement.roomNumber}",
                          ].join(', '),
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),

                // Bottle type information
                if (agreement.derivedSaleType.isNotEmpty)
                  Row(
                    children: [
                      const Icon(Icons.info_outline, size: 14, color: black1111),
                      const SizedBox(width: 6),
                      Text_Widget(
                        text: agreement.derivedSaleType,
                        fontSize: font13,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                sizedBoxHT8,

                // Bottle details
                if (agreement.fiveGallonBottle != null)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: greyE9E9.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: _buildBottleItems(agreement.fiveGallonBottle!),
                    ),
                  ),

                // Required and DSR bottles
                if (agreement.requiredBottle > 0 || agreement.dsrBottle > 0)
                  Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      color: greyE9E9.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        if (agreement.requiredBottle > 0)
                          _buildInfoItem(
                            "Required",
                            "${agreement.requiredBottle}",
                            Icons.water_drop_outlined,
                          ),
                        if (agreement.dsrBottle > 0)
                          _buildInfoItem(
                            "DSR Bottles",
                            "${agreement.dsrBottle}",
                            Icons.inventory_2_outlined,
                          ),
                      ],
                    ),
                  ),

                sizedBoxHT10,

                // Date and added by info
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 12, color: grey5454),
                        const SizedBox(width: 4),
                        Text_Widget(
                          text: formattedDate,
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.access_time, size: 12, color: grey5454),
                        const SizedBox(width: 4),
                        Text_Widget(
                          text: formattedTime,
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                    Text_Widget(
                      text: "By: ${agreement.addedByName}",
                      fontSize: font11,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBottleItems(Map<String, dynamic> bottleData) {
    List<Widget> items = [];

    bottleData.forEach((key, value) {
      if (value is int && value > 0) {
        items.add(_buildInfoItem(
          _getBottleTypeName(key),
          "$value",
          key == 'DEPOSIT'
              ? Icons.account_balance_outlined
              : Icons.business_outlined,
        ));
      }
    });

    return items;
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: grey5454),
            const SizedBox(width: 4),
            Text_Widget(
              text: value,
              fontSize: font13,
              fontweight: wt600,
              color: black1111,
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text_Widget(
          text: label,
          fontSize: font10,
          fontweight: wt400,
          color: grey5454,
        ),
      ],
    );
  }

  IconData _getAgreementIcon(String type) {
    switch (type) {
      case 'EXTRA':
        return Icons.add_circle_outline;
      case 'LOST':
        return Icons.error_outline;
      case 'RETURN':
        return Icons.assignment_return_outlined;
      case 'CANCEL':
        return Icons.cancel_outlined;
      default:
        return Icons.description_outlined;
    }
  }
}



class AgreementCard extends StatelessWidget {
  final ServiceAgreementModel agreement;

  // Show per-line price (right-most value).
  final bool showLinePrice;

  const AgreementCard({
    super.key,
    required this.agreement,
    this.showLinePrice = true,
  });

  @override
  Widget build(BuildContext context) {
    // Keep same behavior as your snippet (microseconds):
    // final agreementDate = DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
    final formattedDate = DateFormat('dd-MM-yyyy  hh:mm a')
        .format(DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 13),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: greyE9E9),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with agreement type

          Text_Widget(
            text: "${agreement.agreementType} Agreement",
            fontSize: font14,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,

          if (agreement.fiveGallonBottle != null) ...[
            // Two lines: Deposit ... [count | total], Facility ... [count | total]
            if (_hasDeposit(agreement)) ...[
              _lineRow(

                // leftLabel: "DEPOSIT",
                leftLabel: "Five Gallon (DEPOSIT)",//_getFiveGallonName(agreement, "DEPOSIT"),
                count: _getCount(agreement, "DEPOSIT"),
                price: showLinePrice
                    ? _resolveLinePrice(type: "DEPOSIT", agreement: agreement)
                    : "      0 AED",
              ),
              sizedBoxHT6,
            ],
            ///SHIB COMMENTED
            if (_hasFacility(agreement)) ...[
              _lineRow(
                // leftLabel: "Facility",
                leftLabel: "Five Gallon (FACILITY)",
                count: _getCount(agreement, "FACILITY"),
                // price: showLinePrice
                //     ? _resolveLinePrice(type: "FACILITY", agreement: agreement)
                price  : "      0 AED",
              ),
            ],
          ],
          //displaying facility products
          if (agreement.products != null) ..._buildProductRows(agreement),


          sizedBoxHT10,

          // Optional: show grand total below lines (remove if not needed)
          Row(
            children: [
              Expanded(
                child: Text_Widget(
                  text: "Total",
                  fontSize: font14,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ),
              Text_Widget(
                text: agreement.totalAmountOFFiveGallonFacility,
                fontSize: font14,
                fontweight: wt500,
                color: black1111,
              ),
            ],
          ),

          sizedBoxHT10,

          // Date text
          Text_Widget(
            text: formattedDate,
            fontSize: font12,
            fontweight: wt400,
            color: grey5454,
          ),
        ],
      ),
    );
  }

  // Right-aligned "count | total" unit, with a thin divider between them
  Widget _rightBlock({required int count, required String price}) {
    print("hghhghiiiiiiii price=$price");
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text_Widget(
          text: "$count",
          fontSize: font14,
          fontweight: wt500,
          color: black1111,
        ),
        if (price != null) ...[
          sizedBoxWT10,
          Container(height: 16, width: 1, color: grey5454),
          sizedBoxWT10,
          Text_Widget(
            // text: "${(double.tryParse(price) ?? 0).toStringAsFixed(2)} AED",
            text: price,
            fontSize: font14,
            fontweight: wt500,
            color: black1111,
          ),
        ],
      ],
    );
  }

  // Single line: Left label, right aligned count | total
  Widget _lineRow({
    required String leftLabel,
    required int count,
    required String price,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text_Widget(
            text: leftLabel,
            fontSize: font14,
            fontweight: wt500,
            color: black1111,
          ),
        ),
        _rightBlock(count: count, price: price),
      ],
    );
  }

  bool _hasDeposit(ServiceAgreementModel a) =>
      (a.fiveGallonBottle?["DEPOSIT"] ?? 0) is int &&
          ((a.fiveGallonBottle?["DEPOSIT"] ?? 0) as int) > 0;

  bool _hasFacility(ServiceAgreementModel a) =>
      (a.fiveGallonBottle?["FACILITY"] ?? 0) is int &&
          ((a.fiveGallonBottle?["FACILITY"] ?? 0) as int) > 0;

  int _getCount(ServiceAgreementModel a, String key) =>
      (a.fiveGallonBottle?[key] ?? 0) as int;

  String _getFiveGallonName(ServiceAgreementModel a, String key) =>
      (a.products?[key] ?? '') as String;

  List<Widget> _buildProductRows(ServiceAgreementModel agreement) {
    final List<Widget> rows = [];

    // Products is a map: key -> productData
    final productsMap = agreement.products ?? {};

    productsMap.forEach((key, value) {
      final agreementType = value["AGREEMENT_TYPE"]?.toString() ?? "";
      if (agreementType.toLowerCase() == "sales") return; // skip sales

      final name = value["NAME"]?.toString() ?? key;
      print("gggggggggggggggfdf $name");
      final count = (value["QUANTITY"] is int) ? value["QUANTITY"] as int : 0;
      print("fffffffffffggggggggg $count");

      rows.add(
        _lineRow(
          leftLabel: "$name ($agreementType)",
          count: count,
          price: "      0 AED", // not required as per your format
        ),
      );
      rows.add(sizedBoxHT6);
    });

    return rows;
  }



  // Example price splitter: proportional to counts (adjust to your business rules)
  String _resolveLinePrice({
    required String type, // "DEPOSIT" or "FACILITY"
    required ServiceAgreementModel agreement,
  }) {
    final depositCount = _getCount(agreement, "DEPOSIT");
    final facilityCount = _getCount(agreement, "FACILITY");
    final totalCount = depositCount + facilityCount;

    print("qqqqqqqqqqq totalCount= $totalCount");
    if (totalCount == 0) return "0";
    // if (type == "DEPOSIT" && facilityCount == 0) return agreement.totalPrice.toString();
    // if (type == "FACILITY" && depositCount == 0) return agreement.totalPrice.toString();

    final share =
        (type == "DEPOSIT" ? depositCount : facilityCount) / totalCount;
    // return agreement.totalPrice * share;
    return agreement.totalAmountOFFiveGallonFacility;
  }
}