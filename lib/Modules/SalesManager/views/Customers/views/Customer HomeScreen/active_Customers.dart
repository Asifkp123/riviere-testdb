import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/active_CustomerDeatails.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import '../../../../Widgets/customerCardWidget.dart';

Widget activeCustomers(BuildContext context,String addedRegion,String userName,String userPhone,String userId) {

  final provider = Provider.of<SalesManagerMainProvider>(context);

  return Consumer<SalesManagerMainProvider>(
    builder: (context, provider, _) {
      return provider.customersListSalesManager.isNotEmpty
          ? Expanded(
        child: NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent &&
                provider.hasMoreCustomerData &&
                !provider.isCustomerLoading) {
              provider.getCustomersDetailsSalesManager(addedRegion, isRefresh: false);
            }
            return false;
          },
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: provider.customersListSalesManager.length + (provider.isCustomerLoading ? 1 : 0),
            physics: const ScrollPhysics(),
            itemBuilder: (context, index) {
              if (index == provider.customersListSalesManager.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Center(child: CircularProgressIndicator(color: Colors.blue)),
                );
              }
              final customer = provider.customersListSalesManager[index];
              return Consumer2<SalesExecutiveProvider,MainProvider>(
                  builder: (context23,salesExPro,mainPro,child) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () {
                        salesExPro.clearPickUpControllers();
                        mainPro.toggleDismiss();
                        salesExPro.getCustomerDetailsFromCustomers(customer.customerId!).then((customerDetailsModel) {
                          if (customerDetailsModel != null) {
                            final dateProvider =Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);
                            dateProvider.setDndStatusForCustomer(customerDetailsModel.enableDndStatus!);
                            salesExPro.weeklyAverageConsumption(customerDetailsModel.customerId);
                            callNext(CustomerDetailsScreenForSalesManager(customerData: customerDetailsModel,addedById: userId,addedByPhone: userPhone,addedByName: userName,), context);

                            // if(salesExPro.searchAllCustomersList[index].enquiryStatus!="SALE"){
                            //   callNext(CustomerDetailsScreenForSalesman(customerData: customerDetailsModel,addedById: userId,addedByPhone: userPhone,addedByName: userName,), context);
                            // }else{
                            //   callNext(Salesdetailsscreenforhomescreentabsalescustomers(customerData: customerDetailsModel), context);
                            //   salesExPro.downloadLoaderOff();
                            // }

                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Customer details not found'))
                            );
                          }
                        });



                        // provider.customerName.text = customer.customerName ?? '';
                        // provider.customerMobileNumber.text = customer.customerMobileNumber ?? '';
                        // provider.customerRouteController.text = customer.customerRoute ?? '';
                        // provider.customerFloor.text = customer.customerFloorNumber ?? '';
                        // provider.customerRoomNumber.text = customer.customerRoomNumber ?? '';
                        // provider.customerWhatsappController.text = customer.customerWhatsappNumber ?? '';
                        // provider.customerEmail.text = customer.customerEmail ?? '';
                        // provider.customerLocationController.text = customer.customerLocation ?? '';
                        // provider.customerStreetName.text = customer.customerStreetName ?? '';
                        // provider.customerMainRoad.text = customer.customerMainRoad ?? '';
                        // provider.customerBuildingNameController.text = customer.customerBuildingName ?? '';
                        //
                        // callNext(
                        //   ActiveCustomerDetails(
                        //     customerBuildingName: customer.customerBuildingName ?? '',
                        //     customerEmail: customer.customerEmail ?? '',
                        //     customerFloor: customer.customerFloorNumber ?? '',
                        //     customerLocation: customer.customerLocation ?? '',
                        //     customerMainRoade: customer.customerMainRoad ?? '',
                        //     customerMobileNumber: customer.customerMobileNumber ?? '',
                        //     customerName: customer.customerName ?? '',
                        //     customerRoomNumber: customer.customerRoomNumber ?? '',
                        //     customerRoute: customer.customerRoute ?? '',
                        //     customerStreetName: customer.customerStreetName ?? '',
                        //     customerWhatsAppNumber: customer.customerWhatsappNumber ?? '',
                        //     customerId: customer.customerId ?? '',
                        //     customerRegion: addedRegion ?? '',
                        //     addedBy: addedBy ?? '',
                        //     serviceDay: customer.customerDeliveryDate ?? '',
                        //   ),
                        //   context,
                        // );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          child: EnqueryDetailCardSalesManager(
                            showRedGreenIcon: false,
                            items: customer,
                          ),
                        ),
                      ),
                    ),
                  );
                }
              );
            },
          ),
        ),
      )
          : (provider.isCustomerLoading?Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5):const Text("No customers.."));
    },
  );
}
