import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Controllers/CustomerCareWebMainProvider.dart';
import '../modalClass/jobRoles.dart';
import 'AssignCheckBoxForCustomer.dart';
import 'save_draft_button.dart';
import 'clear_draft_button.dart';

class OtherCallForCustomerCare extends StatefulWidget {
  final String cusId, route, routeId;
  final String? docId; // NEW: Add docId for edit mode
  final bool isReassign;

  const OtherCallForCustomerCare({
    super.key,
    required this.cusId,
    required this.route,
    required this.routeId,
    this.docId, // NEW: Optional docId
    this.isReassign = false,
  });

  @override
  State<OtherCallForCustomerCare> createState() =>
      _OtherCallForCustomerCareState();
}

class _OtherCallForCustomerCareState extends State<OtherCallForCustomerCare> {
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    if (widget.docId == null && !widget.isReassign) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CustomerCareWebMainProvider>().clearCallOtherFormData();
        _loadDraftIfExists();
      });
    }
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadOtherCallDraft(
      widget.cusId,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final error = await provider.saveOtherCallDraft(widget.cusId);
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
      page: 'OTHER_CALL',
      cusId: widget.cusId,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearCallOtherFormData();
        provider.clearCustomerMessage();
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
    if (widget.docId == null && !widget.isReassign) {
      try {
        final provider =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        provider.clearCallOtherFormData();
        provider.clearCustomerMessage();
      } catch (e) {
        debugPrint('Error clearing other call state: $e');
      }
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const formElementWidth = 800.0; // Adjust as needed for your design

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: AlertDialog(
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT10,
            Row(
              children: [
                const Expanded(child: SizedBox.shrink()),
                Text_Widget(
                  text: widget.docId != null
                      ? (widget.isReassign
                          ? "Reassign Other Call"
                          : "Edit Other Call")
                      : "Other Call",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: (widget.docId == null && !widget.isReassign)
                        ? Consumer<CustomerCareWebMainProvider>(
                            builder: (context, provider, _) {
                              return FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ClearDraftButton(
                                      onTap: _clearDraft,
                                      isLoading:
                                          provider.isClearingCustomerCareDraft,
                                      height: 28,
                                      width: 96,
                                    ),
                                    const SizedBox(width: 8),
                                    SaveDraftButton(
                                      onTap: _saveDraft,
                                      isLoading: provider.isSavingOtherCallDraft,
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
            sizedBoxHT10,

            Consumer<CustomerCareWebMainProvider>(
              builder: (context, value14, child) {
                return Container(
                  // height: height / 14,
                  width: width / 2,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black45, width: 1),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 5,
                          top: 5,
                        ),
                        child: Text_Widget(
                          text: "   Customer Message",
                          fontSize: font13,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                      ),
                      TextFormField(
                        controller: value14.messageController,
                        onChanged: (_) => _hasUserEdited = true,
                        // readOnly: true,

                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: whiteFFFF,
                            contentPadding:
                                const EdgeInsets.only(left: 10, top: 7),
                            hoverColor: whiteFFFF),
                      ),
                    ],
                  ),
                );
              },
            ),
            sizedBoxHT10,
            Text_Widget(
              text: "Delivery Date",
              fontSize: font11,
              fontweight: wt400,
              color: grey5454,
            ),
            sizedBoxHT5,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context, value, child) {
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
                      value.updateDate(pickedDate);
                    }
                  },
                  child: Container(
                    width: width / 3.5,
                    height: 45,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: clFFFFFF,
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
                                : "Select",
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
                                value.updateDate(pickedDate);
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
            sizedBoxHT10,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context, value12, child) {
                return value12.selectedOtherCallImage != null
                    ? Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              value12.pickTicketImage(
                                  context, "othercall", "", 0);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              height: height / 3,
                              width: 500,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Image.memory(
                                value12.selectedOtherCallImage!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: InkWell(
                              onTap: () {
                                value12
                                    .clearSelectedImage(); // <-- you need to implement this in your provider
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
                      )
                    : InkWell(
                        onTap: () {
                          value12.pickTicketImage(context, "othercall", "", 0);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 7),
                          height: height / 15.5,
                          width: width / 4,
                          // width: formElementWidth,
                          decoration: BoxDecoration(
                            color: blueDBF3,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          // padding: const EdgeInsets.symmetric(horizontal: 10),
                          // height:50,
                          // width: 500,
                          // decoration: BoxDecoration(
                          //   color: whiteFFFF,
                          //   borderRadius: BorderRadius.circular(12),
                          // ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Upload Photo",
                                fontSize: font11,
                                fontweight: wt500,
                                color: violet3F9D,
                              ),
                              const Icon(
                                Icons.add_photo_alternate_outlined,
                                color: blue3F9D,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      );
              },
            ),
            sizedBoxHT10,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context, value, child) {
                return SizedBox(
                  height: height / 14,
                  width: width / 2,
                  child: TextFormField(
                    controller: value.remarkForCallOtherCT,
                    onChanged: (_) => _hasUserEdited = true,
                    decoration: InputDecoration(
                        hintText: "Remarks",
                        hintStyle: TextStyle(
                          fontSize: font11,
                          fontWeight: wt400,
                          color: black1111,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: whiteFFFF,
                        contentPadding: const EdgeInsets.only(left: 10, top: 7),
                        hoverColor: whiteFFFF),
                  ),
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
            // Assigncheckboxforcustomer(from: '',),
            AssignCheckBoxForOtherCall(
              from: '',
              routeId: widget.routeId,
              routeNo: widget.route,
            ),
            sizedBoxHT5,
            Consumer<CustomerCareWebMainProvider>(
                builder: (context1, provider, child) {
              final selectedRole =
                  provider.fetchOtherCallJobRolesList.firstWhere(
                (role) => role.isJobRollSelected == true,
                orElse: () => JobRolls(
                  isJobRollSelected: false,
                  jobRollID: '',
                  jobRollName: 'No Role',
                ),
              );

              String text = '';
              if (selectedRole.jobRollName == 'Route') {
                text = provider.selectedPhoneOrderRouteId != null &&
                        provider.selectedPhoneOrderRouteId!.isNotEmpty
                    ? 'Route: ${provider.selectedPhoneOrderRouteId}'
                    : '';
              } else {
                text =
                    provider.selectedAgents.map((a) => a.agentName).join(', ');
              }

              return Align(
                  alignment: Alignment.bottomLeft,
                  child: Text_Widget(
                    text: text,
                    fontSize: font10,
                    fontweight: wt500,
                    color: blue3F9D,
                  ));
            }),

            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _clearAndClose,
                  child: Container(
                    height: height / 15,
                    width: formElementWidth /
                        3, // Half of form width minus spacing
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black12,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 5)
                      ],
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
                Consumer<CustomerCareWebMainProvider>(
                    builder: (context1, value19, child) {
                  return value19.isOtherCallLoad
                      ? const CircularProgressIndicator()
                      : GestureDetector(
                          onTap: () async {
                            if (value19.selectedDate == null ||
                                value19.selectedDate.toString().isEmpty) {
                              if (widget.docId != null) {
                                value19.updateDate(DateTime.now());
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please select a date"),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }
                            }

                            final jobRoleError = value19.validateJobAssignment(
                              rolesList: value19.fetchOtherCallJobRolesList,
                              selectedAgents: value19.selectedAgents,
                              selectedExecutive: value19.selectedExecutive,
                              selectedRouteId:
                                  value19.selectedPhoneOrderRouteId,
                            );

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

                            final selectedJobRoll =
                                value19.fetchOtherCallJobRolesList.firstWhere(
                              (role) => role.isJobRollSelected == true,
                              orElse: () => JobRolls(
                                isJobRollSelected: false,
                                jobRollID: "",
                                jobRollName: 'No Role',
                              ),
                            );

                            // if (jobRoleError == null) {
                            if (value19.messageController.text.isNotEmpty) {
                              final result =
                                  await value19.addOtherCallToFirestore(
                                customerId: widget.cusId,
                                remark: value19.remarkForCallOtherCT.text,
                                customerMessage: value19.messageController.text,
                                routeNumber:
                                    selectedJobRoll.jobRollName == 'Route'
                                        ? value19.selectedPhoneOrderRouteId
                                        : widget.route,
                                docId: widget.docId, // Pass docId for editing
                                isReassign: widget.isReassign,
                                context: context,
                              );

                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result.message),
                                  backgroundColor: result.success
                                      ? Colors.green
                                      : Colors.red,
                                  duration: const Duration(seconds: 2),
                                ),
                              );

                              if (result.success) {
                                await value19.deleteOtherCallDraft(widget.cusId);
                                value19.clearCallOtherFormData();
                                value19.clearCustomerMessage();
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text("Please enter a customer message."),
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                            // } else {
                            //   ScaffoldMessenger.of(context).showSnackBar(
                            //     SnackBar(
                            //       content: Text(jobRoleError),
                            //       backgroundColor: Colors.red,
                            //       duration: const Duration(seconds: 2),
                            //     ),
                            //   );
                            // }
                          },
                          child: Container(
                            height: height / 15,
                            width: formElementWidth /
                                3, // Half of form width minus spacing
                            margin: EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              color: blue3F9D,
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.black12,
                                    blurStyle: BlurStyle.outer,
                                    blurRadius: 5)
                              ],
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: widget.isReassign ? "Reassign" : "Submit",
                                fontSize: font11,
                                fontweight: wt600,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
