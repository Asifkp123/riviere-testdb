import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/serviceAgreementController.dart';

import '../views/customerAdvancedSearch/customersAdvancedSearch.dart';

class SalesmanCustomersList extends StatelessWidget {
  String userId, userName, userPhone, region, regionId, route, fromWhere;
  SalesmanCustomersList(
      {super.key,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.region,
      required this.regionId,
      required this.route,
      required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context34, saleExProvider, child) {
                    return Row(
                      children: [
                        Expanded(
                          child: SearchBar_Widget(
                            label: 'Search',
                            controller: saleExProvider.searchController,
                            readOnly: saleExProvider.selectedContainer.isEmpty
                                ? true
                                : false,
                            textInputAction: TextInputAction.search,
                            containerWidget: saleExProvider
                                    .selectedContainer.isNotEmpty
                                ? Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      sizedBoxWT5,
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text_Widget(
                                          text:
                                              saleExProvider.selectedContainer,
                                          fontSize: font14,
                                          fontweight: wt400,
                                          color: blue3F9D,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close,
                                            color: blue3F9D),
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
                              if (saleExProvider
                                      .selectedContainer.isNotEmpty &&
                                  value.trim().isNotEmpty) {
                                saleExProvider.searchCustomers(
                                    saleExProvider.selectedContainer,
                                    userId,
                                    regionId,
                                    route,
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
                                    icon: const Icon(Icons.close,
                                        color: blue3F9D),
                                    onPressed: () {
                                      saleExProvider.clearAllCustomerSearch();
                                    },
                                  ),
                                IconButton(
                                  icon: Icon(
                                    Icons.search,
                                    color: saleExProvider
                                            .searchController.text
                                            .trim()
                                            .isNotEmpty
                                        ? blue3F9D
                                        : grey9B9B,
                                  ),
                                  onPressed: saleExProvider
                                          .searchController.text
                                          .trim()
                                          .isNotEmpty
                                      ? () {
                                          FocusScope.of(context).unfocus();
                                          if (saleExProvider
                                              .selectedContainer.isEmpty) {
                                            saleExProvider.showSearchFilters();
                                            return;
                                          }
                                          saleExProvider.searchCustomers(
                                              saleExProvider.selectedContainer,
                                              userId,
                                              regionId,
                                              route,
                                              saleExProvider
                                                  .searchController.text
                                                  .trim());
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
                                route: route,
                                fromWhere: fromWhere,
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
                              border:
                                  Border.all(color: const Color(0xffDEDEDE)),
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
                Consumer<SalesExecutiveProvider>(
                    builder: (context, saleExPro, _) {
                  if (saleExPro.isTextFieldIsActivated == true &&
                      saleExPro.selectedContainer.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 14, right: 14, bottom: 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  saleExPro.onContainerSelected('Customer'),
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
                                  saleExPro.onContainerSelected('Building'),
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
                    );
                  }
                  return const SizedBox();
                }),
              ],
            ),
          ),
          Consumer2<SalesExecutiveProvider, MainProvider>(
              builder: (context23, salesExPro, mainPro, child) {
            if (salesExPro.isLoadingCustomers) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Image.asset(
                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                    scale: 4.5,
                  ),
                ),
              );
            }

            if (salesExPro.searchAllCustomersList.isEmpty) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: SizedBox(
                  height: height / 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                              // Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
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
                              //     :
                              // Image.asset(
                              //         "assets/saleExecutive/emptyCustomerLIst.png",
                              //         scale: 1.2,
                              //       ),
                      Text_Widget(
                        text: salesExPro.searchController.text.trim().isEmpty
                            ? "Search the customers"
                            : "No Customers yet!",
                        fontSize: font14,
                        fontweight: wt500,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              );
            }

            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              sliver: SliverList.separated(
                itemCount: salesExPro.searchAllCustomersList.length +
                    (salesExPro.isLoadingMoreCustomers ? 1 : 0),
                itemBuilder: (context62, index) {
                  if (index == salesExPro.searchAllCustomersList.length) {
                    return const Padding(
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
                    );
                  }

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

                      salesExPro.clearPickUpControllers();
                      mainPro.toggleDismiss();
                      salesExPro.setFollowupNotRequired(false);

                      salesExPro
                          .getCustomerDetailsFromCustomers(salesExPro
                              .searchAllCustomersList[index]
                              .customerId)
                          .then((customerDetailsModel) {
                        if (customerDetailsModel != null) {
                          final dateProvider = Provider.of<
                                  ServiceAgreementProviderForSalesMan>(
                              context,
                              listen: false);
                          salesExPro.weeklyAverageConsumption(
                              customerDetailsModel.customerId);
                          dateProvider.setDndStatusForCustomer(
                              customerDetailsModel.enableDndStatus!);
                          salesExPro.enquiryCustomerFOCBottleCt.text =
                              customerDetailsModel.focBottlesCount.toString();
                          salesExPro.notifyListeners();
                          salesExPro.toggleFOCEdit(false);

                          //close dialog context
                          Navigator.of(context).pop();

                          callNext(
                              CustomerDetailsScreenForSalesman(
                                customerData: customerDetailsModel,
                                addedById: userId,
                                addedByPhone: userPhone,
                                addedByName: userName,
                                fromWhere: fromWhere,
                              ),
                              context);

                                        // if(salesExPro.searchAllCustomersList[index].enquiryStatus!="SALE"){
                                        //   callNext(CustomerDetailsScreenForSalesman(customerData: customerDetailsModel,addedById: userId,addedByPhone: userPhone,addedByName: userName,), context);
                                        // }else{
                                        //   callNext(Salesdetailsscreenforhomescreentabsalescustomers(customerData: customerDetailsModel), context);
                                        //   salesExPro.downloadLoaderOff();
                                        // }
                        } else {
                          //close dialog context
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Customer details not found')));
                        }
                      });
                    },
                    child: SalesManCustomerDetailCard(
                      customerData: salesExPro.searchAllCustomersList[index],
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                  height: 14,
                ),
              ),
            );
          }),
          const SliverToBoxAdapter(
            child: SizedBox(height: 16),
          ),
        ],
      ),
    );
  }
}
//