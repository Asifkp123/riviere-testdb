// New ServiceRequestForSMDialog class
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../modalClass/Ticket.dart';
import '../utils/ComplaintForm.dart';
import 'AssignCheckBoxForCustomer.dart';
import 'save_draft_button.dart';
import 'clear_draft_button.dart';

class ServiceRequestForCustomerCare extends StatefulWidget {
  final String cusID, requestId;
  final bool isReassign;
  const ServiceRequestForCustomerCare({
    super.key,
    required this.cusID,
    required this.requestId,
    this.isReassign = false,
  });

  @override
  State<ServiceRequestForCustomerCare> createState() =>
      _ServiceRequestForCustomerCareState();
}

class _ServiceRequestForCustomerCareState
    extends State<ServiceRequestForCustomerCare> {
  String get cusID => widget.cusID;
  String get requestId => widget.requestId;
  bool get isReassign => widget.isReassign;

  String serialNumber = '';
  String _initialCustomerRoute = '';
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    _fetchSerialNumber();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final carePro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      if (widget.requestId.isEmpty && !widget.isReassign) {
        carePro.clearServiceRequestFormData();
      } else if ((carePro.selectedPhoneOrderRouteId ?? '').isNotEmpty) {
        setState(() {
          _initialCustomerRoute = carePro.selectedPhoneOrderRouteId!;
        });
      }
      await carePro.fetchJobRoles();
      if (!mounted) return;
      if (widget.requestId.isEmpty && !widget.isReassign) {
        _loadDraftIfExists();
      }
    });
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadServiceRequestDraft(
      widget.cusID,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final error = await provider.saveServiceRequestDraft(widget.cusID);
    if (!mounted) return;
    if (error == null) {
      final screenWidth = MediaQuery.of(context).size.width;
      final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Draft saved successfully'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(left: leftMargin, right: 20, bottom: 20),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _clearDraft() async {
    final confirmed = await showClearDraftConfirmationDialog(context);
    if (!confirmed || !mounted) return;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final result = await provider.clearCustomerCareDraft(
      page: 'SERVICE_REQUEST',
      cusId: widget.cusID,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearServiceRequestFormData();
        setState(() {
          _hasUserEdited = false;
        });
        showDraftFeedbackSnackBar(
          context,
          message: 'Draft cleared successfully',
          backgroundColor: Colors.green,
        );
        break;
      case ClearDraftResult.noDraftFound:
        showDraftFeedbackSnackBar(
          context,
          message: 'No saved draft found',
          backgroundColor: Colors.orange,
        );
        break;
      case ClearDraftResult.error:
        showDraftFeedbackSnackBar(
          context,
          message: 'Failed to clear draft',
          backgroundColor: Colors.red,
          durationSeconds: 3,
        );
        break;
    }
  }

  void _clearAndClose() {
    if (widget.requestId.isEmpty && !widget.isReassign) {
      try {
        final carePro =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        carePro.clearServiceRequestFormData();
      } catch (e) {
        debugPrint('Error clearing service request state: $e');
      }
    }
    back(context);
  }

  Future<void> _fetchSerialNumber() async {
    String targetCustomerId = widget.cusID;
    try {
      if (targetCustomerId.isEmpty && widget.requestId.isNotEmpty) {
        final reqDoc = await FirebaseFirestore.instance
            .collection('SERVICE_REQUEST')
            .doc(widget.requestId)
            .get();
        if (reqDoc.exists) {
          targetCustomerId = reqDoc.data()?['CUSTOMER_ID']?.toString() ?? '';
        }
      }

      if (targetCustomerId.isEmpty) return;

      var querySnapshot = await FirebaseFirestore.instance
          .collection('SERIAL_NUMBER')
          .where('CUSTOMER_ID', isEqualTo: targetCustomerId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await FirebaseFirestore.instance
            .collection('SERIAL_NUMBER')
            .where('CUSTIMER_ID', isEqualTo: targetCustomerId)
            .limit(1)
            .get();
      }

      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data();
        if (mounted) {
          setState(() {
            serialNumber = data['SERIAL_NUMBER']?.toString() ?? '';
          });
        }
      }
    } catch (e) {
      debugPrint('Error fetching serial number: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    print(cusID+'wwwwwwwwww');
    print(requestId+'asdasaaaas');

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          width: 800,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 5,),
                Row(
                  children: [
                    const Expanded(child: SizedBox.shrink()),
                    Text_Widget(
                      text: 'Service Request',
                      fontSize: font16,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: (requestId.isEmpty && !isReassign)
                            ? Consumer<CustomerCareWebMainProvider>(
                                builder: (context, provider, _) {
                                  return FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ClearDraftButton(
                                          onTap: _clearDraft,
                                          isLoading: provider
                                              .isClearingCustomerCareDraft,
                                          height: 28,
                                          width: 96,
                                        ),
                                        const SizedBox(width: 8),
                                        SaveDraftButton(
                                          onTap: _saveDraft,
                                          isLoading: provider
                                              .isSavingServiceRequestDraft,
                                          height: 28,
                                          width: 82,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT15,

                // sizedBoxHT10,
                Consumer<CustomerCareWebMainProvider>(
                    builder: (context,value32,child) {
                      return Container(
                        // height: height / 15,
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black12,width: 1),
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 5,top: 5,),
                              child: Text_Widget(
                                text: "Customer Message",
                                fontSize: font13,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                            ),
                            TextFormField(
                              controller: value32.messageController,
                              onChanged: (_) => _hasUserEdited = true,
                              // readOnly: true,


                              keyboardType: TextInputType.name,
                              decoration: InputDecoration(
                                hintText: '',

                                labelStyle: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    fontSize: font14,
                                    color: black0000,
                                  ),
                                ),
                                floatingLabelBehavior: FloatingLabelBehavior.always,
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Customer Message ';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      );
                    }
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const SizedBox(
                              width: 16,
                            ),
                            Text_Widget(
                              text: 'Service Request Date',
                              fontSize: font14,
                              color: const Color(0xfff545454),
                              fontweight: wt400,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Consumer<CustomerCareWebMainProvider>(
                          builder: (context, provider, child) {
                            return InkWell(
                              onTap: () async {
                                _hasUserEdited = true;
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime(2101),
                                );
                                if (pickedDate != null) {
                                  provider.updateServiceRequestDate(pickedDate);
                                }
                              },
                              child: Container(
                                width: width / 3.5,
                                height: 45,
                                padding: const EdgeInsets.symmetric(vertical: 13),
                                decoration: BoxDecoration(
                                  color: const Color(0xffF4F4F4),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        provider.selectedServiceRequestDate != null
                                            ? "${provider.selectedServiceRequestDate!.day}/${provider.selectedServiceRequestDate!.month}/${provider.selectedServiceRequestDate!.year}"
                                            : "Select Date",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () async {
                                          _hasUserEdited = true;
                                          DateTime? pickedDate = await showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime.now(),
                                            lastDate: DateTime(2101),
                                          );
                                          if (pickedDate != null) {
                                            provider.updateServiceRequestDate(pickedDate);
                                          }
                                        },
                                        child: const Icon(
                                          Icons.calendar_month,
                                          color: Colors.black,
                                          size: 18,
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
                    const SizedBox(width: 1),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const SizedBox(
                                width: 16,
                              ),
                              Text_Widget(
                                text: 'Service ',
                                fontSize: font11,
                                color: grey5454,
                                fontweight: wt400,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          Consumer<CustomerCareWebMainProvider>(
                            builder: (context, value199, child) {
                              print("dddddddddddd");
                              print(value199.complaintList.length);
                              if (value199.isLoadingComplaints) {
                                return const Center(child: CircularProgressIndicator());
                              }

                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),
                                child: Builder(
                                  builder: (context) {
                                    print('Service Dropdown Debug:');
                                    print('selectedComplaintForComplaintForm: ${value199.selectedComplaintForComplaintForm}');
                                    print('complaintList length: ${value199.complaintList.length}');
                                    print('complaintList: ${value199.complaintList}');
                                    return DropDownButton_Widget(
                                      width: double.infinity,
                                      label: 'Select Complaint',
                                      items: value199.complaintList,
                                      initialValue: value199.selectedComplaintForComplaintForm, // ✅ important
                                      onChanged: (String? selectedItem) {
                                        if (selectedItem != null) {
                                          _hasUserEdited = true;
                                          value199.complaintSelection(selectedItem);
                                        }
                                      },
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Consumer<CustomerCareWebMainProvider>(
                        builder: (context,value12, child) {
                          return value12.selectedServiceImage != null
                              ? Tooltip(
                            message: "Tap to change image",
                            preferBelow: false,
                            verticalOffset: -32,
                            child: GestureDetector(
                              onTap: () {
                                value12.pickTicketImage(context, "service_request", "", 0);
                              },
                              child:
                              Stack(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    height: height / 4,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: whiteF4F4,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Image.memory(
                                      value12.selectedServiceImage!,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: InkWell(
                                      onTap: () {
                                        value12.clearSelectedImage(); // <-- you need to implement this in your provider
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black54,
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(4),
                                        child: const Icon(
                                          Icons.close,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                              : InkWell(
                            onTap: () {
                              value12.pickTicketImage(context, "service_request", "", 0);
                            },
                            child: Column(
                              children: [
                                SizedBox(height: 18,),

                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                  height: height / 15.5,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: blueDBF3,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text_Widget(
                                          text: "Upload Photo",
                                          fontSize: font11,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ),
                                      Icon(Icons.add_photo_alternate_outlined, color: violet3F9D),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      ),
                    )
                  ],
                ),




                sizedBoxHT10,
                Row(
                  children: [
                    const SizedBox(
                      width: 16,
                    ),
                    Text_Widget(
                      text: 'Brief the Complaint',
                      fontSize: font13,
                      color: grey5454,
                      fontweight: wt400,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 2,
                ),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.briefTheComplaintCT,
                        onChanged: (_) => _hasUserEdited = true,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: '',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Remarks';
                          }
                          return null;
                        },
                      ),
                    );
                  }
                ),
                const SizedBox(
                  height: 10,
                ),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, pro, child) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: pro.isOutsideCooler,
                            onChanged: (bool? value) {
                              _hasUserEdited = true;
                              pro.toggleOutsideCooler(value!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            activeColor: blue3F9D,
                            checkColor: Colors.white,
                            side: const BorderSide(color: grey9F9F),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            _hasUserEdited = true;
                            pro.toggleOutsideCooler(!pro.isOutsideCooler);
                          },
                          child: Text(
                            'Outside Cooler',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                color: black0000,
                                fontWeight: wt500,
                                fontSize: font12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: "Assign to",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                Assigncheckboxforcustomer(
                  from: 'service_request',
                  customerRoute: _initialCustomerRoute,
                ),
                sizedBoxHT5,
                Consumer<CustomerCareWebMainProvider>(
                    builder: (context1, provider, child) {
                      return Align(
                          alignment: Alignment.bottomLeft,
                          child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
                    }
                ),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _clearAndClose,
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
                    Consumer2<CustomerCareWebMainProvider,CustomerDetailsProvider>(
                      builder: (context1, value34,value35, child) {
                        return value34.submitServiceRequestloader
                            ? const CircularProgressIndicator(color: Colors.blue)
                            : Expanded(
                          child: PrimaryButton_Widget(
                            onPressed: () async {

                              // Only check for products in ADD mode, not in EDIT mode
                              if (requestId == null || requestId!.isEmpty) {
                                // ADD mode - require products
                                if((value35.inHandProductData["products"] ?? []).isEmpty){
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("No products in hand"),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  return;
                                }
                              }

                              if (!value34.isOutsideCooler) {
                                final jobRoleError = value34.validateJobAssignment(
                                    rolesList: value34.jobRollsList,
                                    selectedAgents: value34.selectedAgents,
                                    selectedExecutive: value34.selectedExecutive,
                                    selectedRouteId: value34.selectedPhoneOrderRouteId);

                                if (jobRoleError != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(jobRoleError),
                                      backgroundColor: Colors.red,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                  return;
                                }
                              }

                              // Check if service request date is selected (should always be set to today by default)
                              if (value34.selectedServiceRequestDate == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please select a service request date"),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }
                              // final jobRoleError = value34.validateJobAssignment(
                              //     rolesList: value34.jobRollsList,
                              //     selectedAgents: value34.selectedAgents,
                              //     selectedExecutive: value34.selectedExecutive,
                              //     selectedRouteId: value34.selectedPhoneOrderRouteId);
                              //
                              //
                              // if (jobRoleError != null) {
                              //   ScaffoldMessenger.of(context).showSnackBar(
                              //     SnackBar(
                              //       content: Text(jobRoleError),
                              //       backgroundColor: Colors.red,
                              //       duration: const Duration(seconds: 2),
                              //     ),
                              //   );
                              //   return;
                              // }
                              //
                              // // Check if service request date is selected (should always be set to today by default)
                              // if (value34.selectedServiceRequestDate == null) {
                              //   ScaffoldMessenger.of(context).showSnackBar(
                              //     const SnackBar(
                              //       content: Text("Please select a service request date"),
                              //       backgroundColor: Colors.red,
                              //       duration: Duration(seconds: 2),
                              //     ),
                              //   );
                              //   return;
                              // }

                              TicketResult result;

                              if (requestId != null && requestId!.isNotEmpty) {

                                result = await value34.updateServiceRequest(
                                    context, requestId!, cusID,
                                    isReassign: isReassign,
                                    serialNumber: serialNumber);
                              } else {

                                if (value34.isOutsideCooler) {
                                  result = await value34.submitServiceRequestOutSideCooler(
                                      context, cusID,
                                      serialNumber: serialNumber);
                                } else {
                                  result = await value34.submitServiceRequest(
                                      context, cusID,
                                      serialNumber: serialNumber);
                                }
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result.message),
                                  backgroundColor:
                                  result.success ? Colors.green : Colors.red,
                                  duration: const Duration(seconds: 2),
                                ),
                              );

                              if (result.success) {
                                await value34.deleteServiceRequestDraft(cusID);
                                back(context); // Close the dialog on success
                              }
                            },
                            text: isReassign
                                ? 'Reassign'
                                : (requestId != null && requestId!.isNotEmpty
                                    ? 'Update'
                                    : 'Submit'),
                          ),
                        );
                      },
                    ),

                    // Consumer<CustomerCareWebMainProvider>(
                    //   builder: (context1,value34,child) {
                    //     return value34.submitServiceRequestloader?CircularProgressIndicator(color: Colors.blue,):Expanded(
                    //       child: PrimaryButton_Widget(
                    //         onPressed: () async {
                    //           final jobRoleError = value34.jobRollValidation(selectedAgents: value34.selectedAgents);
                    //
                    //           if (jobRoleError == null) {
                    //             // if (value34.validateForm()) {
                    //               var result = await value34.submitServiceRequest(context, cusID);
                    //               ScaffoldMessenger.of(context).showSnackBar(
                    //                 SnackBar(
                    //                   content: Text(result.message),
                    //                   backgroundColor: result.success ? Colors.green : Colors.red,
                    //                   duration: const Duration(seconds: 2),
                    //                 ),
                    //               );
                    //             // }
                    //             // else {
                    //             //   ScaffoldMessenger.of(context).showSnackBar(
                    //             //     const SnackBar(
                    //             //       content: Text("Please select a complaint."),
                    //             //       backgroundColor: Colors.red,
                    //             //       duration: Duration(seconds: 2),
                    //             //     ),
                    //             //   );
                    //             // }
                    //           }
                    //           else {
                    //             ScaffoldMessenger.of(context).showSnackBar(
                    //               SnackBar(
                    //                 content: Text(jobRoleError),
                    //                 backgroundColor: Colors.red,
                    //                 duration: const Duration(seconds: 2),
                    //               ),
                    //             );
                    //           }
                    //
                    //         },
                    //         text: 'Submit',
                    //       ),
                    //     );
                    //   }
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
