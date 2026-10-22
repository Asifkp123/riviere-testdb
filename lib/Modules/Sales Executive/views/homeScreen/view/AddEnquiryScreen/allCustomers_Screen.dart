import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAdvancedSearch/customersAdvancedSearch.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../controller/salesExecutiveHomeScreenProvider.dart';

class AllCustomersScreen extends StatefulWidget {
  final String userId, userName, userPhone, region, regionId, fromWhere;
  const AllCustomersScreen(
      {super.key,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.region,
      required this.regionId,
      required this.fromWhere});

  @override
  State<AllCustomersScreen> createState() => _AllCustomersScreenState();
}

class _AllCustomersScreenState extends State<AllCustomersScreen> {
  ScrollPosition? _scrollPosition;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (_scrollPosition != position) {
      _scrollPosition?.removeListener(_onScroll);
      _scrollPosition = position;
      _scrollPosition?.addListener(_onScroll);
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollPosition;
    if (pos == null) return;
    if (pos.pixels >= pos.maxScrollExtent - 250) {
      final saleExPro =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      if (saleExPro.hasMoreCustomerSearchResults &&
          !saleExPro.isLoadingMoreCustomers &&
          !saleExPro.isLoadingCustomers) {
        saleExPro.loadMoreSearchCustomers();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final userId = widget.userId;
    final userName = widget.userName;
    final userPhone = widget.userPhone;
    final region = widget.region;
    final regionId = widget.regionId;
    final fromWhere = widget.fromWhere;

    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        if (scrollInfo.metrics.pixels >=
            scrollInfo.metrics.maxScrollExtent - 250) {
          final saleExPro =
              Provider.of<SalesExecutiveProvider>(context, listen: false);
          if (saleExPro.hasMoreCustomerSearchResults &&
              !saleExPro.isLoadingMoreCustomers &&
              !saleExPro.isLoadingCustomers) {
            saleExPro.loadMoreSearchCustomers();
          }
        }
        return false;
      },
      child: Consumer2<SalesExecutiveHomeScreenProvider, SalesExecutiveProvider>(
          builder: (context58, sePro, salesExProvider, child) {
        return Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Consumer<SalesExecutiveProvider>(
                builder: (context34, saleExProvider, child) {
              return Row(
                children: [
                  Expanded(
                    child: SearchBar_Widget(
                      label: 'Search',
                      controller: saleExProvider.searchController,
                      readOnly:
                          saleExProvider.selectedContainer.isEmpty ? true : false,
                      textInputAction: TextInputAction.search,
                      containerWidget: saleExProvider.selectedContainer.isNotEmpty
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                sizedBoxWT5,
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text_Widget(
                                    text: saleExProvider.selectedContainer,
                                    fontSize: font14,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: blue3F9D),
                                  onPressed: () {
                                    saleExProvider.clearCustomerSearch();
                                  },
                                  constraints: const BoxConstraints(),
                                  padding: EdgeInsets.zero,
                                ),
                              ],
                            )
                          : null,
                      onSubmitted: (value) {
                        saleExProvider.isTextFieldIsActivated = false;
                        if (saleExProvider.selectedContainer.isNotEmpty &&
                            value.trim().isNotEmpty) {
                          saleExProvider.searchCustomers(
                              saleExProvider.selectedContainer,
                              userId,
                              regionId,
                              saleExProvider.selectedRoute,
                              value.trim());
                        }
                      },
                      onTap: () {
                        saleExProvider.showSearchFilters();
                      },
                      onChanged: (text) {
                        if (text.trim().isEmpty) {
                          saleExProvider.clearAllCustomerSearch();
                        } else {
                          saleExProvider.updateSearchUI();
                        }
                      },
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (saleExProvider.isSearching)
                            IconButton(
                              icon: const Icon(Icons.close, color: blue3F9D),
                              onPressed: () {
                                saleExProvider.clearAllCustomerSearch();
                              },
                            ),
                          IconButton(
                            icon: Icon(
                              Icons.search,
                              color: saleExProvider.searchController.text.trim().isNotEmpty
                                  ? blue3F9D
                                  : grey9B9B,
                            ),
                            onPressed: saleExProvider.searchController.text.trim().isNotEmpty
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    if (saleExProvider.selectedContainer.isEmpty) {
                                      saleExProvider.showSearchFilters();
                                      return;
                                    }
                                    print(userId +
                                        ' FRJKFNRJKF ' +
                                        regionId +
                                        ' nRJKFERF ' +
                                        saleExProvider.selectedRoute);
                                    saleExProvider.searchCustomers(
                                        saleExProvider.selectedContainer,
                                        userId,
                                        regionId,
                                        saleExProvider.selectedRoute,
                                        saleExProvider.searchController.text.trim());
                                  }
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      callNext(
                        CustomersAdvancedSearch(
                          userId: userId,
                          userName: userName,
                          userPhone: userPhone,
                          region: region,
                          regionId: regionId,
                          route: saleExProvider.selectedRoute,
                          fromWhere: 'SALES_EXECUTIVE',
                        ),
                        context,
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xffDEDEDE)),
                      ),
                      child: const Icon(
                        Icons.tune,
                        color: blue3F9D,
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          if (salesExProvider.isTextFieldIsActivated == true)
            if (salesExProvider.selectedContainer.isEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 14, right: 14, bottom: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            salesExProvider.onContainerSelected('Customer'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Customers',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            salesExProvider.onContainerSelected('Building'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Buildings',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              const SizedBox(),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 8),
          //   child: SearchBar_Widget(
          //     label: 'Search',
          //     controller: TextEditingController(),
          //     containerWidget: null,
          //     onChanged: (value) {},
          //     suffixIcon: null,
          //   ),
          // ),
          //
          // /// Only show these containers if no container is selected in the search bar
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //   child: Row(
          //     children: [
          //       Expanded(
          //         child: GestureDetector(
          //           onTap: () {},
          //           child: Container(
          //             padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //             decoration: BoxDecoration(
          //               color: blueF3FF,
          //               borderRadius: BorderRadius.circular(8),
          //             ),
          //             child: Text_Widget(
          //               text: 'Customer',
          //               fontSize: font14,
          //               fontweight: wt400,
          //               color: blue3F9D,
          //             ),
          //           ),
          //         ),
          //       ),
          //       sizedBoxWT10,
          //       Expanded(
          //         child: GestureDetector(
          //           onTap: () {},
          //           child: Container(
          //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //             decoration: BoxDecoration(
          //               color: blueF3FF,
          //               borderRadius: BorderRadius.circular(8),
          //             ),
          //             child: Text_Widget(
          //               text: 'Building',
          //               fontSize: font14,
          //               fontweight: wt400,
          //               color: blue3F9D,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // sizedBoxHT10,

          ///roww
          SizedBox(
            width: width / 1.08,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        size: 12,
                        color: black0000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'Building',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Image(
                        image: AssetImage('assets/icons/stackIcon.png'),
                        width: 12,
                        color: black0000,
                      ),
                      SizedBox(width: 2),
                      Text_Widget(
                        text: 'floor',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 12,
                        color: greenCF08,
                      ),
                      const SizedBox(width: 2),
                      Text_Widget(
                        text: 'New',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.remove_circle,
                        size: 12,
                        color: red30000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'DND',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Image(
                        image: AssetImage('assets/petBottles/petBottleCustomerIcon.png'),
                        width: 13,
                      ),
                      SizedBox(width: 2),
                      Text_Widget(
                        text: 'PET',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),

                sizedBoxWT5,
                // IconTextButton_Widget(
                //   image: 'assets/icons/order.png',
                //   label: 'Phone Orders',
                //   height: height / 24.7,
                //   width: width / 2.9,
                //   backgroundColor: blue8ED0,
                //   onPressed: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => PhoneOrder2Screen(),
                //       ),
                //     );
                //   },
                // ),
              ],
            ),
          ),
          Consumer2<SalesExecutiveProvider, MainProvider>(
              builder: (context15, salesExPro, mainPro, child) {
            return salesExPro.isLoadingCustomers
                ? Image.asset(
                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                    scale: 4.5,
                  )
                : salesExPro.searchAllCustomersList.isEmpty
                    ? SizedBox(
                        height: height / 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // salesExPro.searchController.text.trim().isEmpty
                            //     ? ColorFiltered(
                            //         colorFilter: const ColorFilter.mode(
                            //           Color.fromARGB(255, 250, 248, 248),
                            //           BlendMode.saturation,
                            //         ),
                            //         child: Image.asset(
                            //           "assets/searchScreenBg.png",
                            //           scale: 2.0,
                            //         ),
                            //       )
                            //     : Image.asset(
                            //         "assets/saleExecutive/emptyCustomerLIst.png",
                            //         scale: 1.1,
                            //       ),
                            Text_Widget(
                              text: salesExPro.searchController.text.trim().isEmpty
                                  ? "Search the customers"
                                  : "No customers found",
                              fontSize: font14,
                              fontweight: wt500,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.searchAllCustomersList.length,
                            shrinkWrap: true,
                            itemBuilder: (context85, index) {
                              var item = salesExPro.searchAllCustomersList[index];
                              return InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      return Center(
                                        child: Image.asset(
                                          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                          scale: 4.5,
                                        ),
                                      );
                                    },
                                  );
                                  mainPro.toggleDismiss();
                                  salesExPro.clearPickUpControllers();
                                  CustomerDetailsProvider customDetailPro =
                                      Provider.of<CustomerDetailsProvider>(context,
                                          listen: false);

                                  salesExPro.toggleFOCEdit(false);

                                  salesExPro
                                      .getCustomerDetails(item.customerId)
                                      .then((customerDetailsModel) async {
                                    if (customerDetailsModel != null) {
                                      await customDetailPro
                                          .weeklyAverageConsumption(
                                              item.customerId);
                                      salesExPro.enquiryCustomerFOCBottleCt.text =
                                          customerDetailsModel.focBottlesCount
                                              .toString();
                                      salesExPro.notifyListeners();
                                      //close dialog context
                                      Navigator.of(context).pop();
                                      callNext(
                                          CustomerDetailsScreen(
                                            data: customerDetailsModel,
                                            fromWhere: fromWhere,
                                            addedByName: userName,
                                            addedByPhone: userPhone,
                                            addedById: userId,
                                          ),
                                          context);
                                    } else {
                                      //close dialog context
                                      Navigator.of(context).pop();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  'Customer details not found')));
                                    }
                                  });
                                },
                                child: HomeContainer_Widget(
                                  items: item,
                                ),
                              );
                            },
                          ),
                          if (salesExPro.isLoadingMoreCustomers)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 18),
                              child: Center(
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ),
                          const SizedBox(height: 16),
                        ],
                      );
          }),
        ],
      );
    }));
  }
}
