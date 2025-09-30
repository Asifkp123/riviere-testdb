import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../widgets/CustomerDetailCardForEnquiries.dart';
import 'FollowUpListCustomer.dart';

class SalesmanFollowupList extends StatelessWidget {
  String userId,userName,userPhone,region,regionId,route;
  SalesmanFollowupList({super.key,required this.userId,required this.userName,
    required this.userPhone,required this.region,required this.regionId,required this.route,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ListView(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Building Icon and Text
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
              width: 7,
            ),

            SizedBox(
              child: Row(
                children: [
                  const Image(
                    image: AssetImage('assets/icons/stackIcon.png'),
                    width: 12,
                    color: black0000,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'floor',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 7,
            ),

            SizedBox(
              child: Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 12,
                    color: greenCF08,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'New',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 7,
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
            )),
          ],
        ),
        Consumer<SalesExecutiveProvider>(
            builder: (context12,salesExPro,child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                child: SearchBar_Widget(
                  label: 'Search',
                  controller: salesExPro.homeSearchController,
                  onChanged: (text) {
                    salesExPro.searchEnquiriesList(text,'Follow-Up');
                  },
                  suffixIcon: salesExPro.isSearching
                      ? IconButton(
                    icon: const Icon(Icons.close, color: blue3F9D),
                    onPressed: () {
                      salesExPro.clearTextField();
                    },
                  )
                      : null,
                ),
              );
            }),

        Row(
          children: [
            Consumer<SalesExecutiveProvider>(
                builder: (context32,salesExProvider,child) {
                  return Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: (){
                        print("clicked first culndedd");
                        selectDateDialogue(
                          context: context,
                          lastDate: DateTime.now(),
                          firstDate: DateTime(2015),
                          initialDate:DateTime.now() ,
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) async {
                            salesExProvider.setSmHomeFromDate(selectedDate);
                            DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                            DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                            salesExProvider.fetchEnquiries(userId, 'FOLLOW_UP', regionId,route, firstDate, endDate);

                          },
                        );
                      },
                      child: Container(
                        height:height/17.5,
                        // width: width/2.2,/
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        // margin: const EdgeInsets.symmetric(horizontal: 15),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color:whiteFFFF,
                        ),

                        child:Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text:salesExProvider.customerFromDateCt.text.isNotEmpty?salesExProvider.customerFromDateCt.text:"From Date", fontSize: font13),
                            const SizedBox(width: 7,),
                            const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                          ],
                        ),

                      ),
                    ),
                  );
                }
            ),
            sizedBoxWT15,
            Consumer<SalesExecutiveProvider>(
                builder: (context32,salesExProv,child) {
                  return Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: (){
                        selectDateDialogue(
                          context: context,
                          lastDate:  DateTime(2100),
                          firstDate: DateTime(2015),
                          initialDate:DateTime.now() ,
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) async {
                            print("vnhjfvuduvbuyd ${salesExProv.smHomeFromDateTime}");
                            if(salesExProv.smHomeFromDateTime!=null){
                              // if (!selectedDate.isBefore(salesExProv.smHomeFromDateTime!)) {
                                DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                salesExProv.setSmHomeToDate(selectedDate);
                                salesExProv.fetchEnquiries(userId,"FOLLOW_UP",regionId,route,salesExProv.smHomeFromDateTime,endDate);
                              // }else{
                              //   showSnackbar(context,"Please select a To Date that is after the From Date");
                              // }
                            }else{
                              showSnackbar(context,"Please select from Date");
                            }

                          },
                        );
                      },
                      child: Container(
                        height:height/17.5,
                        // width: width/2.2,/
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        // margin: const EdgeInsets.symmetric(horizontal: 15),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color:whiteFFFF,
                        ),

                        child:Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text:salesExProv.customerToDateCt.text.isNotEmpty?salesExProv.customerToDateCt.text:"To Date", fontSize: font13),
                            const SizedBox(width: 7,),
                            const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                          ],
                        ),

                      ),
                    ),
                  );
                }
            ),
          ],
        ),
        const SizedBox(height: 8,),
        Consumer2<SalesExecutiveProvider,MainProvider>(
            builder: (context23,salesExPro,mainPro,child) {
              return salesExPro.isHomeListLoading?
              Image.asset('assets/loading.gif', scale: 4.5,):
              salesExPro.filterEnquiriesList.isEmpty&&salesExPro.followedUpEnquiriesList.isEmpty?SizedBox(
                height: height/2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
                    Text_Widget(
                      text: "No FollowUp yet!",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ],
                ),
              ):
             ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                 itemCount: salesExPro.filterEnquiriesList.length,
               separatorBuilder: (context, index) => const SizedBox(height: 14,),
                itemBuilder: (context45, index) {
                  var item =salesExPro.filterEnquiriesList[index];
                  return InkWell(
                    onTap: () {
                      salesExPro.clearPickUpControllers();
                      mainPro.toggleDismiss();
                      salesExPro.getCustomerDetailsFromEnquiries(item.enquiryId).then((customerDetailsModel) {
                        if (customerDetailsModel != null) {
                          if(item.customerCategory=="Watchman"){
                            salesExPro.fetchFocRequestStatus(customerDetailsModel.customerId);
                          }
                          callNext(EnquiryCustomerDetailsScreen(customerData: customerDetailsModel,userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId, fromWhere: 'UPDATE', fromTasks: '', taskId: '',), context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Customer details not found'))
                          );
                        }
                      });
                    },
                    child: FollowUpHomeContainerCustomer_Widget(
                      customerData:item),
                  );
                }
                );
          }
        ),
        const SizedBox(height: 6,),
        Consumer<SalesExecutiveProvider>(
            builder: (context58,provider,child) {
              return provider.followedUpEnquiriesList.isEmpty?
              const SizedBox.shrink():
              const Align(
                  alignment:Alignment(-0.88,0),
                  child: Text_Widget(text: 'Followed up', fontSize: 19,fontweight: FontWeight.w600,color: black4D,));
            }
        ),
        sizedBoxHT10,
        Consumer2<SalesExecutiveProvider,MainProvider>(
            builder: (context58,provider,mainPro,child) {
              return provider.followedUpEnquiriesList.isEmpty?
              const SizedBox.shrink():
              ListView.builder(
                  itemCount: provider.followedUpEnquiriesList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context56, index) {
                    var item=provider.followedUpEnquiriesList[index];
                    return InkWell(
                      onTap: () {
                        provider.clearPickUpControllers();
                        mainPro.toggleDismiss();
                        provider.getCustomerDetailsFromEnquiries(item.enquiryId).then((customerDetailsModel) {
                          if (customerDetailsModel != null) {
                            if(item.customerCategory=="Watchman"){
                              provider.fetchFocRequestStatus(customerDetailsModel.customerId);
                            }
                            callNext(EnquiryCustomerDetailsScreen(customerData: customerDetailsModel,userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId, fromWhere: 'EDIT', fromTasks: '', taskId: '',), context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Customer details not found'))
                            );
                          }
                        });
                      },
                      child: FollowUpHomeContainerCustomer_Widget(
                        customerData: item,
                      ),
                    );
                  });
            }
        ),
      ],
    );
  }
}
