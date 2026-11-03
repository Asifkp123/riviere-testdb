import 'package:riviere/Services/firestore_logger.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class ServiceTechProvider with ChangeNotifier{
//
//   DateTime _selectedDate = DateTime.now();
//   TimeOfDay _selectedTime = TimeOfDay.now();
//
//
//   final TextEditingController selectedDateController = TextEditingController();
//   final TextEditingController selectedTimeController = TextEditingController();
//
//
//   DateTime get selectedDate => _selectedDate;
//
//   void updateDate(DateTime date) {
//     _selectedDate = date;
//     selectedDateController.text = _formatDate(_selectedDate); // Update text
//     notifyListeners();
//   }
//
//   String _formatDate(DateTime date) {
//     return "${date.day}/${date.month}/${date.year}";
//   }
//
//   void updateTime(TimeOfDay time) {
//     _selectedTime = time;
//     selectedTimeController.text = _formatTime(_selectedTime); // Update time text
//     notifyListeners();
//   }
//   String _formatTime(TimeOfDay time) {
//     final hours = time.hour.toString().padLeft(2, '0');
//     final minutes = time.minute.toString().padLeft(2, '0');
//     return "$hours:$minutes";
//   }
//
//   List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items
//
//   bool isExpanded(int index) => _isExpandedList[index];
//   void toggle(int index) {
//     _isExpandedList[index] = !_isExpandedList[index];
//     notifyListeners();
//   }
//
//   String _selectedCategoryForServiceTech = "Facility";
//   String get selectedCategoryForServiceTech => _selectedCategoryForServiceTech;
//
//   final int _selectedCategoryForServiceTechPageIndex = 0;
//   int get selectedCategoryForServiceTechPageIndex => _selectedCategoryForServiceTechPageIndex;
//
//   void setCategoryForServiceTechCategory(String category) {
//     _selectedCategoryForServiceTech = category;
//     notifyListeners();
//   }
//
//
// }
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
//import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Constants/myColors.dart';
import '../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../Salesman/models/serviceRequestSalesman.dart';

class ServiceTechProvider with ChangeNotifier {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  String _period = "AM";

  final TextEditingController selectedDateController = TextEditingController();
  final TextEditingController selectedTimeController = TextEditingController();

  clearEstimateDateTime() {
    selectedDateController.clear();
    selectedTimeController.clear();
    notifyListeners();
  }

  DateTime get selectedDate => _selectedDate;
  TimeOfDay get selectedTime => _selectedTime;

  Future<void> selectDate(BuildContext context, String fromWhere) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      // initialDate: selectedDate,
      initialDate: fromWhere == "Postponed"
          ? DateTime.now().add(const Duration(days: 1))
          : DateTime.now(),
      lastDate: DateTime(2200),
      firstDate: fromWhere == "Postponed"
          ? DateTime.now().add(const Duration(days: 1))
          : DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      updateDate(picked);
      selectedTimeController.clear();
      notifyListeners();
    }
  }

  // Future<void> selectTime(BuildContext context) async {
  //   final TimeOfDay? picked = await showTimePicker(
  //     context: context,
  //     initialTime: TimeOfDay.now(),
  //   );
  //
  //   if (picked != null) {
  //     updateTime(picked);
  //     notifyListeners();
  //   }
  // }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay nowTime = TimeOfDay.now();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? nowTime,
    );

    if (picked != null) {
      // Convert picked time to DateTime with the selected date
      final DateTime pickedDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        picked.hour,
        picked.minute,
      );

      // Current date + time
      final DateTime nowDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        nowTime.hour,
        nowTime.minute,
      );

      // ✅ Block past times if selected date is today
      if (_selectedDate.year == DateTime.now().year &&
          _selectedDate.month == DateTime.now().month &&
          _selectedDate.day == DateTime.now().day &&
          pickedDateTime.isBefore(nowDateTime)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You can't select a past time today")),
        );
        return; // stop here
      }

      // Valid → update
      updateTime(picked);
    }
  }

  fetchEstimateDateTime(ServiceRequestSalesMan request) {
    final DateTime inProgressDate = (request.serviceDate).toDate();
    selectedDateController.text =
        DateFormat('dd-MM-yyyy').format(inProgressDate);
    selectedTimeController.text = DateFormat('hh:mm a').format(inProgressDate);
    notifyListeners();
  }

  Future<void> updateServicePendingDate(
    String fromWhere,
    String serialNumber,
    String requestId,
    DateTime updatedDateTime,
    Servicerequestcontrollers servReqPro, // pass provider
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateServicePendingDate',
    );
    try {
      // --- Step 1: Update local list first ---
      int index = servReqPro.allServiceRequests
          .indexWhere((e) => e.serviceRequestId == requestId);

      if (index != -1) {
        servReqPro.allServiceRequests[index].requestStatus = 'IN_PROGRESS';
        if (fromWhere != 'IN_PROGRESS') {
          servReqPro.allServiceRequests.removeAt(index);
        } else {
          servReqPro.allServiceRequests[index].serviceDate =
              Timestamp.fromDate(updatedDateTime);
        }

        notifyListeners();
      }

      final List<Future<void>> updateTasks = [
        FirebaseFirestore.instance
            .collection('SERVICE_REQUEST')
            .doc(requestId)
            .set({
          'ESTIMATED_SERVICE_TIME': updatedDateTime,
          'REQUEST_STATUS': 'IN_PROGRESS',
          'INPROGRESS_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true)).then((_) {
          session.trackUpdate("SERVICE_REQUEST", requestId, 1);
        }),
      ];

      if (serialNumber.trim().isNotEmpty) {
        updateTasks.add(() async {
          final querySnapShot = await FirebaseFirestore.instance
              .collection("SERIAL_NUMBER")
              .where("SERIAL_NUMBER", isEqualTo: serialNumber)
              .get();

          session.trackRead("SERIAL_NUMBER",
              "SERIAL_NUMBER=$serialNumber", querySnapShot.docs.length);

          if (querySnapShot.docs.isNotEmpty) {
            await FirebaseFirestore.instance
                .collection("SERIAL_NUMBER")
                .doc(querySnapShot.docs.first.id)
                .set({
              "STATUS": "IN_PROGRESS",
              'INPROGRESS_TIMESTAMP': FieldValue.serverTimestamp()
            }, SetOptions(merge: true));

            session.trackUpdate("SERIAL_NUMBER", querySnapShot.docs.first.id, 1);
          }
        }());
      }

      await Future.wait(updateTasks);
    } catch (e) {
      debugPrint('Error updating service request: $e');
      // Optionally, revert local change if needed
    } finally {
      session.end();
    }
  }

  void updateDate(DateTime date) {
    _selectedDate = date;
    selectedDateController.text = _formatDate(_selectedDate); // Update text
    notifyListeners();
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  // Update the selected time
  void updateTime(TimeOfDay time) {
    _selectedTime = time;
    // Set the period to AM/PM based on the selected time
    _period = time.hour >= 12 ? "PM" : "AM";
    // Update the TextEditingController with formatted time (including AM/PM)
    selectedTimeController.text = _formatTime(_selectedTime, _period);
    notifyListeners();
  }

  // Format the time with the selected period (AM/PM)
  String _formatTime(TimeOfDay time, String period) {
    final hours = time.hourOfPeriod.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return "$hours:$minutes $period"; // Format as "HH:mm AM/PM"
  }

  // Getter for the current time
  String get formattedTime => selectedTimeController.text;

  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];
  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  String _selectedCategoryForServiceTech = 'Facility';
  String get selectedCategoryForServiceTech => _selectedCategoryForServiceTech;

  int _selectedCategoryForServiceTechPageIndex = 0;
  int get selectedCategoryForServiceTechPageIndex =>
      _selectedCategoryForServiceTechPageIndex;

  void setCategoryForServiceTechCategory(String category) {
    _selectedCategoryForServiceTech = category;
    _selectedCategoryForServiceTechPageIndex =
        category == 'Facility' ? 0 : 1; // keep index in sync
    notifyListeners();
  }

  ///for uploading image

  File? addWorkFileImg;
  String workFileUrl = "";
  // Future DesignerImgGallery() async {
  //   print("image from gallery");
  //   final imagePicker = ImagePicker();
  //   final pickedImage =
  //   await imagePicker.pickImage(source: ImageSource.gallery);

  //   if (pickedImage != null) {
  //     designerCropImage(pickedImage.path, "");
  //   } else {
  //     print('No image selected.');
  //   }
  // }

  // Future DesignerImgCamera() async {
  //   print("image from camera");
  //   final imgPicker = ImagePicker();
  //   final pickedImage = await imgPicker.pickImage(source: ImageSource.camera);

  //   if (pickedImage != null) {
  //     designerCropImage(pickedImage.path, "");
  //     print("picking");
  //   } else {
  //     print('No image selected.');
  //   }
  // }

  // Future<void> designerCropImage(String path, String from) async {
  //   print("cropp the image");
  //   final croppedFile = await ImageCropper().cropImage(
  //     sourcePath: path,
  //     aspectRatioPresets: Platform.isAndroid ? [
  //       CropAspectRatioPreset.square,
  //       CropAspectRatioPreset.ratio3x2,
  //       CropAspectRatioPreset.original,
  //       CropAspectRatioPreset.ratio4x3,
  //       CropAspectRatioPreset.ratio16x9,
  //     ]
  //         : [
  //       CropAspectRatioPreset.original,
  //       CropAspectRatioPreset.square,
  //       CropAspectRatioPreset.ratio3x2,
  //       CropAspectRatioPreset.ratio4x3,
  //       CropAspectRatioPreset.ratio5x3,
  //       CropAspectRatioPreset.ratio5x4,
  //       CropAspectRatioPreset.ratio7x5,
  //       CropAspectRatioPreset.ratio16x9,
  //       CropAspectRatioPreset.ratio16x9
  //     ],
  //     uiSettings: [
  //       AndroidUiSettings(
  //           toolbarTitle: 'Cropper',
  //           toolbarColor: Colors.white,
  //           toolbarWidgetColor: Colors.black,
  //           initAspectRatio: CropAspectRatioPreset.original,
  //           lockAspectRatio: false),
  //       IOSUiSettings(
  //         title: 'Cropper',
  //       )
  //     ],
  //   );
  //   if (croppedFile != null) {
  //     addWorkFileImg = File(croppedFile.path);
  //     // print(Registerfileimg.toString() + "fofiifi");
  //     notifyListeners();
  //   }
  // }

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error: $e');
    }
  }

////////////Mark Damage/////////////////////
  ///
  bool _isDamageMarked = false;
  bool get isDamageMarked => _isDamageMarked;

  final TextEditingController damageReasonController = TextEditingController();

  void toggleMarkDamage() {
    _isDamageMarked = !_isDamageMarked;
    if (!_isDamageMarked) {
      damageReasonController.clear();
    }
    notifyListeners();
  }

  void setDamageMarked(bool value) {
    _isDamageMarked = value;
    notifyListeners();
  }

  bool _isDamageSubmitting = false;
  bool get isDamageSubmitting => _isDamageSubmitting;

  void setDamageSubmitting(bool value) {
    _isDamageSubmitting = value;
    notifyListeners();
  }

  /// ── Fields ──
  List<techProductModel> sparePartsList = [];
  Map<String, int> _selectedSparePartsQty = {};
  Map<String, int> get selectedSparePartsQty => _selectedSparePartsQty;

  List<MapEntry<techProductModel, int>> get selectedSpareParts {
    List<MapEntry<techProductModel, int>> result = [];
    for (final entry in _selectedSparePartsQty.entries) {
      try {
        final product = sparePartsList.firstWhere(
          (p) => p.productId == entry.key,
        );
        result.add(MapEntry(product, entry.value));
      } catch (_) {}
    }
    return result;
  }

  bool isSparePartsOpen = false;
  bool isLoadingSpares = false;
  String? sparePartsError;

  void toggleSparePartsDropdown(BuildContext context) {
    isSparePartsOpen = !isSparePartsOpen;
    notifyListeners();
    if (isSparePartsOpen && sparePartsList.isEmpty) {
      fetchSpareParts(context);
    }
  }

  String? _cachedSparePartsRegion;
  List<techProductModel> _cachedSparePartsList = [];

  Future<void> fetchSpareParts(BuildContext context, {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSpareParts',
    );

    try {
      final prefs = await SharedPreferences.getInstance();
      final technicianRegionId = prefs.getString('regionId') ?? '';
      final technicianRegion = prefs.getString('region') ??
          prefs.getString('serviceTechnicianRegion') ??
          '';

      // ── Serve from in-memory cache if region matches ─────────────────────
      if (!forceRefresh &&
          _cachedSparePartsRegion == technicianRegionId &&
          _cachedSparePartsList.isNotEmpty) {
        sparePartsList = List.from(_cachedSparePartsList);
        sparePartsError = null;
        isLoadingSpares = false;
        notifyListeners();
        session.end();
        return;
      }

      isLoadingSpares = true;
      sparePartsError = null;
      notifyListeners();

      final stockSnapshot = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .where('REGION_ID', isEqualTo: technicianRegionId)
          .limit(1)
          .get();

      session.trackRead("STOCKS",
          "TYPE=WAREHOUSE,REGION_ID=$technicianRegionId", stockSnapshot.docs.length);

      if (stockSnapshot.docs.isEmpty) {
        sparePartsError = 'No warehouse found for your region.';
        isLoadingSpares = false;
        notifyListeners();
        return;
      }

      final stockDocId = stockSnapshot.docs.first.id;

      final productsSnapshot = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockDocId)
          .collection('PRODUCTS')
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Spare Parts')
          .get();

      session.trackRead("STOCKS/$stockDocId/PRODUCTS",
          "PRODUCT_CATEGORY_NAME=Spare Parts", productsSnapshot.docs.length);

      sparePartsList = productsSnapshot.docs
          .map((doc) =>
              techProductModel.fromMap(doc.data(), region: technicianRegion))
          .toList();

      _cachedSparePartsRegion = technicianRegionId;
      _cachedSparePartsList = List.from(sparePartsList);
    } catch (e) {
      sparePartsError = 'Failed to load spare parts: $e';
    } finally {
      session.end();
      isLoadingSpares = false;
      notifyListeners();
    }
  }

  void incrementSparePart(BuildContext context, techProductModel product) {
    final currentQty = _selectedSparePartsQty[product.productId] ?? 0;
    if (currentQty >= product.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('${product.productName} — only ${product.stock} in stock.'),
          backgroundColor: Colors.red.shade600,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    _selectedSparePartsQty[product.productId] = currentQty + 1;
    notifyListeners();
  }

  void decrementSparePart(techProductModel product) {
    final currentQty = _selectedSparePartsQty[product.productId] ?? 0;
    if (currentQty <= 1) {
      _selectedSparePartsQty.remove(product.productId);
    } else {
      _selectedSparePartsQty[product.productId] = currentQty - 1;
    }
    notifyListeners();
  }

  DateTime? fetchedSaleDate;

  Future<void> fetchSaleDate(String serialNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSaleDate',
    );
    fetchedSaleDate = null;
    notifyListeners();

    try {
      print('════════════════════════════════');
      print('🔍 fetchSaleDate CALLED');
      print('   Input serialNumber : $serialNumber');

      final snap = await FirebaseFirestore.instance
          .collection('SERIAL_NUMBER')
          .where('SERIAL_NUMBER', isEqualTo: serialNumber)
          .limit(1)
          .get();

      session.trackRead("SERIAL_NUMBER",
          "SERIAL_NUMBER=$serialNumber", snap.docs.length);

      print('   Docs found         : ${snap.docs.length}');

      if (snap.docs.isEmpty) {
        print('❌ No document found for serialNumber: $serialNumber');

        isSparePartsOpen = false;
        selectedSpareParts.clear();
        notifyListeners();
        print('════════════════════════════════');
        return;
      }

      final doc = snap.docs.first;
      final data = doc.data();

      print('   Doc ID             : ${doc.id}');
      print('   SALE_DATE (raw)    : ${data['SALE_DATE']}');
      print('   PRODUCT_NAME       : ${data['PRODUCT_NAME']}');

      final saleDateRaw = data['SALE_DATE'];
      if (saleDateRaw != null) {
        fetchedSaleDate = DateTime.tryParse(saleDateRaw.toString());
        print('   Parsed saleDate    : $fetchedSaleDate');
      }

      isSparePartsOpen = false;
      selectedSpareParts.clear();

      print('✅ fetchSaleDate SUCCESS & State Reset Done');
      print('════════════════════════════════');

      notifyListeners();
    } catch (e) {
      print('❌ fetchSaleDate ERROR: $e');
      print('════════════════════════════════');
      fetchedSaleDate = null;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<DateTime?> fetchSaleDateAndReturn(String serialNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSaleDateAndReturn',
    );
    try {
      if (serialNumber.isEmpty) return null;

      final snap = await FirebaseFirestore.instance
          .collection('SERIAL_NUMBER')
          .where('SERIAL_NUMBER', isEqualTo: serialNumber)
          .limit(1)
          .get();

      session.trackRead("SERIAL_NUMBER",
          "SERIAL_NUMBER=$serialNumber", snap.docs.length);

      if (snap.docs.isEmpty) return null;

      final data = snap.docs.first.data();
      final saleDateRaw = data['SALE_DATE'];

      if (saleDateRaw != null) {
        return DateTime.tryParse(saleDateRaw.toString());
      }
      return null;
    } catch (e) {
      print('Error fetching sale date: $e');
      return null;
    } finally {
      session.end();
    }
  }

  final TextEditingController sparePartsSearchController =
      TextEditingController();
  String sparePartsSearchQuery = '';

  List<techProductModel> get filteredSparePartsList {
    if (sparePartsSearchQuery.isEmpty) return sparePartsList;
    return sparePartsList
        .where((p) => p.productName
            .toLowerCase()
            .contains(sparePartsSearchQuery.toLowerCase()))
        .toList();
  }

  bool isSparePartsRequested = false;

  void setIsSpareRequested(bool value) {
    isSparePartsRequested = value;

    isSparePartsOpen = false;
    notifyListeners();
  }

  void searchSpareParts(String query) {
    sparePartsSearchQuery = query;
    notifyListeners();
  }

  void clearSparePartsSearch() {
    sparePartsSearchController.clear();
    sparePartsSearchQuery = '';
    notifyListeners();
  }

  // Map<String, int> _selectedSparePartsQty = {};
  Future<void> loadSavedSpareParts(String serviceRequestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadSavedSpareParts',
    );
    try {
      print("🔄 loadSavedSpareParts CALLED for: $serviceRequestId");

      // ✅ Always clear first
      _selectedSparePartsQty = {};
      _savedSparePartsMap = {};
      // _selectedSpareParts.clear();
      notifyListeners();

      final doc = await FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .doc(serviceRequestId)
          .get();

      session.trackRead("SERVICE_REQUEST", serviceRequestId, doc.exists ? 1 : 0);

      final sparePartsList = List<Map<String, dynamic>>.from(
        doc.data()?['SPARE_PARTS_LIST'] ?? [],
      );

      print("📋 sparePartsList inside loadSavedSpareParts: $sparePartsList");

      if (sparePartsList.isEmpty) {
        print("⚠️ sparePartsList is empty — cleared and returning");
        return;
      }

      final Map<String, int> loadedQty = {};
      for (final part in sparePartsList) {
        final productId = part['PRODUCT_ID'] as String? ?? '';
        final qty = part['REQUESTED_QUANTITY'] as int? ?? 0;
        final status = part['SPARE_STATUS'] as String? ?? '';

        if (status != 'Approved') {
          print("⛔ Skipping ($status) spare: $productId");
          continue;
        }

        if (productId.isNotEmpty && qty > 0) {
          loadedQty[productId] = qty;
        }
      }

      _selectedSparePartsQty = loadedQty;
      _savedSparePartsMap = Map.from(loadedQty);
      notifyListeners();
      print("✅ loadSavedSpareParts done — loaded: $loadedQty");
    } catch (e) {
      print("❌ loadSavedSpareParts error: $e");
    } finally {
      session.end();
    }
  }

  // Store original saved spare parts map (productId → quantity)
  Map<String, int> _savedSparePartsMap = {};

  void setSavedSpareParts(Map<String, int> saved) {
    _savedSparePartsMap = Map.from(saved);
    notifyListeners();
  }

  bool get hasSparePartsChanged {
    // _savedSparePartsMap empty aanel selectedQty nokkuka
    if (_savedSparePartsMap.isEmpty) {
      return _selectedSparePartsQty.isNotEmpty;
    }

    if (_selectedSparePartsQty.length != _savedSparePartsMap.length)
      return true;

    for (final entry in _selectedSparePartsQty.entries) {
      final savedQty = _savedSparePartsMap[entry.key];
      if (savedQty == null || savedQty != entry.value) return true;
    }

    return false;
  }

  void setSavedSparePartsOnly(Map<String, int> saved) {
    _savedSparePartsMap = Map.from(saved);
  }

  void removeSparePart(techProductModel product) {
    _selectedSparePartsQty.remove(product.productId);
    notifyListeners();
  }

  void updateSavedSparePartsSnapshot() {
    _savedSparePartsMap = Map.from(_selectedSparePartsQty);
  }

  bool _isSendRequestLoading = false;
  bool get isSendRequestLoading => _isSendRequestLoading;
  void setSendRequestLoading(bool val) {
    _isSendRequestLoading = val;
    notifyListeners();
  }

  void resetSparePartsChanged() {
    _savedSparePartsMap = Map.from(_selectedSparePartsQty);
    notifyListeners();
  }

  void clearSparePartsSelection() {
    _selectedSparePartsQty.clear();
    notifyListeners();
  }

  void resetSparePartsState() {
    _selectedSparePartsQty.clear();
    sparePartsList.clear();
    isSparePartsOpen = false;
    isLoadingSpares = false;
    sparePartsError = null;
    sparePartsSearchQuery = '';
    sparePartsSearchController.clear();
    notifyListeners();
  }

  Future<void> deductSparePartsStock({
    required List<Map<String, dynamic>> spareParts,
    required String technicianRegionId,
    required String currentRequestId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'deductSparePartsStock',
    );
    try {
      print("🚀 Starting Optimized Stock Deduction in ServiceTechProvider");

      final db = FirebaseFirestore.instance;
      // --- Step 1: Filter only 'Approved' parts from THIS request ---
      final List<Map<String, dynamic>> approvedSpares = [];

      for (var item in spareParts) {
        Map<String, dynamic> actualData = {};

        if (item.containsKey('SPARE_STATUS')) {
          actualData = item;
        } else {
          final nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty) {
            actualData = Map<String, dynamic>.from(item[nestedKey]);
          }
        }

        final status =
            (actualData['SPARE_STATUS'] ?? '').toString().trim().toLowerCase();
        if (status == 'approved') {
          approvedSpares.add(actualData);
        }
      }

      if (approvedSpares.isEmpty) {
        print("ℹ️ No 'Approved' spare parts found to deduct.");
        return;
      }

      print("✅ Approved spares to deduct: ${approvedSpares.length}");

      // --- Step 2: Fetch all totals in parallel ---
      final transferQueries = await Future.wait([
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
            .get(),
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'OUT')
            .get(),
        db
            .collectionGroup('SPARE_SALE')
            .get(), // ← already includes current sale
      ]);

      session.trackRead('STOCK_TRANSFER', 'query', transferQueries[0].docs.length);
      session.trackRead('STOCK_TRANSFER', 'query', transferQueries[1].docs.length);
      session.trackRead('SPARE_SALE', 'collectionGroup', transferQueries[2].docs.length);

      final inTotals = _aggregateTransferQuantities(transferQueries[0].docs);
      final outTotals = _aggregateTransferQuantities(transferQueries[1].docs);

      // SPARE_SALE already has the current sale saved — just sum it as-is
      final Map<String, int> spareSaleTotals = {};
      for (var doc in (transferQueries[2] as QuerySnapshot).docs) {
        final pid = doc.reference.parent.parent?.id ?? '';
        final data = doc.data() as Map<String, dynamic>;
        final qty = (data['QUANTITY'] ?? 0) as int;
        if (pid.isNotEmpty) {
          spareSaleTotals[pid] = (spareSaleTotals[pid] ?? 0) + qty;
        }
      }

      // --- Step 3: Find warehouse stock doc ---
      final stockSnapshot = await db
          .collection('STOCKS')
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .where('REGION_ID', isEqualTo: technicianRegionId)
          .limit(1)
          .get();
      session.trackRead('STOCKS', 'query', stockSnapshot.docs.length);

      if (stockSnapshot.docs.isEmpty) {
        print("⚠️ No Warehouse found for Region: $technicianRegionId");
        return;
      }

      final batch = db.batch();
      final productsSnapshot =
          await stockSnapshot.docs.first.reference.collection('PRODUCTS').get();
      session.trackRead('PRODUCTS', 'get', productsSnapshot.docs.length);

      print("--- 📊 CALCULATION LOGS ---");

      // --- Step 4: Only loop approved spares from THIS request ---
      for (final sparePart in approvedSpares) {
        final pid = sparePart['PRODUCT_ID'] as String;
        final pName = sparePart['PRODUCT_NAME'] ?? 'Unknown';

        final matchingDocs = productsSnapshot.docs.where(
          (d) => (d.data() as Map<String, dynamic>)['PRODUCT_ID'] == pid,
        );

        if (matchingDocs.isNotEmpty) {
          final int sIn = inTotals[pid] ?? 0;
          final int sOutTransfer = outTotals[pid] ?? 0;

          // ✅ FIXED: Don't add requestedQty — SPARE_SALE already has it
          final int sOutSale = spareSaleTotals[pid] ?? 0;

          final int calculated = sIn - sOutTransfer - sOutSale;
          final int finalStock = calculated.clamp(0, 999999);

          print("""
📦 Product: $pName ($pid)
   ➕ Total IN        : $sIn
   ➖ Transfer OUT    : $sOutTransfer
   ➖ Total SOLD      : $sOutSale
   ---------------------------
   🟰 RESULTING STOCK : $finalStock ${finalStock != calculated ? '(Clamped to 0)' : ''}
""");

          batch.update(matchingDocs.first.reference, {'STOCK': finalStock});
        } else {
          print("❌ Product $pName ($pid) not found in Warehouse.");
        }
      }

      // --- Step 5: Update SPARE_PARTS_LIST status to 'Used' ---
      final updatedSpareList = spareParts.map((item) {
        bool isApproved = false;
        String nestedKey = '';

        if ((item['SPARE_STATUS'] ?? '').toString().toLowerCase() ==
            'approved') {
          isApproved = true;
        } else {
          nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty &&
              (item[nestedKey]['SPARE_STATUS'] ?? '')
                      .toString()
                      .toLowerCase() ==
                  'approved') {
            isApproved = true;
          }
        }

        if (isApproved) {
          if (nestedKey.isEmpty) {
            return {...item, 'SPARE_STATUS': 'Used'};
          } else {
            final nestedMap = Map<String, dynamic>.from(item[nestedKey]);
            nestedMap['SPARE_STATUS'] = 'Used';
            return {nestedKey: nestedMap};
          }
        }
        return item;
      }).toList();

      batch.update(
        db.collection('SERVICE_REQUEST').doc(currentRequestId),
        {'SPARE_PARTS_LIST': updatedSpareList},
      );

      await batch.commit();
      print("✅ Stock Deducted & Status Updated to 'Used' successfully!");
    } catch (e) {
      print("❌ Error in deductSparePartsStock: $e");
    } finally {
      session.end();
    }
  }

  Map<String, int> _aggregateTransferQuantities(
      List<QueryDocumentSnapshot> docs) {
    final Map<String, int> totals = {};
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final products = List.from(data?['OTHER_PRODUCTS'] ?? []);
      for (var p in products) {
        final productMap = p as Map<String, dynamic>;
        if (productMap['productCategory'] == 'Spare Parts') {
          final pid = productMap['productId'] as String? ?? '';
          if (pid.isNotEmpty) {
            final qty = (productMap['quantity'] ?? 0) as int;
            totals[pid] = (totals[pid] ?? 0) + qty;
          }
        }
      }
    }
    return totals;
  }

  @override
  void dispose() {
    damageReasonController.dispose();
    super.dispose();
  }
}
