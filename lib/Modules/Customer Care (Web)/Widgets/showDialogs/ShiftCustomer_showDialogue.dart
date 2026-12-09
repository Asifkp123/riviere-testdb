import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/Models/callBackModel.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/DeliveryDaySelection_Widget.dart';
import 'package:riviere/Widgets/showBottomSheerCustom.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/utils/form_clipboard_helper.dart';

import '../../../../Models/newProductModel.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/mapProvider.dart';
import '../../modalClass/Ticket.dart';
import '../../modalClass/builidng_model.dart';
import '../../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../AddotherProduct_DropDown.dart';
import '../route_dropdown_widget.dart';
import '../save_draft_button.dart';
import '../clear_draft_button.dart';

class ShiftCustomer_showDialogue extends StatefulWidget {
  final String cusID;
  final String? docId;
  final bool isEditing;
  final String region;
  final String routeId;
  final Map<String, dynamic>? customerDetailsForExistingCustomer;

  const ShiftCustomer_showDialogue(
      {super.key,
      required this.cusID,
      this.docId,
      this.isEditing = false,
      required this.region,
      required this.routeId,
      this.customerDetailsForExistingCustomer});

  @override
  State<ShiftCustomer_showDialogue> createState() =>
      _ShiftCustomer_showDialogueState();
}

class _ShiftCustomer_showDialogueState
    extends State<ShiftCustomer_showDialogue> {
  static const String _clipboardPayloadType = 'riviere_shift_customer_form';

  final _formKey = GlobalKey<FormState>();
  bool _hasUserEdited = false;
  late FocusNode _dialogFocusNode;
  late FocusNode routeFocusNode;
  late FocusNode locationFocusNode;
  late FocusNode locationDropdownFocusNode;
  late FocusNode buildingNameFocusNode;
  late FocusNode buildingNumberFocusNode;

  @override
  void initState() {
    super.initState();
    _dialogFocusNode = FocusNode();
    routeFocusNode = FocusNode();
    locationFocusNode = FocusNode();
    locationDropdownFocusNode = FocusNode();
    buildingNameFocusNode = FocusNode();
    buildingNumberFocusNode = FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context
          .read<CustomerCareWebMainProvider>()
          .clearShiftCustomerSharedFields();
      if (widget.cusID.isNotEmpty) {
        final custPro =
            Provider.of<CustomerDetailsProvider>(context, listen: false);
        if (custPro.inHandProductCustomerId != widget.cusID ||
            custPro.inHandProductIsLoading) {
          custPro.loadInHandProductData(widget.cusID);
        }
      } else {
        final custPro =
            Provider.of<CustomerDetailsProvider>(context, listen: false);
        custPro.inHandProductIsLoading = false;
      }
      _loadDraftIfExists();
    });

    locationFocusNode.onKey = (FocusNode node, RawKeyEvent event) {
      if (event is RawKeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.tab) {
        if (event.isShiftPressed) {
          routeFocusNode.requestFocus();
        } else {
          locationDropdownFocusNode.requestFocus();
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    };

    locationDropdownFocusNode.onKey = (FocusNode node, RawKeyEvent event) {
      if (event is RawKeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.tab) {
        if (event.isShiftPressed) {
          locationFocusNode.requestFocus();
        } else {
          buildingNameFocusNode.requestFocus();
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    };

    buildingNameFocusNode.onKey = (FocusNode node, RawKeyEvent event) {
      if (event is RawKeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.tab) {
        if (event.isShiftPressed) {
          locationDropdownFocusNode.requestFocus();
        } else {
          buildingNumberFocusNode.requestFocus();
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    };

    buildingNumberFocusNode.onKey = (FocusNode node, RawKeyEvent event) {
      if (event is RawKeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.tab) {
        if (event.isShiftPressed) {
          buildingNameFocusNode.requestFocus();
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    };
  }

  @override
  void dispose() {
    _dialogFocusNode.dispose();
    routeFocusNode.dispose();
    locationFocusNode.dispose();
    locationDropdownFocusNode.dispose();
    buildingNameFocusNode.dispose();
    buildingNumberFocusNode.dispose();
    super.dispose();
  }

  String _readAutoText(
    TextEditingController autoController,
    TextEditingController fallbackController,
  ) {
    try {
      if (autoController.text.trim().isNotEmpty) {
        return autoController.text;
      }
    } catch (_) {}
    return fallbackController.text;
  }

  Future<void> _copyFormFields(
    CustomerCareWebMainProvider provider,
    MapProvider mapPro,
  ) {
    final salesExPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    String selectedRegionName = provider.regionName;
    String selectedRegionId = provider.regionId;
    for (final region in provider.regionList) {
      if (region.isSelected) {
        selectedRegionName = region.regionName;
        selectedRegionId = region.regionId;
        break;
      }
    }
    String selectedJobRoleId = '';
    String selectedJobRoleName = '';
    for (final role in provider.fetchShiftLocationJobRolesList) {
      if (role.isJobRollSelected) {
        selectedJobRoleId = role.jobRollID;
        selectedJobRoleName = role.jobRollName;
        break;
      }
    }
    return FormClipboardHelper.copyFields(
      context: context,
      formType: _clipboardPayloadType,
      readFields: () => {
        'customerMessage': provider.messageController.text,
        'regionId': selectedRegionId,
        'regionName': selectedRegionName,
        'routeId': provider.routeID,
        'route': provider.routeController.text,
        'location': salesExPro.enquiryCustomerLocationCt.text,
        'buildingLocation': mapPro.shiftLocationController.text,
        'streetName': provider.streetNameForShiftCustomerController.text,
        'landmark': provider.landmarkShiftCustomerController.text,
        'buildingName': _readAutoText(
          provider.buildingNameAutoController,
          provider.buildingNameShiftCustomerController,
        ),
        'buildingNumber': _readAutoText(
          provider.buildingNumberAutoController,
          provider.buildingNumberShiftCustomerController,
        ),
        'floorNumber': provider.floorNumberShiftCustomerController.text,
        'roomNumber': provider.roomNumberShiftCustomerController.text,
        'bottlesCarried': provider.bottlesCarriedShiftCustomerController.text,
        'shiftingDate': provider.shiftingDate?.toIso8601String() ?? '',
        'bottlesNeeded': provider.bottlesNeededShiftCustomerController.text,
        'deliveryDays': jsonEncode(salesExPro.selectedDeliveryDays),
        'deliveryDayText': salesExPro.enquiryCustomerDeliveryDayCt.text,
        'selectedJobRoleId': selectedJobRoleId,
        'selectedJobRoleName': selectedJobRoleName,
        'selectedAgents': provider.selectedAgents.isNotEmpty
            ? jsonEncode(provider.selectedAgents.map((a) => a.toJson()).toList())
            : '',
        'selectedExecutive': provider.selectedExecutive.isNotEmpty
            ? jsonEncode(
                provider.selectedExecutive.map((a) => a.toJson()).toList())
            : '',
        'selectedPhoneOrderRouteId': selectedJobRoleName.isNotEmpty
            ? (provider.selectedPhoneOrderRouteId ?? '')
            : '',
        'selectedPhoneOrderRegionId': selectedJobRoleName.isNotEmpty
            ? (provider.selectedPhoneOrderRegionId ?? '')
            : '',
        'selectedPhoneOrderRegionName': selectedJobRoleName.isNotEmpty
            ? (provider.selectedPhoneOrderRegionName ?? '')
            : '',
      },
    );
  }

  Future<void> _pasteFormFields(
    CustomerCareWebMainProvider provider,
    MapProvider mapPro,
  ) {
    final salesExPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    String pastedRegionId = '';
    String pastedRouteId = '';
    String pastedJobRoleId = '';
    return FormClipboardHelper.pasteFields(
      context: context,
      formType: _clipboardPayloadType,
      fieldSetters: {
        'customerMessage': (v) => provider.messageController.text = v,
        'regionId': (v) => pastedRegionId = v.trim(),
        'regionName': (v) {
          final regionVal = v.trim();
          if (regionVal.isEmpty) return;
          final matchedIndex = provider.regionList.indexWhere(
            (r) =>
                r.regionName.toLowerCase() == regionVal.toLowerCase() ||
                (pastedRegionId.isNotEmpty && r.regionId == pastedRegionId),
          );
          if (matchedIndex != -1) {
            final region = provider.regionList[matchedIndex];
            provider.selectRegion(matchedIndex);
            provider.updateRegionForProductPriceChange(region.regionName);
            provider.toggleRegion(region.regionName, region.regionId);
            provider.getRoutesByRegionCCForRoute(context, region.regionName);
            try {
              final selectedRoute =
                  provider.routeNo.isNotEmpty ? provider.routeNo : '';
              salesExPro.fetchLocation(selectedRoute, region.regionName);
            } catch (_) {}
          } else {
            provider.toggleRegion(regionVal, pastedRegionId);
          }
        },
        'routeId': (v) => pastedRouteId = v.trim(),
        'route': (v) {
          provider.routeController.text = v;
          provider.setRoute(
            v,
            pastedRouteId.isNotEmpty ? pastedRouteId : provider.routeID,
          );
        },
        'location': (v) {
          salesExPro.enquiryCustomerLocationCt.text = v;
          final selectedRegion = provider.regionName.isNotEmpty
              ? provider.regionName
              : widget.region;
          if (selectedRegion.isNotEmpty) {
            provider.getBuildingsByRegion(selectedRegion, v.trim());
          }
        },
        'buildingLocation': (v) {
          mapPro.shiftLocationController.text = v;
          mapPro.locationTextAdd(v);
        },
        'streetName': (v) =>
            provider.streetNameForShiftCustomerController.text = v,
        'landmark': (v) =>
            provider.landmarkShiftCustomerController.text = v,
        'buildingName': (v) {
          provider.buildingNameShiftCustomerController.text = v;
          try {
            provider.buildingNameAutoController.text = v;
          } catch (_) {}
        },
        'buildingNumber': (v) {
          provider.buildingNumberShiftCustomerController.text = v;
          try {
            provider.buildingNumberAutoController.text = v;
          } catch (_) {}
        },
        'floorNumber': (v) =>
            provider.floorNumberShiftCustomerController.text = v,
        'roomNumber': (v) =>
            provider.roomNumberShiftCustomerController.text = v,
        'bottlesCarried': (v) =>
            provider.bottlesCarriedShiftCustomerController.text = v,
        'shiftingDate': (v) {
          final parsedDate = DateTime.tryParse(v.trim());
          if (parsedDate != null) {
            provider.setShiftingDate(parsedDate);
          }
        },
        'bottlesNeeded': (v) =>
            provider.bottlesNeededShiftCustomerController.text = v,
        'deliveryDays': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is List) {
              final days = decoded
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
              if (days.isNotEmpty) {
                salesExPro.selectedDeliveryDays = days;
                salesExPro.enquiryCustomerDeliveryDayCt.text = days.join(', ');
                salesExPro.notifyListeners();
              }
            }
          } catch (_) {}
        },
        'deliveryDayText': (v) {
          if (salesExPro.selectedDeliveryDays.isEmpty && v.trim().isNotEmpty) {
            salesExPro.enquiryCustomerDeliveryDayCt.text = v.trim();
            salesExPro.notifyListeners();
          }
        },
        'selectedJobRoleId': (v) => pastedJobRoleId = v.trim(),
        'selectedJobRoleName': (v) {
          final roleName = v.trim();
          if (roleName.isEmpty && pastedJobRoleId.isEmpty) return;
          for (final role in provider.fetchShiftLocationJobRolesList) {
            role.isJobRollSelected =
                (pastedJobRoleId.isNotEmpty &&
                        role.jobRollID == pastedJobRoleId) ||
                    role.jobRollName.toLowerCase() == roleName.toLowerCase();
          }
          provider.selectedAgents.clear();
          provider.selectedExecutive.clear();
          provider.selectedPhoneOrderRouteId = null;
          provider.selectedPhoneOrderRegionId = null;
          provider.selectedPhoneOrderRegionName = null;
          provider.notifyListeners();
        },
        'selectedAgents': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is List) {
              provider.selectedAgents = decoded
                  .whereType<Map>()
                  .map((m) =>
                      Callbackmodel.fromJson(Map<String, dynamic>.from(m)))
                  .toList();
              provider.notifyListeners();
            }
          } catch (_) {}
        },
        'selectedExecutive': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is List) {
              provider.selectedExecutive = decoded
                  .whereType<Map>()
                  .map((m) =>
                      Callbackmodel.fromJson(Map<String, dynamic>.from(m)))
                  .toList();
              provider.notifyListeners();
            }
          } catch (_) {}
        },
        'selectedPhoneOrderRouteId': (v) {
          provider.selectedPhoneOrderRouteId = v.trim();
          provider.notifyListeners();
        },
        'selectedPhoneOrderRegionId': (v) {
          provider.selectedPhoneOrderRegionId = v.trim();
          provider.notifyListeners();
        },
        'selectedPhoneOrderRegionName': (v) {
          provider.selectedPhoneOrderRegionName = v.trim();
          provider.notifyListeners();
        },
      },
    );
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadShiftCustomerDraft(
      widget.cusID,
      context,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final error = await provider.saveShiftCustomerDraft(
      widget.cusID,
      context,
      fallbackRegion: widget.region,
      buildingName: _readAutoText(
        provider.buildingNameAutoController,
        provider.buildingNameShiftCustomerController,
      ),
      buildingNumber: _readAutoText(
        provider.buildingNumberAutoController,
        provider.buildingNumberShiftCustomerController,
      ),
    );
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
      page: 'SHIFT_LOCATION',
      cusId: widget.cusID,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearShiftCustomer();
        provider.messageController.clear();
        provider.selectedExecutive.clear();
        provider.selectedPhoneOrderRouteId = null;
        for (final role in provider.fetchShiftLocationJobRolesList) {
          role.isJobRollSelected = false;
        }
        Provider.of<MapProvider>(context, listen: false).clearMapControllers();
        final salesExPro =
            Provider.of<SalesExecutiveProvider>(context, listen: false);
        salesExPro.enquiryCustomerLocationCt.clear();
        salesExPro.selectedDeliveryDays = [];
        salesExPro.enquiryCustomerDeliveryDayCt.clear();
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
    try {
      final provider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      provider.clearShiftCustomer();
      provider.messageController.clear();
      provider.selectedExecutive.clear();
      provider.selectedPhoneOrderRouteId = null;
      for (final role in provider.fetchShiftLocationJobRolesList) {
        role.isJobRollSelected = false;
      }
    } catch (e) {
      debugPrint('Error clearing CustomerCareWebMainProvider: $e');
    }
    try {
      Provider.of<MapProvider>(context, listen: false).clearMapControllers();
    } catch (e) {
      debugPrint('Error clearing MapProvider: $e');
    }
    try {
      final salesExPro =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesExPro.enquiryCustomerLocationCt.clear();
      salesExPro.selectedDeliveryDays = [];
      salesExPro.enquiryCustomerDeliveryDayCt.clear();
    } catch (e) {
      debugPrint('Error clearing salesExPro shiftedLocation: $e');
    }
    finish(context);
  }

  Future<void> _selectDate(BuildContext context) async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.shiftingDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setShiftingDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cusID = widget.cusID;
    final docId = widget.docId;
    final isEditing = widget.isEditing;
    final region = widget.region;
    final routeId = widget.routeId;
    final customerDetailsForExistingCustomer =
        widget.customerDetailsForExistingCustomer;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = TextStyle(
      fontSize: font10,
      fontWeight: wt400,
      color: black1111,
    );

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Consumer2<CustomerCareWebMainProvider, MapProvider>(
        builder: (context2, provider, mapPro, child) {
          final selectedRegion =
              provider.regionName.isNotEmpty ? provider.regionName : region;
          final selectedRoute =
              provider.routeNo.isNotEmpty
                  ? provider.routeNo
                  : "";
          return CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(
                LogicalKeyboardKey.keyV,
                control: true,
                shift: true,
              ): () {
                _pasteFormFields(provider, mapPro);
              },
              const SingleActivator(
                LogicalKeyboardKey.keyV,
                meta: true,
                shift: true,
              ): () {
                _pasteFormFields(provider, mapPro);
              },
            },
            child: Focus(
              focusNode: _dialogFocusNode,
              autofocus: true,
              child: AlertDialog(
            backgroundColor: whiteF7F7,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Fixed header row (no scrolling)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      const Expanded(child: SizedBox.shrink()),
                      Text_Widget(
                        text: "Shift Location",
                        fontSize: font12,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ClearDraftButton(
                                    onTap: _clearDraft,
                                    isLoading: provider.isClearingCustomerCareDraft,
                                    height: 28,
                                    width: 96,
                                  ),
                                  const SizedBox(width: 8),
                                  SaveDraftButton(
                                    onTap: _saveDraft,
                                    isLoading: provider.isSavingShiftDraft,
                                    height: 28,
                                    width: 82,
                                  ),
                                  const SizedBox(width: 8),
                                  CopyButton(
                                    onTap: () => _copyFormFields(provider, mapPro),
                                    color: blue3F9D,
                                    backgroundColor: whiteFFFF,
                                    fontSize: font10,
                                  ),
                                  const SizedBox(width: 12),
                                  InkWell(
                                    canRequestFocus: false,
                                    onTap: _clearAndClose,
                                    child: const Icon(
                                      Icons.cancel,
                                      color: Colors.black,
                                      size: 25,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        textSelectionTheme: TextSelectionThemeData(
                          selectionColor: blue8ED0.withValues(alpha: 0.3),
                          selectionHandleColor: blue8ED0,
                          cursorColor: blue8ED0,
                        ),
                      ),
                      child: SizedBox(
                        width: width / 1.4,
                        child: Form(
                          key: _formKey,
                          onChanged: () {
                            _hasUserEdited = true;
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Container(
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          width: 1, color: Colors.black12),
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteFFFF,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, top: 7),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Customer Message",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: Colors.black,
                                          ),
                                          TextFormField(
                                            // initialValue: provider.messageController.text,
                                            controller:
                                                provider.messageController,
                                            // readOnly: true,

                                            decoration:
                                                textFieldDecoration.copyWith(
                                              contentPadding:
                                                  const EdgeInsets.only(top: 5),
                                            ),
                                            style: TextStyle(
                                              fontSize: font11,
                                              fontWeight: wt400,
                                              color: black1111,
                                            ),
                                            maxLines: 3,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Consumer<CustomerDetailsProvider>(
                                    builder: (context, custPro, child) {
                                      if (custPro.inHandProductIsLoading) {
                                        return const Center(
                                          child: Padding(
                                            padding: EdgeInsets.all(20.0),
                                            child: CircularProgressIndicator(
                                                color: blue3F9D),
                                          ),
                                        );
                                      }
                                      if (custPro.inHandProductData.isEmpty) {
                                        return const SizedBox.shrink();
                                      }

                                      final List<Widget> items = [];

                                      // Five Gallon Bottle
                                      if (custPro.inHandProductData[
                                              'fiveGallonBottle'] !=
                                          null) {
                                        final double depositNet = custPro
                                                .inHandProductData[
                                                    'fiveGallonBottle']
                                                    ['deposit']?['net']
                                                ?.toDouble() ??
                                            0.0;
                                        final double facilityNet = custPro
                                                .inHandProductData[
                                                    'fiveGallonBottle']
                                                    ['facility']?['net']
                                                ?.toDouble() ??
                                            0.0;
                                        final double holding =
                                            depositNet + facilityNet;
                                        if (holding > 0) {
                                          items.add(
                                            Container(
                                              margin: const EdgeInsets.only(
                                                  bottom: 10),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                    color: Colors.black12),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text_Widget(
                                                    text: "Five Gallon Bottle",
                                                    fontSize: font10,
                                                    fontweight: wt500,
                                                    color: black1111,
                                                  ),
                                                  Text_Widget(
                                                    text:
                                                        "Holding: ${holding.toStringAsFixed(0)}",
                                                    fontSize: font10,
                                                    fontweight: wt600,
                                                    color: grey9B9B,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                      }

                                      // Other products
                                      if (custPro.inHandProductData[
                                                  'products'] !=
                                              null &&
                                          custPro.inHandProductData['products']
                                              .isNotEmpty) {
                                        custPro.inHandProductData['products']
                                            .entries
                                            .forEach((entry) {
                                          final productData = entry.value;
                                          final totalCount =
                                              (productData['totalCount'] ?? 0.0)
                                                  .toDouble();
                                          if (totalCount > 0) {
                                            items.add(
                                              Container(
                                                margin: const EdgeInsets.only(
                                                    bottom: 10),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 12),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                      color: Colors.black12),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                          productData['name'] ??
                                                              'Unknown Product',
                                                      fontSize: font10,
                                                      fontweight: wt500,
                                                      color: black1111,
                                                    ),
                                                    Text_Widget(
                                                      text:
                                                          "Holding: ${totalCount.toStringAsFixed(0)}",
                                                      fontSize: font10,
                                                      fontweight: wt600,
                                                      color: grey9B9B,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }
                                        });
                                      }

                                      if (items.isEmpty)
                                        return const SizedBox.shrink();

                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "In-Hand Products",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          sizedBoxHT5,
                                          ...items,
                                        ],
                                      );
                                    },
                                  ),
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: provider.isSameBuilding,
                                        onChanged: (bool? value) {
                                          _hasUserEdited = true;
                                          provider.prefillSameBuildingData(
                                            value ?? false,
                                            customerDetailsForExistingCustomer,
                                            mapPro,
                                            context,
                                          );
                                        },
                                        activeColor: blue8ED0,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          provider.prefillSameBuildingData(
                                            !provider.isSameBuilding,
                                            customerDetailsForExistingCustomer,
                                            mapPro,
                                            context,
                                          );
                                        },
                                        child: Text(
                                          "Same Building",
                                          style: TextStyle(
                                            fontSize: font11,
                                            fontWeight: wt500,
                                            color: black1111,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    children: [
                                      Text(
                                        "Select Region",
                                        style: TextStyle(
                                          fontSize: font10,
                                          fontWeight: wt400,
                                          color: grey9B9B,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Selector<CustomerCareWebMainProvider,
                                      List<RegionModel>>(
                                    selector: (_, p) => p.regionList,
                                    builder: (context, regionList, _) {
                                      return SizedBox(
                                        child: Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          children: regionList
                                              .asMap()
                                              .entries
                                              .map((entry) {
                                            final index = entry.key;
                                            final region = entry.value;
                                            print(region.regionName);
                                            print("regionregion");

                                            return GestureDetector(
                                              onTap: () {
                                                _hasUserEdited = true;
                                                provider.selectRegion(index);
                                                provider
                                                    .updateRegionForProductPriceChange(
                                                        region.regionName);
                                                provider.toggleRegion(
                                                    region.regionName,
                                                    region.regionId);
                                                provider
                                                    .getRoutesByRegionCCForRoute(
                                                        context,
                                                        region.regionName);
                                                try {
                                                  final salesExPro = Provider
                                                      .of<SalesExecutiveProvider>(
                                                          context,
                                                          listen: false);
                                                  final selectedRoute =
                                                      provider.routeNo
                                                                  .isNotEmpty
                                                          ? provider.routeNo
                                                          : "";
                                                  salesExPro.fetchLocation(
                                                      selectedRoute,
                                                      region.regionName);
                                                } catch (e) {
                                                  print(
                                                      "Error fetching location on region select: $e");
                                                }
                                              },
                                              child: Container(
                                                width: 210,
                                                height: height / 26,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(17),
                                                  color: region.isSelected
                                                      ? blue8ED0
                                                      : whiteFFFF,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.location_on_rounded,
                                                      color: region.isSelected
                                                          ? whiteFFFF
                                                          : grey5454,
                                                      size: 14,
                                                    ),
                                                    sizedBoxWT5,
                                                    Text(
                                                      region.regionName,
                                                      style: TextStyle(
                                                        fontSize: font10,
                                                        fontWeight: wt400,
                                                        color: region.isSelected
                                                            ? whiteFFFF
                                                            : grey5454,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            RouteSelector(
                                              routeFocusNode: routeFocusNode,
                                              locationFocusNode:
                                                  locationFocusNode,
                                            ),
                                            sizedBoxWT20,
                                            Text_Widget(
                                              text: "Previous Route : ",
                                              fontSize: font11,
                                              fontweight: wt500,
                                              color: grey9B9B,
                                            ),
                                            Text_Widget(
                                              text: routeId,
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: Colors.black54,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Location",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: grey9B9B,
                                            ),
                                            const Text(
                                              ' *',
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Consumer<SalesExecutiveProvider>(
                                          builder:
                                              (context, salesExPro, child) {
                                            return Container(
                                              height: height / 18,
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.8,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                focusNode: locationFocusNode,
                                                controller: salesExPro
                                                    .enquiryCustomerLocationCt,
                                                onChanged: (val) {
                                                  final selectedRegion =
                                                      provider.regionName
                                                              .isNotEmpty
                                                          ? provider.regionName
                                                          : region;
                                                  provider.getBuildingsByRegion(
                                                      selectedRegion,
                                                      val.trim());
                                                },
                                                decoration: InputDecoration(
                                                  border: InputBorder.none,
                                                  contentPadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                    horizontal: 12,
                                                    vertical: 14,
                                                  ),
                                                  hintText:
                                                      "Select or Type Location",
                                                  hintStyle: TextStyle(
                                                    fontSize: font10,
                                                    fontWeight: wt400,
                                                    color: Colors.grey,
                                                  ),
                                                  suffixIcon: InkWell(
                                                    focusNode:
                                                        locationDropdownFocusNode,
                                                    onTap: () async {
                                                      final selectedRegion =
                                                          provider.regionName
                                                                  .isNotEmpty
                                                              ? provider
                                                                  .regionName
                                                              : region;
                                                      final selectedRoute =
                                                          provider
                                                                      .routeNo
                                                                      .isNotEmpty
                                                              ? provider
                                                                  .routeNo
                                                              : "";

                                                      salesExPro.fetchLocation(
                                                          selectedRoute,
                                                          selectedRegion);
                                                      salesExPro
                                                          .setSelectedLocation();
                                                      await showLocationBottomSheet(
                                                          context,
                                                          salesExPro
                                                              .enquiryCustomerLocationCt
                                                              .text,
                                                          selectedRoute,
                                                          selectedRegion,
                                                          _formKey,
                                                          showAddOption: false);
                                                      final loc = salesExPro
                                                          .enquiryCustomerLocationCt
                                                          .text
                                                          .trim();
                                                      if (loc.isNotEmpty) {
                                                        provider
                                                            .getBuildingsByRegion(
                                                                selectedRegion,
                                                                loc);
                                                      }
                                                    },
                                                    child: const Icon(
                                                      Icons.arrow_drop_down,
                                                      color: Colors.grey,
                                                      size: 40,
                                                    ),
                                                  ),
                                                ),
                                                style: textFieldStyle,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return 'Please select or type Location';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Building Location",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: grey9B9B,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        // ============================================================================
                                        // ORIGINAL UNTOUCHED IMPLEMENTATION (COMMENTED OUT FOR EASY REVERT)
                                        //============================================================================
                                        
                                        Container(
                                          height: height / 18,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.8,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller:
                                                mapPro.shiftLocationController,
                                            onChanged: provider
                                                    .isShiftLocationLoading
                                                ? null
                                                : (value) {
                                                    mapPro
                                                        .locationTextAdd(value);
                                                  },
                                            decoration: InputDecoration(
                                              enabled: !provider
                                                  .isShiftLocationLoading,
                                              hintText: 'Enter location',

                                              hintStyle: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: blue8ED0,
                                              ),
                                              border: InputBorder.none,
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 12,
                                              ),

                                              /// Clear Button
                                              suffixIcon: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (mapPro.selectedLocation !=
                                                          null &&
                                                      mapPro.address.isNotEmpty)
                                                    InkWell(
                                                      onTap: () {
                                                        mapPro
                                                            .clearMapControllers();
                                                      },
                                                      child: const Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 4),
                                                        child: Icon(
                                                          Icons.clear,
                                                          color: Colors.red,
                                                          size: 18,
                                                        ),
                                                      ),
                                                    ),

                                                  /// Location Icon
                                                  InkWell(
                                                    onTap: () {
                                                      callNext(
                                                        DetailedMapWebScreen(
                                                          onLocationPicked:
                                                              (LatLng location,
                                                                  String
                                                                      address) {
                                                            Future.delayed(
                                                              const Duration(
                                                                  seconds: 1),
                                                              () {
                                                                mapPro
                                                                    .setLocationAndAddress(
                                                                        location,
                                                                        address);
                                                              },
                                                            );
                                                          },
                                                        ),
                                                        context,
                                                      );
                                                    },
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 10),
                                                      child: Image.asset(
                                                        "assets/mapButton.png",
                                                        height: 22,
                                                        width: 22,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        

                                        // ============================================================================
                                        // NEW 2GIS & GOOGLE MAPS IMPLEMENTATION
                                        // Default selection: 2GIS.
                                        // ============================================================================
                                        /*
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.8,
                                          child: LocationTextfield_Widget(
                                            controller: mapPro.shiftLocationController,
                                            hint: 'Enter location',
                                            showLinkIcon: true,
                                            latitude: mapPro.selectedLocation?.latitude,
                                            longitude: mapPro.selectedLocation?.longitude,
                                            validator: (val) => null,
                                            onLocationPicked: (location, address, street) {
                                              mapPro.setLocationAndAddress(location, address);
                                            },
                                          ),
                                        ),
                                        */
                                        // Container(
                                        //   padding: const EdgeInsets.symmetric(
                                        //       horizontal: 10, vertical: 10),
                                        //   height: height / 22,
                                        //   width: MediaQuery.of(context).size.width * 0.8,
                                        //   decoration: BoxDecoration(
                                        //     color: whiteFFFF,
                                        //     borderRadius: BorderRadius.circular(12),
                                        //   ),
                                        //   child: Row(
                                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        //     children: [
                                        //       Expanded(
                                        //         child: InkWell(
                                        //           onTap: () {
                                        //             callNext(
                                        //               DetailedMapWebScreen(
                                        //                 onLocationPicked: (LatLng location, String address) {
                                        //                   Future.delayed(const Duration(seconds: 1), () {
                                        //                     mapPro.setSelectedAddress(address);
                                        //                   });
                                        //                 },
                                        //               ),
                                        //               context,
                                        //             );
                                        //           },
                                        //           child: Text_Widget(
                                        //             text: mapPro.selectedLocation != null || mapPro.address.isNotEmpty
                                        //                 ? ' ${mapPro.address}'
                                        //                 : 'No location selected',
                                        //             fontSize: font10,
                                        //             fontweight: wt400,
                                        //             color: blue8ED0,
                                        //           ),
                                        //         ),
                                        //       ),
                                        //       Row(
                                        //         mainAxisSize: MainAxisSize.min,
                                        //         children: [
                                        //           if (mapPro.selectedLocation != null || mapPro.address.isNotEmpty)
                                        //             InkWell(
                                        //               onTap: () {
                                        //                 mapPro.clearMapControllers();
                                        //               },
                                        //               child: const Padding(
                                        //                 padding: EdgeInsets.symmetric(horizontal: 8.0),
                                        //                 child: Icon(Icons.clear, color: Colors.red, size: 18),
                                        //               ),
                                        //             ),
                                        //           InkWell(
                                        //             onTap: () {
                                        //               callNext(
                                        //                 DetailedMapWebScreen(
                                        //                   onLocationPicked: (LatLng location, String address) {
                                        //                     Future.delayed(const Duration(seconds: 1), () {
                                        //                       mapPro.setSelectedAddress(address);
                                        //                     });
                                        //                   },
                                        //                 ),
                                        //                 context,
                                        //               );
                                        //             },
                                        //             child: Image.asset("assets/mapButton.png"),
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     ],
                                        //   ),
                                        // ),
                                        sizedBoxHT20,
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Street Name",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: grey9B9B,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          height: height / 22,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.8,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider
                                                .streetNameForShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                          ),
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Landmark",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: grey9B9B,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          height: height / 22,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.8,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: TextFormField(
                                            controller: provider
                                                .landmarkShiftCustomerController,
                                            decoration: textFieldDecoration,
                                            style: textFieldStyle,
                                          ),
                                        ),
                                        sizedBoxHT5,
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT16,
                                        RichText(
                                          text: TextSpan(
                                            text: 'Building Name',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.45,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          height: height / 22,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Autocomplete<BuildingNewModel>(
                                            // focusNode: buildingNameFocusNode,
                                            // textEditingController: provider.buildingNameShiftCustomerController,
                                            initialValue: TextEditingValue(
                                              text: provider
                                                  .buildingNameShiftCustomerController
                                                  .text,
                                            ),
                                            displayStringForOption: (option) =>
                                                option.buildingName,
                                            optionsBuilder:
                                                (TextEditingValue value) {
                                              if (value.text.isEmpty)
                                                return provider.buildingList;
                                              final query = value.text.toLowerCase();
                                              return provider.buildingList
                                                  .where((b) =>
                                                      b.buildingName
                                                          .toLowerCase()
                                                          .contains(query) ||
                                                      b.buildingNumber
                                                          .toLowerCase()
                                                          .contains(query) ||
                                                      (b.section != null &&
                                                          b.section!
                                                              .toLowerCase()
                                                              .contains(query)));
                                            },
                                            optionsViewBuilder:
                                                (context, onSelected, options) {
                                              return Align(
                                                alignment: Alignment.topLeft,
                                                child: Material(
                                                  elevation: 4,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: ConstrainedBox(
                                                    constraints:
                                                        const BoxConstraints(
                                                            maxHeight: 250),
                                                    child: Builder(
                                                        builder: (context) {
                                                      final int
                                                          highlightedIndex =
                                                          AutocompleteHighlightedOption
                                                              .of(context);
                                                      final optionsList =
                                                          options.toList();
                                                      return ListView(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        shrinkWrap: true,
                                                        children: [
                                                          // ✅ Existing Building List
                                                          ...optionsList
                                                              .asMap()
                                                              .entries
                                                              .map((entry) {
                                                            final index =
                                                                entry.key;
                                                            final option =
                                                                entry.value;
                                                            final isHighlighted =
                                                                highlightedIndex ==
                                                                    index;
                                                            final sec = option.section ?? '';
                                                            final route = (option.routeNumber.isNotEmpty)
                                                                ? option.routeNumber
                                                                : (provider.routeNo.isNotEmpty
                                                                    ? provider.routeNo
                                                                    : (provider.routeController.text.trim().isNotEmpty
                                                                        ? provider.routeController.text.trim()
                                                                        : widget.routeId));
                                                            final staffName =
                                                                provider.getStaffForRouteAndSection(route, sec);
                                                            final subtitleText = [
                                                              if (sec.isNotEmpty)
                                                                sec,
                                                              if (staffName.isNotEmpty)
                                                                'Staff: $staffName',
                                                            ].join(' | ');
                                                            return ListTile(
                                                              tileColor: isHighlighted
                                                                  ? blue8ED0
                                                                      .withValues(
                                                                          alpha: 0.15)
                                                                  : null,
                                                              title: Text(option
                                                                  .buildingName),
                                                              subtitle: subtitleText.isNotEmpty
                                                                  ? Text(
                                                                      subtitleText,
                                                                      style: const TextStyle(
                                                                          fontSize: 11,
                                                                          color: Colors.grey),
                                                                    )
                                                                  : null,
                                                              onTap: () =>
                                                                  onSelected(
                                                                      option),
                                                            );
                                                          }),
                                                          // const Divider(
                                                          //     height: 1),
                                                          // ListTile(
                                                          //   leading: const Icon(
                                                          //       Icons.add,
                                                          //       color:
                                                          //           blue3F9D),
                                                          //   title: const Text(
                                                          //     "Add New Building",
                                                          //     style: TextStyle(
                                                          //       color: blue3F9D,
                                                          //       fontWeight:
                                                          //           FontWeight
                                                          //               .w600,
                                                          //     ),
                                                          //   ),
                                                          //   onTap: () {
                                                          //     FocusScope.of(
                                                          //             context)
                                                          //         .unfocus();
                                                          //     final salesExPro =
                                                          //         Provider.of<
                                                          //                 SalesExecutiveProvider>(
                                                          //             context,
                                                          //             listen:
                                                          //                 false);
                                                          //     addNewBuildingBottomSheet(
                                                          //       context,
                                                          //       selectedRoute,
                                                          //       selectedRegion,
                                                          //       GlobalKey<
                                                          //           FormState>(),
                                                          //       salesExPro
                                                          //           .enquiryCustomerLocationCt
                                                          //           .text
                                                          //           .trim(),
                                                          //       initialName:
                                                          //           provider
                                                          //               .buildingNameShiftCustomerController
                                                          //               .text,
                                                          //       initialNumber:
                                                          //           provider
                                                          //               .buildingNumberShiftCustomerController
                                                          //               .text,
                                                          //     );
                                                          //   },
                                                          // ),
                                                        ],
                                                      );
                                                    }),
                                                  ),
                                                ),
                                              );
                                            },
                                            onSelected: (selected) {
                                              provider.selectedBuilding =
                                                  selected;

                                              provider
                                                  .buildingNameAutoController
                                                  .text = selected.buildingName;
                                              provider
                                                  .buildingNumberAutoController
                                                  .text = selected.buildingNumber;

                                              provider
                                                  .buildingNameShiftCustomerController
                                                  .text = selected.buildingName;
                                              provider
                                                  .buildingNumberShiftCustomerController
                                                  .text = selected.buildingNumber;
                                              if (selected.section != null &&
                                                  selected.section!.isNotEmpty) {
                                                provider.setSectionNo(selected.section!);
                                                provider.fetchStaffByRouteAndSection(
                                                    selectedRoute,
                                                    selected.section!);
                                              }
                                            },
                                            fieldViewBuilder: (context,
                                                textController,
                                                focusNode,
                                                onFieldSubmitted) {
                                              provider.buildingNameAutoController =
                                                  textController;

                                              return TextFormField(
                                                controller: textController,
                                                focusNode: focusNode,
                                                decoration: textFieldDecoration,
                                                onFieldSubmitted: (value) {
                                                  onFieldSubmitted();
                                                },
                                                onChanged: (value) {
                                                  provider.selectedBuilding =
                                                      null;
                                                  provider
                                                      .buildingNameShiftCustomerController
                                                      .text = value;
                                                },
                                                validator: (value) {
                                                  final name = (value ??
                                                          provider
                                                              .buildingNameShiftCustomerController
                                                              .text)
                                                      .trim();
                                                  final number = provider
                                                          .buildingNumberAutoController
                                                          .text
                                                          .isNotEmpty
                                                      ? provider
                                                          .buildingNumberAutoController
                                                          .text
                                                          .trim()
                                                      : provider
                                                          .buildingNumberShiftCustomerController
                                                          .text
                                                          .trim();
                                                  if (name.isEmpty &&
                                                      number.isEmpty) {
                                                    return 'Enter Building Name or Number';
                                                  }
                                                  return null;
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                text: 'Building Number',
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  // TextSpan(
                                                  //   text: ' *',
                                                  //   style: TextStyle(
                                                  //     color: Colors.red,
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            ),

                                            // Floor Number with red star
                                            RichText(
                                              text: TextSpan(
                                                text: 'Floor Number',
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            RichText(
                                            text: TextSpan(
                                              text: 'Room Number',
                                              style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                height: height / 22,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Autocomplete<
                                                    BuildingNewModel>(
                                                  // focusNode: buildingNumberFocusNode,
                                                  // textEditingController: provider.buildingNumberShiftCustomerController,
                                                  initialValue:
                                                      TextEditingValue(
                                                    text: provider
                                                        .buildingNumberShiftCustomerController
                                                        .text,
                                                  ),
                                                  displayStringForOption:
                                                      (option) =>
                                                          option.buildingNumber,
                                                  optionsBuilder:
                                                      (TextEditingValue value) {
                                                    if (value.text.isEmpty)
                                                      return provider
                                                          .buildingList;

                                                    final query = value.text.toLowerCase();
                                                    return provider.buildingList
                                                        .where((b) =>
                                                            b.buildingNumber
                                                                .toLowerCase()
                                                                .contains(query) ||
                                                            b.buildingName
                                                                .toLowerCase()
                                                                .contains(query) ||
                                                            (b.section != null &&
                                                                b.section!
                                                                    .toLowerCase()
                                                                    .contains(query)));
                                                  },
                                                  optionsViewBuilder: (context,
                                                      onSelected, options) {
                                                    return Align(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: Material(
                                                        elevation: 4,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                        child: ConstrainedBox(
                                                          constraints:
                                                              const BoxConstraints(
                                                                  maxHeight:
                                                                      250),
                                                          child: Builder(
                                                              builder:
                                                                  (context) {
                                                            final int
                                                                highlightedIndex =
                                                                AutocompleteHighlightedOption
                                                                    .of(context);
                                                            final optionsList =
                                                                options
                                                                    .toList();
                                                            return ListView(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              shrinkWrap: true,
                                                              children: [
                                                                ...optionsList
                                                                    .asMap()
                                                                    .entries
                                                                    .map(
                                                                        (entry) {
                                                                  final index =
                                                                      entry.key;
                                                                  final option =
                                                                      entry
                                                                          .value;
                                                                  final isHighlighted =
                                                                      highlightedIndex ==
                                                                          index;
                                                                  final sec = option.section ?? '';
                                                                  final route = (option.routeNumber.isNotEmpty)
                                                                      ? option.routeNumber
                                                                      : (provider.routeNo.isNotEmpty
                                                                          ? provider.routeNo
                                                                          : (provider.routeController.text.trim().isNotEmpty
                                                                              ? provider.routeController.text.trim()
                                                                              : widget.routeId));
                                                                  final staffName =
                                                                      provider.getStaffForRouteAndSection(route, sec);
                                                                  final subtitleText = [
                                                                    if (option.buildingName.isNotEmpty)
                                                                      option.buildingName,
                                                                    if (sec.isNotEmpty)
                                                                      sec,
                                                                    if (staffName.isNotEmpty)
                                                                      'Staff: $staffName',
                                                                  ].join(' | ');
                                                                  return ListTile(
                                                                    tileColor: isHighlighted
                                                                        ? blue8ED0
                                                                            .withValues(alpha: 0.15)
                                                                        : null,
                                                                    title: Text(
                                                                        option
                                                                            .buildingNumber.isNotEmpty
                                                                            ? option.buildingNumber
                                                                            : option.buildingName),
                                                                    subtitle: subtitleText.isNotEmpty
                                                                        ? Text(
                                                                            subtitleText,
                                                                            style: const TextStyle(
                                                                                fontSize: 11,
                                                                                color: Colors.grey),
                                                                          )
                                                                        : null,
                                                                    onTap: () =>
                                                                        onSelected(
                                                                            option),
                                                                  );
                                                                }),
                                                                const Divider(
                                                                    height: 1),
                                                                ListTile(
                                                                  leading: const Icon(
                                                                      Icons.add,
                                                                      color:
                                                                          blue3F9D),
                                                                  title: const Text(
                                                                    "Add New Building",
                                                                    style:
                                                                        TextStyle(
                                                                      color:
                                                                          blue3F9D,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                  onTap: () {
                                                                    FocusScope.of(
                                                                            context)
                                                                        .unfocus();
                                                                    final salesExPro = Provider.of<
                                                                            SalesExecutiveProvider>(
                                                                        context,
                                                                        listen:
                                                                            false);
                                                                    addNewBuildingBottomSheet(
                                                                      context,
                                                                      selectedRoute,
                                                                      selectedRegion,
                                                                      GlobalKey<
                                                                          FormState>(),
                                                                      salesExPro
                                                                          .enquiryCustomerLocationCt
                                                                          .text
                                                                          .trim(),
                                                                      initialName: provider
                                                                          .buildingNameShiftCustomerController
                                                                          .text,
                                                                      initialNumber: provider
                                                                          .buildingNumberShiftCustomerController
                                                                          .text,
                                                                    );
                                                                  },
                                                                ),
                                                              ],
                                                            );
                                                          }),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  onSelected: (selected) {
                                                    provider.selectedBuilding =
                                                        selected;

                                                    provider.buildingNumberAutoController
                                                            .text =
                                                        selected.buildingNumber;
                                                    provider.buildingNameAutoController
                                                            .text =
                                                        selected.buildingName;

                                                    provider.buildingNumberShiftCustomerController
                                                            .text =
                                                        selected.buildingNumber;
                                                    provider.buildingNameShiftCustomerController
                                                            .text =
                                                        selected.buildingName;
                                                    if (selected.section != null &&
                                                        selected.section!.isNotEmpty) {
                                                      provider.setSectionNo(selected.section!);
                                                      provider.fetchStaffByRouteAndSection(
                                                          selectedRoute,
                                                          selected.section!,
                                                          region: selectedRegion);
                                                    }
                                                  },
                                                  fieldViewBuilder: (context,
                                                      textController,
                                                      focusNode,
                                                      onFieldSubmitted) {
                                                    // 🔥 LINK controllers
                                                    provider.buildingNumberAutoController =
                                                        textController;

                                                    return TextFormField(
                                                      controller:
                                                          textController,
                                                      focusNode: focusNode,
                                                      decoration:
                                                          textFieldDecoration,
                                                      onFieldSubmitted:
                                                          (value) {
                                                        onFieldSubmitted();
                                                      },
                                                      onChanged: (value) {
                                                        provider.selectedBuilding =
                                                            null;
                                                        provider
                                                            .buildingNumberShiftCustomerController
                                                            .text = value;
                                                      },
                                                      validator: (value) {
                                                        final number = (value ??
                                                                provider
                                                                    .buildingNumberShiftCustomerController
                                                                    .text)
                                                            .trim();
                                                        final name = provider
                                                                .buildingNameAutoController
                                                                .text
                                                                .isNotEmpty
                                                            ? provider
                                                                .buildingNameAutoController
                                                                .text
                                                                .trim()
                                                            : provider
                                                                .buildingNameShiftCustomerController
                                                                .text
                                                                .trim();
                                                        if (name.isEmpty &&
                                                            number.isEmpty) {
                                                          return 'Enter Building Name or Number';
                                                        }
                                                        return null;
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                height: height / 22,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  controller: provider
                                                      .floorNumberShiftCustomerController,
                                                  decoration:
                                                      textFieldDecoration,
                                                  style: textFieldStyle,
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      return 'This cannot be empty';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                height: height / 22,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  controller: provider
                                                      .roomNumberShiftCustomerController,
                                                  decoration:
                                                      textFieldDecoration,
                                                  style: textFieldStyle,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return 'This cannot be empty';
                                                  }
                                                  return null;
                                                },),
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // RichText(
                                            //   text: TextSpan(
                                            //     text: 'DSR',
                                            //     style: TextStyle(
                                            //       fontSize: font10,
                                            //       fontWeight: wt400,
                                            //       color: grey9B9B,
                                            //     ),
                                            //     children: const [
                                            //       TextSpan(
                                            //         text: ' *',
                                            //         style: TextStyle(
                                            //           color: Colors.red,
                                            //         ),
                                            //       ),
                                            //     ],
                                            //   ),
                                            // ),
                                            RichText(
                                              text: TextSpan(
                                                text:
                                                    'Bottles carried during shift',
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                        color: Colors.red,
                                                        fontSize: 12),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            // Expanded(
                                            //   child: Container(
                                            //     padding: const EdgeInsets.symmetric(vertical: 10),
                                            //     height: height / 22,
                                            //     decoration: BoxDecoration(
                                            //       color: whiteFFFF,
                                            //       borderRadius: BorderRadius.circular(12),
                                            //     ),
                                            //     child: TextFormField(
                                            //       validator: (value) {
                                            //         if (value == null || value.trim().isEmpty) {
                                            //           return 'This cannot be empty';
                                            //         }
                                            //
                                            //         return null;
                                            //       },
                                            //       enabled: false,
                                            //       initialValue: provider.dsrBottle,
                                            //       decoration: textFieldDecoration,
                                            //       style: textFieldStyle,
                                            //     ),
                                            //   ),
                                            // ),
                                            // const SizedBox(width: 10),
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                height: height / 22,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      return 'This cannot be empty';
                                                    }
                                                    return null;
                                                  },
                                                  controller: provider
                                                      .bottlesCarriedShiftCustomerController,
                                                  decoration:
                                                      textFieldDecoration,
                                                  style: textFieldStyle,
                                                  keyboardType:
                                                      TextInputType.number,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // Shifting Date with red asterisk
                                            RichText(
                                              text: TextSpan(
                                                text: 'Shifting Date',
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Bottles need in new location with red asterisk
                                            RichText(
                                              text: TextSpan(
                                                text:
                                                    'Bottles need in new location',
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: grey9B9B,
                                                ),
                                                children: const [
                                                  TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Selector<
                                                  CustomerCareWebMainProvider,
                                                  ({
                                                    DateTime? date,
                                                    String? error
                                                  })>(
                                                selector: (_, p) => (
                                                  date: p.shiftingDate,
                                                  error: p.shiftingDateError
                                                ),
                                                builder: (context, data, _) {
                                                  return Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () =>
                                                            _selectDate(
                                                                context),
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10,
                                                                  vertical: 10),
                                                          height: height / 22,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                            border: Border.all(
                                                                color: Colors
                                                                    .black12),
                                                          ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text_Widget(
                                                                text: data.date !=
                                                                        null
                                                                    ? "${data.date!.day}-${data.date!.month}-${data.date!.year}"
                                                                    : "Select Date",
                                                                fontSize:
                                                                    font10,
                                                                fontweight:
                                                                    wt400,
                                                                color:
                                                                    black1111,
                                                              ),
                                                              const Icon(
                                                                  Icons
                                                                      .calendar_month,
                                                                  color:
                                                                      blue3F9D,
                                                                  size: 15),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      if (data.error != null)
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 5,
                                                                  left: 8),
                                                          child: Text(
                                                            data.error!,
                                                            style:
                                                                const TextStyle(
                                                                    color: Colors
                                                                        .red,
                                                                    fontSize:
                                                                        10),
                                                          ),
                                                        ),
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                height: height / 22,
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      return 'This cannot be empty';
                                                    }
                                                    return null;
                                                  },
                                                  controller: provider
                                                      .bottlesNeededShiftCustomerController,
                                                  decoration:
                                                      textFieldDecoration,
                                                  style: textFieldStyle,
                                                  keyboardType:
                                                      TextInputType.number,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,
                                        Consumer<SalesExecutiveProvider>(
                                          builder:
                                              (context, salesExPro, child) {
                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                DeliveryDaySelectionButton_Widget(
                                                  provider: salesExPro,
                                                  isMandatory: false,
                                                ),
                                                SelectedDeliveryDaysChips_Widget(
                                                    provider: salesExPro),
                                              ],
                                            );
                                          },
                                        ),
                                        sizedBoxHT10,
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Upload Photo",
                                      fontSize: font11,
                                      color: grey5454,
                                      fontweight: wt400,
                                    ),
                                    sizedBoxHT5,
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, value12, child) {
                                        return value12
                                                    .selectedShiftLocationImage !=
                                                null
                                            ? GestureDetector(
                                                onTap: () {
                                                  value12.pickTicketImage(
                                                      context,
                                                      "shift_location",
                                                      "",
                                                      0);
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 10),
                                                  height: height / 4,
                                                  width: width / 4,
                                                  // width: formElementWidth,
                                                  decoration: BoxDecoration(
                                                    color: whiteF4F4,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Image.memory(
                                                    value12
                                                        .selectedShiftLocationImage!,
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                              )
                                            : InkWell(
                                                onTap: () {
                                                  value12.pickTicketImage(
                                                      context,
                                                      "shift_location",
                                                      "",
                                                      0);
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 7),
                                                  height: height / 15.5,
                                                  width: width / 4,
                                                  // width: formElementWidth,
                                                  decoration: BoxDecoration(
                                                    color: blueDBF3,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Align(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        child: Text_Widget(
                                                          text: "Upload Photo",
                                                          fontSize: font11,
                                                          fontweight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      const Icon(
                                                        Icons
                                                            .add_photo_alternate_outlined,
                                                        color: violet3F9D,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              ///
                              ///
                              // Order section
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.04),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Consumer<CustomerCareWebMainProvider>(
                                    builder: (context65, value, child) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            "Order ",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          IconButton(
                                            icon: value.isOrderDetailsVisible
                                                ? const Icon(
                                                    Icons.keyboard_arrow_up)
                                                : const Icon(
                                                    Icons.keyboard_arrow_down),
                                            onPressed: () {
                                              value.toggleOrderDetailsVisible();
                                            },
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(),
                                          ),
                                        ],
                                      ),
                                      Visibility(
                                          visible: value.isOrderDetailsVisible,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Divider(),

                                              // value.selectedIndex == 1 ?
                                              // Padding(
                                              //   padding: const EdgeInsets.only(
                                              //       top: 8, bottom: 16),
                                              //   child: SizedBox(
                                              //     width: 200,
                                              //     child: Column(
                                              //       crossAxisAlignment:
                                              //       CrossAxisAlignment.start,
                                              //       children: [
                                              //         const Text(
                                              //           "Delivery Date",
                                              //           style: TextStyle(
                                              //             fontSize: 12,
                                              //             fontWeight: FontWeight.w500,
                                              //             color: Color(0xFF9B9B9B),
                                              //           ),
                                              //         ),
                                              //         const SizedBox(height: 8),
                                              //         InkWell(
                                              //           onTap: () async {
                                              //             final pickedDate =
                                              //             await showDatePicker(
                                              //               context: context,
                                              //               initialDate: log
                                              //                   .selectedDeliveryDate, // Use provider value
                                              //               firstDate: DateTime.now()
                                              //                   .subtract(const Duration(
                                              //                   days: 30)),
                                              //               lastDate: DateTime.now().add(
                                              //                   const Duration(
                                              //                       days: 365)),
                                              //             );
                                              //             if (pickedDate != null) {
                                              //               log.setDeliveryDate(
                                              //                   pickedDate); // Use provider method
                                              //             }
                                              //           },
                                              //           child: Container(
                                              //             padding:
                                              //             const EdgeInsets.symmetric(
                                              //                 horizontal: 16,
                                              //                 vertical: 12),
                                              //             decoration: BoxDecoration(
                                              //               color: Colors.white,
                                              //               borderRadius:
                                              //               BorderRadius.circular(12),
                                              //               border: Border.all(
                                              //                   color: greyF4F4),
                                              //             ),
                                              //             child: Row(
                                              //               mainAxisAlignment:
                                              //               MainAxisAlignment
                                              //                   .spaceBetween,
                                              //               children: [
                                              //                 Text(
                                              //                   "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
                                              //                   style: const TextStyle(
                                              //                     fontSize: 14,
                                              //                     fontWeight:
                                              //                     FontWeight.w400,
                                              //                   ),
                                              //                 ),
                                              //                 const Icon(
                                              //                   Icons.calendar_month,
                                              //                   color: Color(0xFF3F9DD1),
                                              //                   size: 18,
                                              //                 ),
                                              //               ],
                                              //             ),
                                              //           ),
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                              // )
                                              // :const SizedBox(),
                                              // // Bottle counter
                                              // _buildCounter(
                                              //   label: "Five Gallon Bottle",
                                              //   price: "6.5 AED / Bottle",
                                              //   value: log.bottleCount,
                                              //   onChanged: (value) {
                                              //     log.updateBottleCount(value);
                                              //   },
                                              // ),

                                              // sizedBoxHT5,
                                              // value.selectedProductsForCC.isNotEmpty
                                              //     ? ListView.builder(
                                              //         shrinkWrap: true,
                                              //         itemCount:
                                              //             value.selectedProductsForCC.length,
                                              //         itemBuilder: (context, index) {
                                              //           final product =
                                              //               value.selectedProductsForCC[index];
                                              //           return Stack(
                                              //             children: [
                                              //               Container(
                                              //                 padding: EdgeInsets.symmetric(
                                              //                     vertical: 4),
                                              //                 margin: EdgeInsets.symmetric(
                                              //                     vertical: 4, horizontal: 2),
                                              //                 decoration: BoxDecoration(
                                              //                   color: whiteFFFF,
                                              //                   boxShadow: [
                                              //                     BoxShadow(
                                              //                       color: Colors.black
                                              //                           .withOpacity(0.04),
                                              //                       blurRadius: 8,
                                              //                       offset: const Offset(0, 2),
                                              //                     ),
                                              //                   ],
                                              //                   borderRadius:
                                              //                       BorderRadius.circular(12),
                                              //                 ),
                                              //                 child: Padding(
                                              //                   padding:
                                              //                       const EdgeInsets.symmetric(
                                              //                           horizontal: 10,
                                              //                           vertical: 12),
                                              //                   child: Column(
                                              //                     children: [
                                              //                       Row(
                                              //                         mainAxisAlignment:
                                              //                             MainAxisAlignment
                                              //                                 .spaceBetween,
                                              //                         children: [
                                              //                           Text_Widget(
                                              //                             text: product
                                              //                                 .productName!,
                                              //                             fontSize: font12,
                                              //                             fontweight: wt400,
                                              //                             color: blue3F9D,
                                              //                           ),
                                              //                           Text_Widget(
                                              //                             text: product
                                              //                                 .displayPrice,
                                              //                             fontSize: font12,
                                              //                             fontweight: wt400,
                                              //                             color: blue3F9D,
                                              //                           ),
                                              //                         ],
                                              //                       ),
                                              //                       sizedBoxHT15,
                                              //                       Row(
                                              //                         mainAxisAlignment:
                                              //                             MainAxisAlignment
                                              //                                 .spaceBetween,
                                              //                         children: [
                                              //                           Row(
                                              //                             children: [
                                              //                               Icon(
                                              //                                   Icons
                                              //                                       .sell_outlined,
                                              //                                   size: 17),
                                              //                               sizedBoxWT10,
                                              //                               Text_Widget(
                                              //                                 text: "Sales",
                                              //                                 fontSize: font12,
                                              //                                 fontweight: wt600,
                                              //                                 color: black1111,
                                              //                               ),
                                              //                             ],
                                              //                           ),
                                              //                           Row(
                                              //                             children: [
                                              //                               GestureDetector(
                                              //                                 onTap: () {
                                              //                                   value
                                              //                                       .decreaseProductQuantity(
                                              //                                           index);
                                              //                                 },
                                              //                                 child: CircleAvatar(
                                              //                                   backgroundColor:
                                              //                                       blueF3FF,
                                              //                                   radius: 12,
                                              //                                   child: Icon(
                                              //                                     Icons.remove,
                                              //                                     color: blue3F9D,
                                              //                                     size: 15,
                                              //                                   ),
                                              //                                 ),
                                              //                               ),
                                              //                               sizedBoxWT10,
                                              //                               Text_Widget(
                                              //                                 text:
                                              //                                     "${value.getProductQuantity(index)}",
                                              //                                 fontSize: font14,
                                              //                                 fontweight: wt500,
                                              //                                 color: black1111,
                                              //                               ),
                                              //                               sizedBoxWT10,
                                              //                               GestureDetector(
                                              //                                 onTap: () {
                                              //                                   value
                                              //                                       .increaseProductQuantity(
                                              //                                           index);
                                              //                                 },
                                              //                                 child: CircleAvatar(
                                              //                                   radius: 12,
                                              //                                   backgroundColor:
                                              //                                       blueF3FF,
                                              //                                   child: Icon(
                                              //                                     Icons.add,
                                              //                                     color: blue3F9D,
                                              //                                     size: 15,
                                              //                                   ),
                                              //                                 ),
                                              //                               ),
                                              //                             ],
                                              //                           ),
                                              //                         ],
                                              //                       ),
                                              //                     ],
                                              //                   ),
                                              //                 ),
                                              //               ),
                                              //               Positioned(
                                              //                 top: -5,
                                              //                 right: -5,
                                              //                 child: IconButton(
                                              //                   icon: Icon(
                                              //                     Icons.close,
                                              //                     size: 16,
                                              //                     color: black0000,
                                              //                   ),
                                              //                   onPressed: () {
                                              //                     value.removeProduct(index);
                                              //                   },
                                              //                 ),
                                              //               )
                                              //             ],
                                              //           );
                                              //         },
                                              //       )
                                              //     : Text("No Products"),
                                              //
                                              // sizedBoxHT10,
                                              // // Add other product dropdown
                                              // Align(
                                              //   alignment: Alignment.center,
                                              //   child:  AddOtherProductDropDown(region: "",),
                                              // ),

                                              // Urgent order checkbox

                                              value.selectedProductsForCC
                                                      .isNotEmpty
                                                  ? Wrap(
                                                      spacing: 8,
                                                      runSpacing: 8,
                                                      children: List.generate(
                                                          value
                                                              .selectedProductsForCC
                                                              .length, (index) {
                                                        final product = value
                                                                .selectedProductsForCC[
                                                            index];

                                                        if (product
                                                                .productName ==
                                                            "Empty Five Gallon Bottle")
                                                          return const SizedBox();

                                                        return Container(
                                                          width: 500,
                                                          height:
                                                              120, // set fixed width for small containers
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical: 4,
                                                                  horizontal:
                                                                      4),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                            border: Border.all(
                                                                color: Colors
                                                                    .black,
                                                                width: 0.5),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        12),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text_Widget(
                                                                      text: product
                                                                          .productName,
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt600,
                                                                      color:
                                                                          blue51C2,
                                                                    ),
                                                                    Text_Widget(
                                                                      text: product
                                                                          .displayPrice,
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt600,
                                                                      color:
                                                                          blue51C2,
                                                                    ),
                                                                  ],
                                                                ),
                                                                sizedBoxHT15,
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        const Icon(
                                                                            Icons
                                                                                .sell_outlined,
                                                                            size:
                                                                                17),
                                                                        sizedBoxWT10,
                                                                        Text_Widget(
                                                                          text:
                                                                              "Qty",
                                                                          fontSize:
                                                                              font12,
                                                                          fontweight:
                                                                              wt600,
                                                                          color:
                                                                              black1111,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        SizedBox(
                                                                          width:
                                                                              400,
                                                                          height:
                                                                              50,
                                                                          child:
                                                                              TextFormField(
                                                                            controller:
                                                                                value.selectedProducts[index].proQuantity,
                                                                            keyboardType:
                                                                                const TextInputType.numberWithOptions(decimal: true),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style:
                                                                                TextStyle(
                                                                              fontSize: font14,
                                                                              fontWeight: FontWeight.w500,
                                                                              color: black1111,
                                                                            ),
                                                                            decoration:
                                                                                InputDecoration(
                                                                              hintText: "Enter quantity",
                                                                              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: font12),
                                                                              isDense: true,
                                                                              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                                                              filled: true,
                                                                              fillColor: greyF4F4,
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.circular(8),
                                                                                borderSide: const BorderSide(color: Colors.black12),
                                                                              ),
                                                                              enabledBorder: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.circular(8),
                                                                                borderSide: const BorderSide(color: Colors.black26),
                                                                              ),
                                                                              focusedBorder: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.circular(8),
                                                                                borderSide: const BorderSide(color: blue3F9D),
                                                                              ),
                                                                            ),
                                                                            inputFormatters: [
                                                                              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                                                                            ],
                                                                            onChanged:
                                                                                (newValue) {
                                                                              final parsedValue = double.tryParse(newValue) ?? 1.0;
                                                                              value.updateQuantity(index, parsedValue);
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        );
                                                      }),
                                                    )
                                                  : const Text("No Products"),

                                              sizedBoxHT10,
                                        //  Consumer<CustomerCareWebMainProvider>(
                                        //    builder: (context, p, _) {
                                        //      final sec = p.sectionNo ?? p.selectedBuilding?.section ?? '';
                                        //      final staff = p.sectionStaffMap[sec] ?? (p.salesmanName != '-' ? p.salesmanName : '');
                                        //      if (sec.isEmpty && staff.isEmpty) return const SizedBox.shrink();
                                        //      return Container(
                                        //        margin: const EdgeInsets.only(bottom: 10),
                                        //        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        //        decoration: BoxDecoration(
                                        //          color: blue8ED0.withOpacity(0.1),
                                        //          borderRadius: BorderRadius.circular(8),
                                        //          border: Border.all(color: blue8ED0.withOpacity(0.3)),
                                        //        ),
                                        //        child: Row(
                                        //          mainAxisSize: MainAxisSize.min,
                                        //          children: [
                                        //            const Icon(Icons.person, size: 16, color: blue3F9D),
                                        //            const SizedBox(width: 8),
                                        //            Text(
                                        //              [
                                        //                if (sec.isNotEmpty) "$sec",
                                        //                if (staff.isNotEmpty) "Staff Name: $staff",
                                        //              ].join("  |  "),
                                        //              style: const TextStyle(
                                        //                fontSize: 12,
                                        //                fontWeight: FontWeight.w600,
                                        //                color: black1111,
                                        //              ),
                                        //            ),
                                        //          ],
                                        //        ),
                                        //      );
                                        //    },
                                        //  ),
                                              AddOtherProductDropDown(
                                                region: value
                                                            .regionForProductPriceChange ==
                                                        ""
                                                    ? region
                                                    : value
                                                        .regionForProductPriceChange,
                                                from: 'shift location',
                                              ),
                                              const SizedBox(
                                                height: 32,
                                              ),
                                            ],
                                          )),

                                      ///
                                      // InkWell(
                                      //   onTap: () {
                                      //     log.toggleUrgency(!log.isUrgent);
                                      //   },
                                      //   borderRadius: BorderRadius.circular(20),
                                      //   child: Container(
                                      //     padding: const EdgeInsets.symmetric(
                                      //         horizontal: 16, vertical: 8),
                                      //     decoration: BoxDecoration(
                                      //       color:
                                      //           log.isUrgent ? green00A82A : Colors.white,
                                      //       borderRadius: BorderRadius.circular(20),
                                      //       border: Border.all(
                                      //         color: log.isUrgent
                                      //             ? Colors.transparent
                                      //             : const Color(0xFFEEEEEE),
                                      //       ),
                                      //     ),
                                      //     child: Row(
                                      //       mainAxisSize: MainAxisSize.min,
                                      //       children: [
                                      //         Icon(
                                      //           log.isUrgent
                                      //               ? Icons.check_circle
                                      //               : Icons.circle_outlined,
                                      //           size: 16,
                                      //           color: log.isUrgent
                                      //               ? Colors.white
                                      //               : const Color(0xFF9B9B9B),
                                      //         ),
                                      //         const SizedBox(width: 6),
                                      //         Text(
                                      //           "Very Urgent Order",
                                      //           style: TextStyle(
                                      //             fontSize: 12,
                                      //             fontWeight: FontWeight.w500,
                                      //             color: log.isUrgent
                                      //                 ? Colors.white
                                      //                 : const Color(0xFF545454),
                                      //           ),
                                      //         ),
                                      //       ],
                                      //     ),
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 8,
                                      // ),
                                      // Urgent order checkbox

                                      // Payment section
                                      // _buildPaymentSection(),

                                      // Assignment section
                                    ],
                                  );
                                }),
                              ),

                              ///
                              Column(
                                children: [
                                  sizedBoxHT20,
                                  sizedBoxHT10,
                                  // const PaymentType_Widget(),
                                  const AssigncheckboxforcustomerShiftLocation(),
                                  Consumer<CustomerCareWebMainProvider>(
                                      builder: (context1, provider, child) {
                                    String displayText = '';
                                    if (provider.selectedAgents.isNotEmpty) {
                                      displayText = provider.selectedAgents
                                          .map((a) => a.agentName)
                                          .join(', ');
                                    } else if (provider
                                        .selectedExecutive.isNotEmpty) {
                                      displayText = provider.selectedExecutive
                                          .map((a) => a.agentName)
                                          .join(', ');
                                    } else if (provider.selectedPhoneOrderRouteId !=
                                            null &&
                                        provider.selectedPhoneOrderRouteId!
                                            .isNotEmpty &&
                                        provider.fetchShiftLocationJobRolesList
                                            .any((r) =>
                                                r.jobRollName == 'Route' &&
                                                r.isJobRollSelected)) {
                                      displayText =
                                          'Route: ${provider.selectedPhoneOrderRouteId}';
                                    }

                                    return Align(
                                        alignment: Alignment.bottomLeft,
                                        child: Text(displayText));
                                  }),
                                  sizedBoxHT25,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        onTap: _clearAndClose,
                                        child: Container(
                                          height: 48,
                                          width: width / 3.9,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(25),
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
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Consumer<CustomerCareWebMainProvider>(
                                        builder: (context1, value10, child) {
                                          return InkWell(
                                            onTap: () async {
                                              if (!_formKey.currentState!
                                                  .validate()) return;

                                              final bName = value10
                                                      .buildingNameAutoController
                                                      .text
                                                      .trim()
                                                      .isNotEmpty
                                                  ? value10
                                                      .buildingNameAutoController
                                                      .text
                                                      .trim()
                                                  : value10
                                                      .buildingNameShiftCustomerController
                                                      .text
                                                      .trim();
                                              final bNumber = value10
                                                      .buildingNumberAutoController
                                                      .text
                                                      .trim()
                                                      .isNotEmpty
                                                  ? value10
                                                      .buildingNumberAutoController
                                                      .text
                                                      .trim()
                                                  : value10
                                                      .buildingNumberShiftCustomerController
                                                      .text
                                                      .trim();

                                              if (bName.isEmpty &&
                                                  bNumber.isEmpty) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        "Enter Building Name or Number"),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }

                                              if (provider.shiftingDate ==
                                                  null) {
                                                provider.setShiftingDateError(
                                                    "Please select a shifting date");
                                                return;
                                              } else {
                                                provider
                                                    .setShiftingDateError(null);
                                              }
                                              final jobRoleError = provider
                                                  .validateJobAssignment(
                                                rolesList: provider
                                                    .fetchShiftLocationJobRolesList,
                                                selectedAgents:
                                                    provider.selectedAgents,
                                                selectedExecutive:
                                                    provider.selectedExecutive,
                                                selectedRouteId: provider
                                                    .selectedPhoneOrderRouteId,
                                              );
                                              if (jobRoleError != null) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(jobRoleError),
                                                    backgroundColor: Colors.red,
                                                    duration: const Duration(
                                                        seconds: 2),
                                                  ),
                                                );
                                                return;
                                              }
                                              final selectedRegion = provider
                                                  .regionList
                                                  .any((region) =>
                                                      region.isSelected);

                                              if (!selectedRegion) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        "Please select a region"),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }

                                              TicketResult result;
                                              if (isEditing) {
                                                print("editing");
                                                final currentRouteId = value10
                                                            .routeNo
                                                            .isNotEmpty ==
                                                        true
                                                    ? value10.routeNo
                                                    : routeId;

                                                result = await value10
                                                    .editShiftLocation(
                                                  cusID,
                                                  "SHIFT_LOCATION",
                                                  docId!,
                                                  context,
                                                  currentRouteId,
                                                );
                                              } else {
                                                print("Adding");
                                                final currentRouteId = value10
                                                            .routeNo
                                                            .isNotEmpty ==
                                                        true
                                                    ? value10.routeNo
                                                    : routeId;
                                                result = await value10
                                                    .addShiftLocation(
                                                        cusID,
                                                        context,
                                                        currentRouteId);
                                              }

                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(result.message),
                                                  backgroundColor:
                                                      result.success
                                                          ? Colors.green
                                                          : Colors.red,
                                                  duration: const Duration(
                                                      seconds: 2),
                                                ),
                                              );

                                              if (result.success) {
                                                await value10.deleteShiftCustomerDraft(cusID);
                                                value10.clearShiftCustomer();
                                                try {
                                                  final salesExPro = Provider
                                                      .of<SalesExecutiveProvider>(
                                                          context,
                                                          listen: false);
                                                  salesExPro
                                                      .enquiryCustomerLocationCt
                                                      .clear();
                                                  salesExPro
                                                      .selectedDeliveryDays = [];
                                                  salesExPro
                                                      .enquiryCustomerDeliveryDayCt
                                                      .clear();
                                                } catch (e) {
                                                  print(
                                                      "Error clearing salesExPro shiftedLocation: $e");
                                                }
                                                Navigator.of(context).pop();
                                              }
                                            },
                                            child: (value10
                                                        .isShiftLocationLoading ??
                                                    false)
                                                ? const Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                    color: blue3F9D,
                                                  ))
                                                : Container(
                                                    height: 48,
                                                    width: width / 3.9,
                                                    decoration: BoxDecoration(
                                                      color: blue3F9D,
                                                      boxShadow: const [
                                                        BoxShadow(
                                                            color:
                                                                Colors.black12,
                                                            blurStyle:
                                                                BlurStyle.outer,
                                                            blurRadius: 5)
                                                      ],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              25),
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
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
        },
      ),
    );
  }

  void addNewBuildingBottomSheet(BuildContext context, String route,
      String region, GlobalKey<FormState> formKey, String location,
      {String? initialName, String? initialNumber}) {
    TextEditingController searchController =
        TextEditingController(text: initialName);
    TextEditingController buildingNumberController =
        TextEditingController(text: initialNumber);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) {
        return StatefulBuilder(builder: (context58, setState) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.6,
            alignment: Alignment.topCenter,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 15,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            "Add New Building",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Consumer<CustomerCareWebMainProvider>(
                        builder: (context12, provider, child) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Row(
                                children: [
                                  Text(
                                    'Building Name',
                                    style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                            color: cl3333,
                                            fontSize: 12,
                                            fontWeight: wt400)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            TextFormField(
                              controller: searchController,
                              style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                      color: cl3333,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500)),
                              maxLines: 1,
                              keyboardType: TextInputType.name,
                              inputFormatters: [
                                CapitalizeFirstLetterFormatter(),
                              ],
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 10),
                                hintText: "Building Name",
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0)),
                                ),
                                hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: wt400,
                                    color: grey9B9B),
                              ),
                              validator: (value) {
                                if ((value == null || value.isEmpty) &&
                                    buildingNumberController.text.isEmpty) {
                                  return 'Enter Building Name or Number';
                                }

                                if (value != null &&
                                    value.isNotEmpty &&
                                    buildingNumberController.text.isNotEmpty) {
                                  bool alreadyExists =
                                      provider.buildingList.any(
                                    (location) =>
                                        location.buildingName.toLowerCase() ==
                                            value.toLowerCase() &&
                                        location.buildingNumber.toLowerCase() ==
                                            buildingNumberController.text
                                                .toLowerCase(),
                                  );
                                  if (alreadyExists) {
                                    return 'Building already exists';
                                  }
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Row(
                                children: [
                                  Text(
                                    'Building Number',
                                    style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                            color: cl3333,
                                            fontSize: 12,
                                            fontWeight: wt400)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            TextFormField(
                              controller: buildingNumberController,
                              style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                      color: cl3333,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500)),
                              maxLines: 1,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 10),
                                hintText: "Building Number",
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0)),
                                ),
                                hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: wt400,
                                    color: grey9B9B),
                              ),
                              validator: (value) {
                                if ((value == null || value.isEmpty) &&
                                    searchController.text.isEmpty) {
                                  return 'Enter Building Name or Number';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Close",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Consumer<CustomerCareWebMainProvider>(
                            builder: (context12, provider, child) {
                          return Expanded(
                            child: InkWell(
                              onTap: () async {
                                if (formKey.currentState != null &&
                                    formKey.currentState!.validate()) {
                                  String buildingName =
                                      searchController.text.isNotEmpty
                                          ? searchController.text
                                          : "";
                                  String buildingNumber =
                                      buildingNumberController.text.isNotEmpty
                                          ? buildingNumberController.text
                                          : "";

                                  final docId = DateTime.now()
                                      .microsecondsSinceEpoch
                                      .toString();
                                  await FirebaseFirestore.instance
                                      .collection('BUILDINGS')
                                      .doc(docId)
                                      .set({
                                    'BUILDING_ID': docId,
                                    'BUILDING_NAME': buildingName,
                                    'BUILDING_NUMBER': buildingNumber,
                                    'REGION': region,
                                    'REGION_ID': provider.regionId,
                                    'LOCATION': location,
                                    'ROUTE_NUMBER': route,
                                    'ROUTE': route,
                                    'ADDED_TIME': FieldValue.serverTimestamp(),
                                  });

                                  final newBuilding = BuildingNewModel(
                                    id: docId,
                                    buildingName: buildingName,
                                    buildingNumber: buildingNumber,
                                    routeNumber: route,
                                  );
                                  provider.buildingList.add(newBuilding);

                                  provider.selectedBuilding = newBuilding;
                                  provider.buildingNameShiftCustomerController
                                      .text = buildingName;
                                  provider.buildingNumberShiftCustomerController
                                      .text = buildingNumber;
                                  provider.buildingNameAutoController.text =
                                      buildingName;
                                  provider.buildingNumberAutoController.text =
                                      buildingNumber;

                                  provider.notify();
                                  Navigator.pop(context);
                                }
                              },
                              child: Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: violet3F9D,
                                    borderRadius: BorderRadius.circular(30)),
                                child: const Text(
                                  "Add",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class AssigncheckboxforcustomerShiftLocation extends StatelessWidget {
  const AssigncheckboxforcustomerShiftLocation({super.key});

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
        if (provider.fetchShiftLocationJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0;
                i < provider.fetchShiftLocationJobRolesList.length;
                i += 4)
              Row(
                children: [
                  for (int j = 0;
                      j < 4 &&
                          (i + j) <
                              provider.fetchShiftLocationJobRolesList.length;
                      j++) ...[
                    _buildCheckbox(context, provider, i + j),
                    if (j < 4 &&
                        (i + j + 1) <
                            provider.fetchShiftLocationJobRolesList.length)
                      sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(
      BuildContext context, CustomerCareWebMainProvider provider, int index) {
    print("asdffsDDAvcasvcasvdcacvxa");
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child:
              Consumer<ActivityLogsProvider>(builder: (context, value, child) {
            return Checkbox(
              value: provider
                  .fetchShiftLocationJobRolesList[index].isJobRollSelected,
              activeColor: blue8ED0,
              onChanged: (bool? newValue) async {
                print(
                    provider.fetchShiftLocationJobRolesList[index].jobRollName);
                print(
                    "provider.fetchShiftLocationJobRolesList[index].jobRollName");

                if (newValue == true &&
                    provider.fetchShiftLocationJobRolesList[index]
                            .jobRollName ==
                        'Route' &&
                    provider.routeController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select a route first."),
                    ),
                  );
                  return;
                }

                if (newValue == true) {
                  provider.selectedAgents.clear();
                  provider.selectedAll = false;
                  provider.notifyListeners();
                  provider.selectSingleRoleShiftLocation(index);
                  showLoaderDialog(context);
                  if (provider
                          .fetchShiftLocationJobRolesList[index].jobRollName ==
                      'Route') {
                    // Fetch routes from ROUTES collection
                    await provider.fetchRoutesData(context);
                    if (provider.routeController.text.trim().isNotEmpty) {
                      provider.selectedPhoneOrderRouteId =
                          provider.routeController.text.trim();
                    }
                    // Show route selection alert
                    hideLoader(context);
                    showRouteSelectionAlertForShiftCustomer(context, provider);
                  } else if (provider
                          .fetchShiftLocationJobRolesList[index].jobRollName ==
                      'Sales Manager') {
                    final selectedRegionStr = provider.regionName;
                    final selectedRouteId = provider.routeID ?? '';
                    await provider.fetchSalesMangerData(
                        '', context, selectedRouteId,
                        region: selectedRegionStr);
                    hideLoader(context);
                    selectStaffListShiftLocation(context, '');
                  } else if (provider
                          .fetchShiftLocationJobRolesList[index].jobRollName ==
                      'Sales Executive') {
                    final selectedRegionStr = provider.regionName;
                    final selectedRouteId = provider.routeID ?? '';
                    final selectedRouteNo = provider.routeNo ??
                        provider.routeController.text.trim();
                    await provider.fetchSalesExecitiveData(
                        '', context, selectedRouteId, selectedRouteNo,
                        region: selectedRegionStr);
                    hideLoader(context);
                    selectStaffListShiftLocationSalesExecutive(context, '');
                  } else {
                    hideLoader(context);
                  }

                  print(
                      "vmbjdd ${provider.fetchShiftLocationJobRolesList[index].jobRollID}"); // Call method to select only this role
                }
              },
            );
          }),
        ),
        Text_Widget(
          text: provider.fetchShiftLocationJobRolesList[index].jobRollName,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    );
  }
}

void showRouteSelectionAlertForShiftCustomer(
    BuildContext context, CustomerCareWebMainProvider provider) {
  if ((provider.selectedPhoneOrderRouteId == null ||
          provider.selectedPhoneOrderRouteId!.isEmpty) &&
      provider.routeController.text.trim().isNotEmpty) {
    provider.selectedPhoneOrderRouteId = provider.routeController.text.trim();
  }

  final String initialSearch = provider.selectedPhoneOrderRouteId ??
      provider.routeController.text.trim();
  final TextEditingController searchController =
      TextEditingController(text: initialSearch);

  showDialog(
    context: context,
    builder: (context) {
      String searchQuery = initialSearch;

      return StatefulBuilder(
        builder: (context, setState) {
          // Filter routes based on search query
          final filteredRoutes = provider.phoneOrderRoutesList.where((route) {
            final routeNumber =
                route['routeNumber']?.toString().toLowerCase() ?? '';
            final routeName =
                route['routeName']?.toString().toLowerCase() ?? '';
            final query = searchQuery.toLowerCase();
            return routeNumber.contains(query) || routeName.contains(query);
          }).toList();

          return AlertDialog(
            title: const Text('Select Route'),
            content: SizedBox(
              width: 300,
              height: 400,
              child: Column(
                children: [
                  // Search TextField
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search route...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 12),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  // Routes List
                  Expanded(
                    child: provider.phoneOrderRoutesList.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : filteredRoutes.isEmpty
                            ? const Center(child: Text('No routes found'))
                            : ListView.builder(
                                itemCount: filteredRoutes.length,
                                itemBuilder: (context, index) {
                                  final route = filteredRoutes[index];
                                  final routeNumber =
                                      route['routeNumber']?.toString() ?? 'N/A';
                                  final routeName =
                                      route['routeName']?.toString() ?? '';
                                  final routeId =
                                      route['routeId']?.toString() ?? '';

                                  final isSelected = provider
                                              .selectedPhoneOrderRouteId ==
                                          routeNumber ||
                                      provider.selectedPhoneOrderRouteId ==
                                          routeName ||
                                      provider.selectedPhoneOrderRouteId ==
                                          routeId ||
                                      provider.routeController.text.trim() ==
                                          routeNumber ||
                                      provider.routeController.text.trim() ==
                                          routeName;

                                  return Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 2),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.blue.shade50
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      border: isSelected
                                          ? Border.all(
                                              color: Colors.blue, width: 2)
                                          : null,
                                    ),
                                    child: ListTile(
                                      title: Text(
                                        'Route: $routeNumber',
                                        style: TextStyle(
                                          fontWeight: isSelected
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: isSelected
                                              ? Colors.blue
                                              : Colors.black,
                                        ),
                                      ),
                                      trailing: isSelected
                                          ? const Icon(Icons.check_circle,
                                              color: Colors.blue)
                                          : null,
                                      onTap: () {
                                        provider.changeRoutId(routeNumber);
                                        if (provider.routeController.text.trim().isEmpty) {
                                          provider.routeController.text = routeNumber;
                                        }
                                        Navigator.pop(context);
                                      },
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  if (provider.fetchShiftLocationJobRolesList.isNotEmpty) {
                    final routeIndex = provider.fetchShiftLocationJobRolesList
                        .indexWhere((r) => r.jobRollName == 'Route');
                    if (routeIndex != -1) {
                      provider.fetchShiftLocationJobRolesList[routeIndex]
                          .isJobRollSelected = false;
                    }
                  }
                  provider.selectedPhoneOrderRouteId = null;
                  provider.notifyListeners();
                  Navigator.pop(context);
                },
                child: const Text('Cancel'),
              ),
            ],
          );
        },
      );
    },
  );
}

void selectStaffListShiftLocation(BuildContext context, String customer) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (provider
                              .fetchShiftLocationJobRolesList.isNotEmpty) {
                            final managerRoleIndex = provider
                                .fetchShiftLocationJobRolesList
                                .indexWhere(
                                    (r) => r.jobRollName == 'Sales Manager');
                            if (managerRoleIndex != -1) {
                              provider
                                  .fetchShiftLocationJobRolesList[
                                      managerRoleIndex]
                                  .isJobRollSelected = false;
                            }
                            provider.selectedAgents.clear();
                            provider.selectedAll = false;
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingAgents
                      ? const Center(
                          child: CircularProgressIndicator(color: Colors.blue))
                      : Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 250,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemCount: provider.salesAgentList.length +
                                  1, // +1 for "All"
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  // All Option
                                  final isSelected = provider.selectedAll;
                                  return GestureDetector(
                                    onTap: () {
                                      provider.selectAllAgents();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xffDBF3FF)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Text(
                                        "All Sales Managers",
                                        style: TextStyle(
                                            color: Color(0xff545454),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14),
                                      ),
                                    ),
                                  );
                                } else {
                                  final agent =
                                      provider.salesAgentList[index - 1];
                                  final isSelected =
                                      provider.isAgentSelected(agent);

                                  return GestureDetector(
                                    onTap: () {
                                      provider.toggleAgentSelection(agent);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xffDBF3FF)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        agent.agentName,
                                        style: const TextStyle(
                                            color: Color(0xff545454),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14),
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            provider.selectedAll
                                ? "All Sales Managers"
                                : provider.selectedAgents
                                    .map((a) => a.agentName)
                                    .join(', '),
                            style: const TextStyle(
                                color: Color(0xff545454),
                                fontSize: 12,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          if (provider.selectedAgents.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text("Please assign to at least one staff"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            Navigator.pop(context); // close the dialog
                            // Proceed with assignment logic here
                          }

                          // Send selected agents logic
                        },
                        child: const CircleAvatar(
                          backgroundColor: Colors.indigo,
                          radius: 22,
                          child: Icon(Icons.send, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );

  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
//       );
//     },
//   );
}

void selectStaffListShiftLocationSalesExecutive(
    BuildContext context, String customer) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: Colors.transparent, // to avoid double shadow
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                // Filter the salesExecutiveList based on searchQuery
                final filteredExecutives =
                    provider.salesExecutiveList.where((agent) {
                  return agent.agentName
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase());
                }).toList();

                return Container(
                  width: 350,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Assign to',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (provider
                                  .fetchShiftLocationJobRolesList.isNotEmpty) {
                                final execRoleIndex = provider
                                    .fetchShiftLocationJobRolesList
                                    .indexWhere((r) =>
                                        r.jobRollName == 'Sales Executive');
                                if (execRoleIndex != -1) {
                                  provider
                                      .fetchShiftLocationJobRolesList[
                                          execRoleIndex]
                                      .isJobRollSelected = false;
                                }
                                provider.selectedAgents.clear();
                                provider.selectedAll = false;
                                provider.selectSalesExecutiveAll = false;
                                provider.selectedExecutive.clear();
                                provider.notifyListeners();
                              }
                              Navigator.pop(context);
                            },
                            child: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search sales executive...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      provider.isLoadingExecutive
                          ? const Center(
                              child:
                                  CircularProgressIndicator(color: Colors.blue))
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                child: filteredExecutives.isEmpty
                                    ? const Center(
                                        child:
                                            Text('No Sales Executives found'))
                                    : ListView.builder(
                                        shrinkWrap: true,
                                        physics: const ScrollPhysics(),
                                        itemCount: filteredExecutives.length +
                                            (searchQuery.isEmpty
                                                ? 1
                                                : 0), // +1 for "All" only when not searching
                                        itemBuilder: (context, index) {
                                          if (searchQuery.isEmpty &&
                                              index == 0) {
                                            // All Option
                                            final isSelected = provider
                                                .selectSalesExecutiveAll;
                                            return GestureDetector(
                                              onTap: () {
                                                provider.selectAllExecutive();
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                        horizontal: 10),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? const Color(0xffDBF3FF)
                                                      : Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: const Text(
                                                  "All Sales Executives",
                                                  style: TextStyle(
                                                      color: Color(0xff545454),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            );
                                          } else {
                                            final agent = filteredExecutives[
                                                index -
                                                    (searchQuery.isEmpty
                                                        ? 1
                                                        : 0)];
                                            final isSelected = provider
                                                .isSalesExecutiveSelectedFun(
                                                    agent);

                                            return GestureDetector(
                                              onTap: () {
                                                provider
                                                    .toggleSalesExecutiveSelection(
                                                        agent);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                        horizontal: 10),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? const Color(0xffDBF3FF)
                                                      : Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  agent.agentName,
                                                  style: const TextStyle(
                                                      color: Color(0xff545454),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                              ),
                            ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                provider.selectSalesExecutiveAll
                                    ? "All Sales Executives"
                                    : provider.selectedExecutive
                                        .map((a) => a.agentName)
                                        .join(', '),
                                style: const TextStyle(
                                    color: Color(0xff545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              if (provider.selectedExecutive.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please assign to at least one staff"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else {
                                Navigator.pop(context); // close the dialog
                                // Proceed with assignment logic here
                              }

                              // Send selected agents logic
                            },
                            child: const CircleAvatar(
                              backgroundColor: Colors.indigo,
                              radius: 22,
                              child: Icon(Icons.send, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    },
  );

  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}

Widget _buildCategory(
  String region,
  String title,
  List<NewProduct> items,
  double width,
  double height,
  BuildContext context,
) {
  return Consumer<CustomerCareWebMainProvider>(
    builder: (context, provider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: font16,
            color: grey5454,
            fontweight: wt500,
          ),
          sizedBoxHT16,
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              bool isSelected = provider.isProductSelected(item.productId);

              // Get price based on region
              final priceData = item.productPrices[region] ??
                  ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
              final price = priceData.offerPrice > 0
                  ? priceData.offerPrice
                  : priceData.price;

              return InkWell(
                onTap: () {
                  provider.addProductForCC(
                    item.productId,
                    item.productName,
                    title,
                    region,
                  );

                  provider.toggleDropdown();
                },
                child: Container(
                  height: 50,
                  width: 270,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE9F6FF) : Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF0A84FF)
                          : const Color(0xffEBEBEB),
                      width: 0.91,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.outer)
                              ],
                              color: Colors.white,
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(15)),
                          child: Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.productImage}",
                              width: 30,
                              height: 30)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text_Widget(
                          text: item.productName,
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                      Text_Widget(
                        text: '${price.toStringAsFixed(0)} AED',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    },
  );
}

Widget _buildCategoryForCoupon(
  String title,
  List<CouponModelNew> items,
  double width,
  double height,
  BuildContext context,
) {
  return Consumer<CustomerCareWebMainProvider>(
    builder: (context, provider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: font12,
            color: black1111,
            fontweight: wt400,
          ),
          sizedBoxHT3,
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              bool isSelected = provider.isCoupenProductSelected(item.couponId);

              // // Get price based on region
              // final priceData = item.productPrices[region] ?? ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
              // final price =  priceData.price;

              return InkWell(
                onTap: () {
                  print("hksjkd");
                  provider.addCoupenProductForCC(
                    item.couponId,
                    item.name,
                    "coupons",
                  );

                  provider.toggleDropdown();
                },
                child: Container(
                  height: 50,
                  width: 270,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE9F6FF) : Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF0A84FF)
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.outer)
                              ],
                              color: Colors.white,
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(15)),
                          child: Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.couponImage}",
                              width: 30,
                              height: 30)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text_Widget(
                          text: item.name,
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                      Text_Widget(
                        text: '${item.couponPrice.toStringAsFixed(0)} AED',
                        fontSize: font12,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    },
  );
}
