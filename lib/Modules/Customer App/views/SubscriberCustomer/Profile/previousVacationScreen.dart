
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/youAreOnVactionScreen.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';
import 'markVacationScreen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';


class PreviousVacationScreen extends StatelessWidget {
  String customerId;
   PreviousVacationScreen({super.key,required this.customerId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<String> fromDate = [
      "22-11-2024",
      "22-11-2024",
      "22-11-2024",
      "22-11-2024",
    ];
    List<String> toDate = [
      "10-12-2024",
      "10-12-2024",
      "10-12-2024",
      "10-12-2024",
    ];
    List<String> currentDate = [
      "06-07-2024",
      "06-07-2024",
      "06-07-2024",
      "06-07-2024",
    ];
    List<String> days = [
      "19 Days",
      "19 Days",
      "19 Days",
      "19 Days",
    ];
    List<String> time = [
      "04:37 PM",
      "04:37 PM",
      "04:37 PM",
      "04:37 PM",
    ];

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Previous Vacations',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Consumer<CustomerProvider>(
                        builder: (context,custPro,_) {
                        return custPro.customerVacationLoader?
                        Center(child: CircularProgressIndicator()):
                        custPro.vacationModelList.isEmpty?Center(child: Text('No Vacation Available')):
                          ListView.builder(
                          itemCount: custPro.vacationModelList.length,
                          shrinkWrap: true,
                          physics: ScrollPhysics(),
                          itemBuilder: (context, index) {
                            var item = custPro.vacationModelList[index];
                            bool isEditable = item.endDate != null && custPro.canEditVacation(item.endDate!);

                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Container(
                                height: height / 8,
                                width: width,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: whiteF1F1),
                                  boxShadow: [
                                    BoxShadow(
                                      color: whiteF1F1,
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // First column
                                    Row(mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 10,left: 10),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [

                                              Text_Widget(
                                                text: "${ DateFormat('dd-MM-yyyy').format(item.startDate!)} to ${ DateFormat('dd-MM-yyyy').format(item.endDate!)}",
                                                fontSize: 13,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              isEditable? Padding(
                                                padding: const EdgeInsets.only(bottom: 8.0),
                                                child: Consumer<CustomerProvider>(
                                                    builder: (context,custPro,_) {
                                                      return InkWell(
                                                          onTap:(){
                                                            custPro.fetchSingleVacation(item);
                                                            callNext(MarkVacationScreen(docId: item.vacationId, isEdit: true,), context);
                                                          },
                                                          child: Icon(Icons.edit_calendar_outlined,color: greyF6F6E,size: 23,));
                                                    }
                                                ),
                                              ):SizedBox(),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 10),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Container(
                                                // height: height / 20,
                                                // width: width / 4.5,
                                                padding:EdgeInsets.symmetric(horizontal:10,vertical: 7),
                                                decoration: BoxDecoration(
                                                  color: greyEDED,
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "${item.vacationDays.toString()} days",
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w600,
                                                    color: blue3F9D,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Text_Widget(
                                                text: item.addedDate != null
                                                    ? DateFormat('dd-MM-yyyy hh:mm a').format(item.addedDate!)
                                                    : "",
                                                fontSize: 12,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                    // Second column

                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child:  Consumer<CustomerProvider>(
            builder: (context,custPro,_) {
            return RoundedBlueButton(
              width: width,
              text: "Mark Vacation",
              onPressed: () {
                custPro.clearCustomerMessage();
                callNextReplacement(MarkVacationScreen(docId:'', isEdit: false,), context);
                // callNext(YouAreOnVacationScreen(customerId: customerId,), context);
              },
            );
          }
        ),
      ),
    );
  }
}
