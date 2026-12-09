import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AssignCheckBoxForCustomer.dart';
import '../Controllers/pendingTasksProvider.dart';
import '../modalClass/Ticket.dart';
import '../modalClass/jobRoles.dart';
import '../utils/ComplaintForm.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import 'save_draft_button.dart';
import 'clear_draft_button.dart';

class RaiseATicketForCustomer extends StatefulWidget {
  final String cusId;

  const RaiseATicketForCustomer({super.key, required this.cusId});

  @override
  State<RaiseATicketForCustomer> createState() =>
      _RaiseATicketForCustomerState();
}

class _RaiseATicketForCustomerState extends State<RaiseATicketForCustomer> {
  OverlayEntry? _snackBarOverlay;
  Timer? _snackBarTimer;
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CustomerCareWebMainProvider>().clearRaisaTicketFormData();
      _loadDraftIfExists();
    });
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadRaiseTicketDraft(
      widget.cusId,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final error = await provider.saveRaiseTicketDraft(widget.cusId);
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
      page: 'RAISE_TICKET',
      cusId: widget.cusId,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearRaisaTicketFormData();
        provider.clearPhoneOrder();
        setState(() {
          _hasUserEdited = false;
        });
        _showDialogSnackBar('Draft cleared successfully', isError: false);
        break;
      case ClearDraftResult.noDraftFound:
        showDraftFeedbackSnackBar(
          context,
          message: 'No saved draft found',
          backgroundColor: Colors.orange,
        );
        break;
      case ClearDraftResult.error:
        _showDialogSnackBar('Failed to clear draft', isError: true);
        break;
    }
  }

  @override
  void dispose() {
    _removeDialogSnackBar();
    super.dispose();
  }

  void _removeDialogSnackBar() {
    _snackBarTimer?.cancel();
    _snackBarTimer = null;
    _snackBarOverlay?.remove();
    _snackBarOverlay = null;
  }

  void _showDialogSnackBar(String message, {bool isError = true}) {
    if (!mounted) return;
    _removeDialogSnackBar();

    final overlay = Overlay.of(context, rootOverlay: true);
    final entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 20,
        left: 24,
        right: 24,
        child: SafeArea(
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isError ? Colors.red : Colors.green,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isError
                            ? Icons.error_outline
                            : Icons.check_circle_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          message,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    _snackBarOverlay = entry;
    overlay.insert(entry);
    _snackBarTimer = Timer(const Duration(seconds: 2), () {
      _removeDialogSnackBar();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent width for form elements
    const formElementWidth = 800.0;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: AlertDialog(
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Container(
          width: width / 2,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(child: SizedBox.shrink()),
                    Text_Widget(
                      text: "Raise a Ticket",
                      fontSize: font12,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Consumer<CustomerCareWebMainProvider>(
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
                                    isLoading: provider.isSavingRaiseTicketDraft,
                                    height: 28,
                                    width: 82,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value14, child) {
                    return Container(
                      // height: height / 18.7,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.black12),
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                              top: 5,
                            ),
                            child: Text_Widget(
                              text: "Customer Message",
                              fontSize: font11,
                              color: grey5454,
                              fontweight: wt400,
                            ),
                          ),
                          TextFormField(
                            controller: value14.messageController,
                            onChanged: (_) {
                              _hasUserEdited = true;
                              if (value14.showTicketValidationErrors) {
                                setState(() {});
                              }
                            },
                            decoration: InputDecoration(
                                hintText: "",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: whiteFFFF,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 7),
                                hoverColor: Colors.white),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value14, _) {
                    final showError = value14.showTicketValidationErrors &&
                        value14.messageController.text.trim().isEmpty;
                    if (!showError) return const SizedBox.shrink();
                    return const Padding(
                      padding: EdgeInsets.only(top: 6, left: 4),
                      child: Text(
                        "Please enter customer message",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Delivery Date",
                  fontSize: font11,
                  color: grey5454,
                  fontweight: wt400,
                ),
                sizedBoxHT5,
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value, child) {
                    final showDateError = value.showTicketValidationErrors &&
                        value.selectedDate == null;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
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
                              border: showDateError
                                  ? Border.all(color: Colors.red, width: 1)
                                  : null,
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
                        ),
                        if (showDateError)
                          const Padding(
                            padding: EdgeInsets.only(top: 6, left: 4),
                            child: Text(
                              "Please select a delivery date",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Complaint",
                  fontSize: font11,
                  color: grey5454,
                  fontweight: wt400,
                ),
                sizedBoxHT5,
                SizedBox(
                  width: formElementWidth,
                  child: ComplaintForm(),
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Upload Photo",
                  fontSize: font11,
                  color: grey5454,
                  fontweight: wt400,
                ),
                sizedBoxHT5,
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value12, child) {
                    return value12.selectedTicetImage != null
                        ? GestureDetector(
                            onTap: () {
                              value12.pickTicketImage(context, "ticket", "", 0);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              height: height / 4,
                              width: formElementWidth,
                              decoration: BoxDecoration(
                                color: whiteF4F4,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Image.memory(
                                value12.selectedTicetImage!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          )
                        : InkWell(
                            onTap: () {
                              value12.pickTicketImage(context, "ticket", "", 0);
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
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "Upload Photo",
                                      fontSize: font11,
                                      fontweight: wt500,
                                      color: violet3F9D,
                                    ),
                                    Icon(
                                      Icons.add_photo_alternate_outlined,
                                      color: blue3F9D,
                                      size: 18,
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
                  builder: (context, value10, child) {
                    final showBriefError = value10.showTicketValidationErrors &&
                        value10.briefForTicketsController.text.trim().isEmpty;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: formElementWidth,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                            border: showBriefError
                                ? Border.all(color: Colors.red, width: 1)
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  top: 5,
                                ),
                                child: Text_Widget(
                                  text: "Brief the Complaint",
                                  fontSize: font11,
                                  color: grey5454,
                                  fontweight: wt400,
                                ),
                              ),
                              TextFormField(
                                controller: value10.briefForTicketsController,
                                onChanged: (_) {
                                  _hasUserEdited = true;
                                  if (value10.showTicketValidationErrors) {
                                    setState(() {});
                                  }
                                },
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor: whiteFFFF,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 7),
                                    hoverColor: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        if (showBriefError)
                          const Padding(
                            padding: EdgeInsets.only(top: 6, left: 4),
                            child: Text(
                              "Please brief the complaint",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Assign to",
                  fontSize: font11,
                  color: grey5454,
                  fontweight: wt400,
                ),
                sizedBoxHT5,
                Consumer<CustomerCareWebMainProvider>(
                    builder: (context11, provider, child) {
                  return AssignCheckBoxForRaiseTicket(
                      from: '', selectedComplaint: provider.chosenComplaint);
                }),
                Consumer<CustomerCareWebMainProvider>(
                    builder: (context1, provider, child) {
                  String displayText = '';
                  if (provider.selectedAgents.isNotEmpty) {
                    displayText = provider.selectedAgents
                        .map((a) => a.agentName)
                        .join(', ');
                  } else if (provider.selectedExecutive.isNotEmpty) {
                    displayText = provider.selectedExecutive
                        .map((a) => a.agentName)
                        .join(', ');
                  } else if (provider.selectedPhoneOrderRouteId != null &&
                      provider.selectedPhoneOrderRouteId!.isNotEmpty &&
                      provider.fetchRaiseTicketJobRolesList.any((r) =>
                          r.jobRollName == 'Route' && r.isJobRollSelected)) {
                    final bool isRouteAllowed =
                        provider.chosenComplaint == 'Other' ||
                            provider.chosenComplaint == 'Replacement';
                    if (isRouteAllowed) {
                      displayText =
                          'Route: ${provider.selectedPhoneOrderRouteId}';
                    }
                  }

                  final String? assignError = provider.showTicketValidationErrors
                      ? provider.validateJobAssignment(
                          rolesList: provider.fetchRaiseTicketJobRolesList,
                          selectedAgents: provider.selectedAgents,
                          selectedExecutive: provider.selectedExecutive,
                          selectedRouteId: provider.selectedPhoneOrderRouteId)
                      : null;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (displayText.isNotEmpty)
                        Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(displayText)),
                      if (assignError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6, left: 4),
                          child: Text(
                            assignError,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  );
                }),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        final provider =
                            context.read<CustomerCareWebMainProvider>();
                        provider.clearRaisaTicketFormData();
                        provider.clearPhoneOrder();
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 48,
                        width: formElementWidth / 3,
                        decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 5)
                          ],
                          color: whiteFFFF,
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
                    sizedBoxWT15,
                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context1, value10, child) {
                        return value10.addTicketToloader
                            ? CircularProgressIndicator(
                                color: Colors.blue,
                              )
                            : GestureDetector(
                                onTap: () async {
                                  final messenger =
                                      ScaffoldMessenger.of(context);
                                  final navigator = Navigator.of(context);

                                  print(value10.selectedAgents
                                      .map((e) => e.agentName));
                                  print("value10.selectedAgents");

                                  value10.setShowTicketValidationErrors(true);
                                  setState(() {});

                                  final bool hasMessage = value10
                                      .messageController.text
                                      .trim()
                                      .isNotEmpty;
                                  final bool hasDate =
                                      value10.selectedDate != null &&
                                          value10.selectedDate
                                              .toString()
                                              .isNotEmpty;
                                  final bool isComplaintValid =
                                      value10.validateForm();
                                  final bool hasBrief = value10
                                      .briefForTicketsController.text
                                      .trim()
                                      .isNotEmpty;
                                  final String? jobRoleError =
                                      value10.validateJobAssignment(
                                          rolesList: value10
                                              .fetchRaiseTicketJobRolesList,
                                          selectedAgents:
                                              value10.selectedAgents,
                                          selectedExecutive:
                                              value10.selectedExecutive,
                                          selectedRouteId: value10
                                              .selectedPhoneOrderRouteId);

                                  if (!hasMessage) {
                                    _showDialogSnackBar(
                                        "Please enter customer message");
                                    return;
                                  }
                                  if (!hasDate) {
                                    _showDialogSnackBar(
                                        "Please select a delivery date");
                                    return;
                                  }
                                  if (!isComplaintValid) {
                                    _showDialogSnackBar(
                                      value10.validationError.isNotEmpty
                                          ? value10.validationError
                                          : "Please select complaint details",
                                    );
                                    return;
                                  }
                                  if (!hasBrief) {
                                    _showDialogSnackBar(
                                        "Please brief the complaint");
                                    return;
                                  }
                                  if (jobRoleError != null) {
                                    _showDialogSnackBar(jobRoleError);
                                    return;
                                  }

                                  Stopwatch sw = Stopwatch()..start();
                                  debugPrint("⏱️ [raiseTicketSubmit] START");
                                  value10.setLoading(true);

                                  try {
                                    final customerDoc =
                                        await FirebaseFirestore.instance
                                            .collection('CUSTOMERS')
                                            .doc(widget.cusId)
                                            .get();
                                    debugPrint("⏱️ [raiseTicketSubmit] Customer doc fetched: ${sw.elapsedMilliseconds} ms");

                                    if (!context.mounted) return;

                                    if (!customerDoc.exists) {
                                      _showDialogSnackBar(
                                          "Customer not found.");
                                      value10.setLoading(false);
                                      return;
                                    }

                                    final result =
                                        await value10.addTicketToFirestore(
                                      customerId: widget.cusId,
                                      complaintBrief: value10
                                          .briefForTicketsController.text,
                                      customerMessage:
                                          value10.messageController.text,
                                      context: context,
                                    );
                                    debugPrint("⏱️ [raiseTicketSubmit] Provider method finished: ${sw.elapsedMilliseconds} ms");

                                    if (!context.mounted) return;

                                    if (result.success) {
                                      await value10.deleteRaiseTicketDraft(widget.cusId);
                                      Provider.of<PendingTasksProvider>(
                                              context,
                                              listen: false)
                                          .fetchAllPendingTaskTicketRaisedCount();
                                    }

                                    debugPrint("⏱️ [raiseTicketSubmit] 💥 UI Pop and SnackBar shown: ${sw.elapsedMilliseconds} ms");
                                    navigator.pop();
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          result.success
                                              ? "Submitted successfully"
                                              : result.message,
                                        ),
                                        backgroundColor: result.success
                                            ? Colors.green
                                            : Colors.red,
                                      ),
                                    );
                                  } catch (e) {
                                    debugPrint("Error during submission: $e");
                                    if (context.mounted) {
                                      _showDialogSnackBar(
                                          "Something went wrong: $e");
                                    }
                                  } finally {
                                    value10.setLoading(false);
                                  }
                                },
                                child: Container(
                                  height: 48,
                                  width: formElementWidth / 3,
                                  decoration: BoxDecoration(
                                    boxShadow: const [
                                      BoxShadow(
                                          color: Colors.black12,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 5)
                                    ],
                                    color: blue3F9D,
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
                      },
                    ),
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
