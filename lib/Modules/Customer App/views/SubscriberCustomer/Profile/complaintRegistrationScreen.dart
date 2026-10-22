import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';
import '../PreviousComplaints/PreviousComplaintPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterComplaintScreen extends StatefulWidget {
  final CustomerDetailsModel customerData;

  const RegisterComplaintScreen({
    Key? key,
    required this.customerData,
  }) : super(key: key);

  @override
  State<RegisterComplaintScreen> createState() => _RegisterComplaintScreenState();
}

class _RegisterComplaintScreenState extends State<RegisterComplaintScreen> {
  String selectedComplaint = "";
  String selectedBottleProductId = "";
  String selectedWaterQualityIssue = "";
  String selectedBottleQualityIssue = "";
  String selectedDeliveryProblem = "";
  String selectedSalesmanBehaviorIssue = "";
  String selectedSubscriptionIssue = "";
  String selectedCoolerProblem = "";
  String selectedBottleDispenserIssueStr = "";
  int bottleCount = 0;
  String? selectedBottleType = '';
  String? selectedSubIssue = '';

  final TextEditingController complaintDetailsController = TextEditingController();

  late double height;
  late double width;

  // Reusable complaint type selector
  Widget buildSelectableComplaintType(String complaint) {
    bool isSelected = selectedComplaint == complaint;
    return InkWell(
      onTap: () {
        setState(() {
          selectedComplaint = complaint;
          selectedBottleType = '';
          selectedWaterQualityIssue = '';
          selectedBottleQualityIssue = '';
          selectedDeliveryProblem = '';
          selectedSalesmanBehaviorIssue = '';
          selectedSubscriptionIssue = '';
          selectedCoolerProblem = '';
          selectedBottleDispenserIssueStr = '';
          selectedSubIssue = '';
          bottleCount = 0;
          selectedBottleProductId = "";
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(
              text: complaint,
              fontSize: 14,
              fontweight: wt400,
              color: black1111,
            ),
            const SizedBox(width: 8),
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(color: blue3F9D, width: 1),
                shape: BoxShape.circle,
                color: isSelected ? blue3F9D : Colors.transparent,
              ),
            )
          ],
        ),
      ),
    );
  }

  // Sub-issue options
  Widget buildWaterQualityOption(String issue) {
    bool isSelected = selectedWaterQualityIssue == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedWaterQualityIssue = issue;
        selectedSubIssue = issue;
      });
    });
  }

  Widget buildBottleQualityOption(String issue) {
    bool isSelected = selectedBottleQualityIssue == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedBottleQualityIssue = issue;
        selectedSubIssue = issue;
      });
    });
  }

  Widget buildDeliveryProblemOption(String issue) {
    bool isSelected = selectedDeliveryProblem == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedDeliveryProblem = issue;
        selectedSubIssue = issue;
      });
    });
  }

  Widget buildSubscriptionIssueOption(String issue) {
    bool isSelected = selectedSubscriptionIssue == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedSubscriptionIssue = issue;
        selectedSubIssue = issue;
      });
    });
  }

  Widget buildCoolerProblemOption(String issue) {
    bool isSelected = selectedCoolerProblem == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedCoolerProblem = issue;
        selectedSubIssue = issue;
      });
    });
  }

  Widget buildBottleDispenserOption(String issue) {
    bool isSelected = selectedBottleDispenserIssueStr == issue;
    return buildSubOption(issue, isSelected, () {
      setState(() {
        selectedBottleDispenserIssueStr = issue;
        selectedSubIssue = issue;
      });
    });
  }

  // Generic sub-option builder to reduce repetition
  Widget buildSubOption(String text, bool isSelected, VoidCallback onTap) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: text,
            fontSize: 14,
            fontweight: wt400,
            color: black1111,
          ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(color: blue3F9D, width: 1),
                shape: BoxShape.circle,
                color: isSelected ? blue3F9D : Colors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    complaintDetailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);

    bool isReplacementSelected = selectedComplaint == 'Replacement';
    bool isQualitySelected = selectedComplaint == 'Quality';
    bool isServiceSelected = selectedComplaint == 'Service Issue';
    // bool isEquipmentIssueSelected = selectedComplaint == 'Equipment Issue';
    bool isSupportAgentSelected = selectedComplaint == 'Support Agent';
    bool isOtherSelected = selectedComplaint == 'Other';

    bool isWaterQualitySelected = selectedBottleType == 'Water Quality';
    bool isBottleQualitySelected = selectedBottleType == 'Bottle Quality';
    bool isDeliveryProblemsSelected = selectedBottleType == 'Delivery Problems';
    bool isSalesmanBehaviorSelected = selectedBottleType == 'Salesman Behavior';
    bool isSubscriptionIssuesSelected = selectedBottleType == 'Subscription Issues';
    bool isCoolerProblemsSelected = selectedBottleType == 'Cooler Problems';
    bool isBottleDispenserSelected = selectedBottleType == 'Bottle Dispenser Issues';

    return Scaffold(
      backgroundColor: whiteF1F1,
      appBar:  AppBar(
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
          'Complaint Registration',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
        backgroundColor: Colors.grey.withOpacity(0.10),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Image.asset(
                  // "assets/gif/complaintReg.gif",
                  "assets/gif/complaintReg-ezgif.com-gif-to-webp-converter.webp",
                  scale: 7,
                ),
              ),
              sizedBoxHT10,
              Consumer<CustomerProvider>(
                builder: (context1,custPro,_) {
                  return InkWell(
                    onTap: () async {
                      if(custPro.isLoadingComplaints){
                        return;
                      }
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      String? custId = prefs.getString("customerId");
                      custPro.fetchCustomerComplaints(custId!);
                      callNext(PreviousCustomerComplaintPage(), context);
                    },
                    child: Container(
                      height: height / 16,
                      width: width / 2.2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteFFFF),
                        boxShadow: [
                          BoxShadow(
                            color: whiteEBEB,
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Previous Complaints",
                          fontSize: 12,
                          fontweight: FontWeight.w600,
                          color: blue3F9D,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                }
              ),
              sizedBoxHT10,
              Container(
                height: height / 15,
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: whiteFFFF),
                  boxShadow: [
                    BoxShadow(
                      color: whiteEBEB,
                      blurRadius: 6,
                      spreadRadius: -0.25,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Text_Widget(
                    text:
                    "Click on Previous History to view previously \nregistered complaints.",
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: black1111,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              sizedBoxHT16,
              Consumer<CustomerProvider>(
                  builder: (context1, custPro, _) {
                  return InkWell(
                    onTap: () {
                      custPro.showImagePickerBottomSheet(context, "complaint");
                    },
                    child: Container(
                      height: height / 7,
                      width: 120,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteFFFF),
                        boxShadow: [
                          BoxShadow(
                            color: whiteEBEB,
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Consumer<CustomerProvider>(
                        builder: (context1, provider, _) {
                          // ✅ IMAGE SELECTED
                          if (provider.compressedComplaintImage != null) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                provider.compressedComplaintImage!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            );
                          }

                          // ❌ NO IMAGE → DEFAULT UI
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/add_photo_alternate.png",
                                scale: 4,
                              ),
                              const SizedBox(height: 6),
                              Text_Widget(
                                text: "Upload Photo",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  );
                }
              ),

              sizedBoxHT16,
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  buildSelectableComplaintType('Quality'),
                  buildSelectableComplaintType('Service Issue'),
                  // buildSelectableComplaintType('Equipment Issue'),
                  buildSelectableComplaintType('Support Agent'),
                  // buildSelectableComplaintType('Replacement'),
                  buildSelectableComplaintType('Other'),
                ],
              ),

              // Replacement Section
              if (isReplacementSelected || isQualitySelected) ...[
                sizedBoxHT10,
                const Text_Widget(text: 'Select Replacement Product', fontSize: 11),
                sizedBoxHT10,

                if (widget.customerData.fiveGallonBottle != null)
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedBottleType = "Five Gallon Bottle";
                            selectedBottleProductId = exe.fiveGallonList.isNotEmpty
                                ? exe.fiveGallonList.first.productId
                                : '';
                          });
                        },
                        child: Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(text: "Five Gallon Bottle", fontSize: 14, fontweight: wt400, color: black1111),
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  border: Border.all(color: blue3F9D, width: 1),
                                  shape: BoxShape.circle,
                                  color: selectedBottleType == "Five Gallon Bottle" ? blue3F9D : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          children: [
                            Text_Widget(text: 'Bottle Count', fontSize: 14, fontweight: wt400, color: black1111),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => setState(() => bottleCount = bottleCount > 0 ? bottleCount - 1 : 0),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(color: blueF3FF, shape: BoxShape.circle),
                                child: const Icon(Icons.remove, size: 20),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text_Widget(text: '$bottleCount', fontSize: 17, fontweight: wt400, color: black1111),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => setState(() => bottleCount++),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(color: blueF3FF, shape: BoxShape.circle),
                                child: const Icon(Icons.add),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                // ...widget.customerData.products.entries.map((entry) {
                //   final product = entry.value as ProductsModel;
                //   if (product.productCategory == 'Pet Bottles' ||
                //       product.productCategory == 'Others' ||
                //       product.productName == 'Cup Holder' ||
                //       product.productName == '4 Gallon Bottle') {
                //     return const SizedBox.shrink();
                //   }
                //   final isSelected = selectedBottleType == product.productName;
                //   return Column(
                //     children: [
                //       sizedBoxHT10,
                //       InkWell(
                //         onTap: () {
                //           setState(() {
                //             selectedBottleType = product.productName;
                //             selectedBottleProductId = product.productId;
                //           });
                //         },
                //         child: Container(
                //           width: width,
                //           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: whiteFFFF),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               Text_Widget(text: product.productName, fontSize: 14, fontweight: wt400, color: black1111),
                //               Container(
                //                 width: 16,
                //                 height: 16,
                //                 decoration: BoxDecoration(
                //                   border: Border.all(color: blue3F9D, width: 1),
                //                   shape: BoxShape.circle,
                //                   color: isSelected ? blue3F9D : Colors.transparent,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   );
                // }).toList(),
                //
                // if (widget.customerData.products.isEmpty)
                //   const Padding(
                //     padding: EdgeInsets.only(top: 10),
                //     child: Text_Widget(text: 'No products available for replacement', fontSize: 12, color: Colors.red),
                //   ),
              ],

              // Quality Issues
              if (isQualitySelected) ...[
                sizedBoxHT10,
                const Text_Widget(text: 'Select Quality Issue Type', fontSize: 11),
                sizedBoxHT10,
                // Water Quality
                InkWell(
                  onTap: () => setState(() => selectedBottleType = 'Water Quality'),
                  child: typeOption('Water Quality', isWaterQualitySelected),
                ),
                sizedBoxHT10,
                // Bottle Quality
                InkWell(
                  onTap: () => setState(() => selectedBottleType = 'Bottle Quality'),
                  child: typeOption('Bottle Quality', isBottleQualitySelected),
                ),
                if (isWaterQualitySelected) ...[
                  sizedBoxHT10,
                  const Text_Widget(text: 'Select Water Quality Issue', fontSize: 11),
                  sizedBoxHT10,
                  buildWaterQualityOption('Taste'),
                  sizedBoxHT10,
                  buildWaterQualityOption('Odor'),
                  sizedBoxHT10,
                  buildWaterQualityOption('Contamination'),
                ],
                if (isBottleQualitySelected) ...[
                  sizedBoxHT10,
                  const Text_Widget(text: 'Select Bottle Quality Issue', fontSize: 11),
                  sizedBoxHT10,
                  buildBottleQualityOption('Leakage'),
                  sizedBoxHT10,
                  buildBottleQualityOption('Damaged Bottle'),
                ],
              ],

              // Service Issues
              if (isServiceSelected) ...[
                sizedBoxHT10,
                const Text_Widget(text: 'Select Service issue', fontSize: 11),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Delivery Problems'), child: typeOption('Delivery Problems', isDeliveryProblemsSelected)),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Subscription Issues'), child: typeOption('Subscription Issues', isSubscriptionIssuesSelected)),
                if (isDeliveryProblemsSelected) ...[
                  sizedBoxHT10,
                  const Text_Widget(text: 'Select Delivery Problem', fontSize: 11),
                  sizedBoxHT10,
                  buildDeliveryProblemOption('late delivery'),
                  sizedBoxHT10,
                  buildDeliveryProblemOption('missed delivery'),
                ],
                if (isSubscriptionIssuesSelected) ...[
                  sizedBoxHT10,
                  const Text_Widget(text: 'Select Subscription Issue', fontSize: 11),
                  sizedBoxHT10,
                  buildSubscriptionIssueOption('incorrect billing'),
                  sizedBoxHT10,
                  buildSubscriptionIssueOption('plan mismatch'),
                ],
              ],

              // Equipment Issues
              // if (isEquipmentIssueSelected) ...[
              //   sizedBoxHT10,
              //   const Text_Widget(text: 'Select Equipment Issue Type', fontSize: 11),
              //   sizedBoxHT10,
              //   InkWell(onTap: () => setState(() => selectedBottleType = 'Cooler Problems'), child: typeOption('Cooler Problems', isCoolerProblemsSelected)),
              //   sizedBoxHT10,
              //   InkWell(onTap: () => setState(() => selectedBottleType = 'Bottle Dispenser Issues'), child: typeOption('Bottle Dispenser Issues', isBottleDispenserSelected)),
              //   if (isCoolerProblemsSelected) ...[
              //     sizedBoxHT10,
              //     const Text_Widget(text: 'Select Cooler Problem', fontSize: 11),
              //     sizedBoxHT10,
              //     buildCoolerProblemOption('not cooling'),
              //     sizedBoxHT10,
              //     buildCoolerProblemOption('leakage'),
              //   ],
              //   if (isBottleDispenserSelected) ...[
              //     sizedBoxHT10,
              //     const Text_Widget(text: 'Select Bottle Dispenser Issue', fontSize: 11),
              //     sizedBoxHT10,
              //     buildBottleDispenserOption('malfunctioning parts'),
              //     sizedBoxHT10,
              //     buildBottleDispenserOption('not dispensing water'),
              //   ],
              // ],

              // Support Agent Issues
              if (isSupportAgentSelected) ...[
                sizedBoxHT10,
                const Text_Widget(text: 'Select Support Agent Issue', fontSize: 11),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Rude Behavior'), child: typeOption('Rude Behavior', selectedBottleType == 'Rude Behavior')),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Issue Not Resolved'), child: typeOption('Issue Not Resolved', selectedBottleType == 'Issue Not Resolved')),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Delayed Response'), child: typeOption('Delayed Response', selectedBottleType == 'Delayed Response')),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Gave Incorrect Information'), child: typeOption('Gave Incorrect Information', selectedBottleType == 'Gave Incorrect Information')),
                sizedBoxHT10,
                InkWell(onTap: () => setState(() => selectedBottleType = 'Ignored Complaint'), child: typeOption('Ignored Complaint', selectedBottleType == 'Ignored Complaint')),
              ],

              if (isOtherSelected) ...[
                sizedBoxHT10,
                const Text_Widget(text: 'Any additional complaints that do not fit into the above categories.', fontSize: 11),
              ],

              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(color: whiteFFFF, borderRadius: BorderRadius.circular(14)),
                child: TextField(
                  controller: complaintDetailsController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Brief the Complaint",
                    hintStyle: TextStyle(color: grey5454, fontWeight: wt400, fontSize: 14),
                    border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8.0)),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
              ),

              sizedBoxHT20,

              Row(
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Consumer2<SalesManProvider,CustomerProvider>(
                      builder: (context, value,custPro, child) {
                        return PrimaryButton_Widget(
                          text: 'Submit',
                          onPressed: () async {
                            // Validation
                            bool isValid = true;
                            String errorMessage = 'Please fill in all required fields';
                            // Basic validation
                            if (selectedComplaint.isEmpty) {
                              isValid = false;
                              errorMessage = 'Please select a complaint type';
                            }
                            if (complaintDetailsController.text.isEmpty) {
                              isValid = false;
                              errorMessage = 'Please enter complaint details';
                            }
                            // Specific validations
                            if (isReplacementSelected && (selectedBottleType == null ||
                                selectedBottleType!.isEmpty || bottleCount == 0)) {
                              isValid = false;
                              errorMessage = 'Please select a replacement product and count';
                            }
                            if (isQualitySelected) {
                              if (selectedBottleType == null || selectedBottleType!.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select a quality issue type';
                              } else if (isWaterQualitySelected && selectedWaterQualityIssue.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select one water quality issue';
                              } else if (isBottleQualitySelected && selectedBottleQualityIssue.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select one bottle quality issue';
                              }
                            }
                            if (isServiceSelected) {
                              if (selectedBottleType == null || selectedBottleType!.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select a service issue type';
                              } else if (isDeliveryProblemsSelected && selectedDeliveryProblem.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select one delivery problem';
                              } else if (isSalesmanBehaviorSelected && selectedSalesmanBehaviorIssue.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select one salesman behavior issue';
                              } else if (isSubscriptionIssuesSelected && selectedSubscriptionIssue.isEmpty) {
                                isValid = false;
                                errorMessage = 'Please select one subscription issue';
                              }
                            }
                            // if (isEquipmentIssueSelected) {
                            //   if (selectedBottleType == null || selectedBottleType!.isEmpty) {
                            //     isValid = false;
                            //     errorMessage = 'Please select an equipment issue type';
                            //   } else if (isCoolerProblemsSelected && selectedCoolerProblem.isEmpty) {
                            //     isValid = false;
                            //     errorMessage = 'Please select one cooler problem';
                            //   } else if (isBottleDispenserSelected && selectedBottleDispenserIssueStr.isEmpty) {
                            //     isValid = false;
                            //     errorMessage = 'Please select one bottle dispenser issue';
                            //   }
                            // }
                            if (isSupportAgentSelected && (selectedBottleType == null || selectedBottleType!.isEmpty)) {
                              isValid = false;
                              errorMessage = 'Please select one support agent issue';
                            }

                            if (!isValid) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
                              );
                              return;
                            }

                            // Show loading
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const Center(child: CircularProgressIndicator()),
                            );

                            Map<String, dynamic> additionalData = {};
                            if (isWaterQualitySelected) {
                              additionalData['waterQualityIssue'] = selectedWaterQualityIssue;
                            }
                            if (isBottleQualitySelected) {
                              additionalData['bottleQualityIssue'] = selectedBottleQualityIssue;
                            }
                            if (isDeliveryProblemsSelected) {
                              additionalData['deliveryProblem'] = selectedDeliveryProblem;
                            }
                            if (isSalesmanBehaviorSelected) {
                              additionalData['salesmanBehaviorIssue'] = selectedSalesmanBehaviorIssue;
                            }
                            if (isSubscriptionIssuesSelected) {
                              additionalData['subscriptionIssue'] = selectedSubscriptionIssue;
                            }
                            if (isCoolerProblemsSelected) {
                              additionalData['coolerProblem'] = selectedCoolerProblem;
                            }
                            if (isBottleDispenserSelected) {
                              additionalData['bottleDispenserIssue'] = selectedBottleDispenserIssueStr;
                            }
                            if (isSupportAgentSelected) {
                              additionalData['supportAgentIssue'] = selectedBottleType;
                            }

                            await value.addCustomerComplaintCustApp(
                              widget.customerData.customerId,
                              widget.customerData.customerName,
                              selectedComplaint,
                              selectedBottleType ?? '',
                              (isReplacementSelected || isQualitySelected) ? bottleCount : 0,
                              selectedSubIssue ?? '',
                              complaintDetailsController.text,
                              selectedBottleProductId,
                              additionalData: additionalData,
                              customerDataSalesMan: widget.customerData,

                            );

                            if (mounted) {
                              Navigator.pop(context); // dismiss loading
                              Navigator.pop(context); // back to previous screen
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Complaint submitted successfully!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for repeated type selection (e.g., Water Quality, Cooler Problems, etc.)
  Widget typeOption(String title, bool isSelected) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: whiteFFFF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: title, fontSize: 14, fontweight: wt400, color: black1111),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              border: Border.all(color: blue3F9D, width: 1),
              shape: BoxShape.circle,
              color: isSelected ? blue3F9D : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}


