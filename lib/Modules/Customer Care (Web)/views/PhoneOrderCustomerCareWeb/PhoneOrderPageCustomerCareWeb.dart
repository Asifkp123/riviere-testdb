import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AddotherProduct_DropDown.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/PaymentType_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/my_functions.dart';
import '../../Widgets/AssignCheckBoxForCustomer.dart';
import '../../modalClass/jobRoles.dart';

class PhoneOrderPage_CustomerCareWeb extends StatelessWidget {
  String region,cusID,docID,routeId;
 bool isEdit;
  PhoneOrderPage_CustomerCareWeb({super.key,required this.region,required this.cusID,required this.docID,
    required this.isEdit, required this.routeId});

  @override
  Widget build(BuildContext context) {
    print(docID+" fvfvkfmvkfmv "+cusID +" M   "+routeId);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<AdminProvider>(builder: (context2, admin, child) {
      return Consumer<CustomerCareWebMainProvider>(
          builder: (context1, value, child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            back(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 17,
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Expanded(
                          child: Text_Widget(
                            text: "PhoneOrder",
                            fontSize: 12,
                            fontweight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT20,
                Container(
                  height: 70,
                  width: 860,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 7, vertical: 13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black45,width: 1),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: TextFormField(
                    controller: value.messageController,
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 12,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Customer Message",
                      hintStyle: TextStyle(color: Colors.black),
                      contentPadding: EdgeInsets.only(top: 0, left: 0),
                    ),

                  ),
                ),


                sizedBoxHT10,

                Container(
                  width: 860,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                  decoration: BoxDecoration(
                      color: const Color(0xffF4F4F4),
                      borderRadius: BorderRadius.circular(23)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      sizedBoxHT5,
                      Row(
                        children: [
                          Text_Widget(
                            text: "Delivery Date",
                            fontSize: font12,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                value.selectedDate != null
                                    ? "${value.selectedDate!.day}/${value.selectedDate!.month}/${value.selectedDate!.year}"
                                    : "Delivery Date",
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2101),
                                  );
                                  if (pickedDate != null) {
                                    value.updateDate(pickedDate);
                                  }
                                },
                                child: const Icon(
                                  Icons.calendar_month,
                                  color: Colors.blue,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Products list......

                      sizedBoxHT5,
                      value.selectedProductsForCC.isNotEmpty
                          ? ListView.builder(
                              shrinkWrap: true,
                              itemCount: value.selectedProductsForCC.length,
                              itemBuilder: (context, index) {
                                final product = value.selectedProductsForCC[index];
                                return Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 12),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: product.productName!,
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            Text_Widget(
                                              text: product.displayPrice,
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT15,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                const Icon(Icons.sell_outlined,
                                                    size: 17),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font12,
                                                  fontweight: wt600,
                                                  color: black1111,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    print(index);
                                                    print("asdasdasdads");
                                                    print(value.selectedProductsForCC.length.toString()+"asdvascasd");
                                                    value.decrement(index);
                                                    value.selectedProducts[index].proQuantity.text =
                                                        value.getCount(index).toStringAsFixed(0); // Sync controller
                                                  },
                                                  child: const CircleAvatar(
                                                    backgroundColor: blueF3FF,
                                                    radius: 12,
                                                    child: Icon(
                                                      Icons.remove,
                                                      color: blue3F9D,
                                                      size: 15,
                                                    ),
                                                  ),
                                                ),
                                                sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                SizedBox(
                                                  width: 50,

                                                  child: TextField(
                                                    controller: value.selectedProducts[index].proQuantity, // Use proQuantity
                                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                                    textAlign: TextAlign.center,
                                                    style:  TextStyle(
                                                      fontSize: font14,
                                                      fontWeight: FontWeight.w500,
                                                      color: black1111,
                                                    ),
                                                    decoration: const InputDecoration(
                                                      border: InputBorder.none,
                                                      contentPadding: EdgeInsets.zero,
                                                    ),
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
                                                    ],
                                                    onChanged: (newValue) {
                                                      final parsedValue = double.tryParse(newValue) ?? 1.0;
                                                      value.updateQuantity(index, parsedValue);
                                                    },
                                                  ),
                                                ),
                                                sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                GestureDetector(
                                                  onTap: () {
                                                    value.increment(index);
                                                    value.selectedProducts[index].proQuantity.text =
                                                        value.getCount(index).toStringAsFixed(0); // Sync controller
                                                  },
                                                  child: const CircleAvatar(
                                                    radius: 12,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      Icons.add,
                                                      color: blue3F9D,
                                                      size: 15,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                          : const Text("No Products"),

                      sizedBoxHT10,
                       AddOtherProductDropDown(region: region,),

                      // Customer message...


                      // urgent botton..........
                      sizedBoxHT20,
                      GestureDetector(
                        onTap: () {
                          value.toggleUrgentOrder();
                        },
                        child: Row(
                          children: [
                            Container(
                              height: 22,
                              width: 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey),
                                color: value.isUrgentOrderSelected
                                    ? Colors.green
                                    : Colors.transparent,
                              ),
                              child: value.isUrgentOrderSelected
                                  ? const Icon(Icons.check,
                                      color: Colors.white, size: 16)
                                  : null,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Very Urgent Order",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      sizedBoxHT20,
                      const PaymentType_Widget(),

                      // Uplode Document....
                      Align(
                        alignment: Alignment.centerLeft,
                        child:

                        value.selectedPhoneOrderImage !=null?
                        InkWell(
                          onTap: () {
                            value.pickTicketImage(context,"phone_order","",0);


                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            height: height / 4,
                            width: width / 2,
                            decoration: BoxDecoration(
                              color: whiteF4F4,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Image.memory(
                              value.selectedPhoneOrderImage!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ):

                        Container(
                          width: width / 2.3,
                          height: height / 13,
                          decoration: BoxDecoration(
                              color: greyF4F4,
                              borderRadius: BorderRadius.circular(15)),
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [


                              InkWell(
                                onTap: () {
                                  value.pickTicketImage(context,"phone_order","",0);

                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 5),
                                  width: width / 5.8,
                                  height: height / 10,
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "Upload Transaction Document",
                                          fontSize: font12,
                                          fontweight: wt500,
                                          color: black1111,
                                        ),
                                        const Icon(
                                          Icons.add_photo_alternate,
                                          color: blue3F9D,
                                          size: 21,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      sizedBoxHT10,
                       const AssigncheckboxforcustomerPhoneOrder(),
                      // Consumer<CustomerCareWebMainProvider>(
                      //     builder: (context1, provider, child) {
                      //     return Align(
                      //       alignment: Alignment.bottomLeft,
                      //         child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
                      //   }
                      // ),

                      sizedBoxHT15,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                back(context);
                              },
                              child: Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurStyle: BlurStyle.outer,
                                      blurRadius: 5

                                    )
                                  ],
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: black0000.withAlpha(20),
                                  ),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Cancel",
                                    fontSize: font11,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          Expanded(
                            child: Consumer<CustomerCareWebMainProvider>(
                              builder: (context1,value1,child) {
                                return value1.addCustomerPhoneOrderLoading?
                                CircularProgressIndicator(color: Colors.blue,):InkWell(
                                  onTap: () {

                                    final selectedJobRoll = value1.fetchPhoneOrderJobRolesList.firstWhere(
                                          (role) => role.isJobRollSelected == true,
                                      orElse: () => JobRolls(
                                        isJobRollSelected: false,
                                        jobRollID: "",
                                        jobRollName: 'No Role',
                                      ),
                                    );

                                    if (!selectedJobRoll.isJobRollSelected) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Please select a job role"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                    else if (value.selectedProducts.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Please add at least one product"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    } else if (value.selectedDate == null || value.selectedDate.toString().isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Please select a date"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    } else if (value.radioVal.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Please select a payment method"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }

                                    // else if (selectedJobRoll.jobRollName == 'Sales Manager' &&
                                    //     value.selectedAgents.isEmpty) {
                                    //   ScaffoldMessenger.of(context).showSnackBar(
                                    //     const SnackBar(
                                    //       content: Text("Please assign to at least one staff"),
                                    //       backgroundColor: Colors.red,
                                    //     ),
                                    //   );
                                    // }
                                    else {
                                      value.addCustomerPhoneOrder(isEdit, docID, cusID, context,routeId);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Order placed successfully"),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                      back(context);
                                    }

                                  },
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.black12,
                                            blurStyle: BlurStyle.outer,
                                            blurRadius: 5

                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Submit",
                                        fontSize: font11,
                                        fontweight: wt600,
                                        color: whiteFFFF,
                                      ),
                                    ),
                                  ),
                                );
                              }
                            ),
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
      });
    });
  }
}
class AssigncheckboxforcustomerPhoneOrder extends StatelessWidget {
  const AssigncheckboxforcustomerPhoneOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchPhoneOrderJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.fetchPhoneOrderJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchPhoneOrderJobRolesList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j),
                    if (j < 4 && (i + j + 1) < provider.fetchPhoneOrderJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: provider.fetchPhoneOrderJobRolesList[index].isJobRollSelected,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) async {
              if (newValue == true) {

                provider.selectSingleRolePhoneOrder(index);

                // print("vmbjdd "+provider.fetchPhoneOrderJobRolesList[index].jobRollID.toString());// Call method to select only this role
              }
            },
          ),
        ),
        Text_Widget(
          text: provider.fetchPhoneOrderJobRolesList[index].jobRollName,
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}
