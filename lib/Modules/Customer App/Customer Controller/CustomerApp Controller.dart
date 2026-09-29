import 'dart:collection';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart' as MaterialColors;
import 'package:flutter/material.dart' as m;
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

// import 'package:image_cropper/image_cropper.dart';
import '../../../Models/couponModel.dart';
import '../../../Providers/MainProvider.dart';
import '../../Admin(web)/models/bennersModelClass.dart';
import '../../Customer Care (Web)/modalClass/Ticket.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Sales Executive/models/routessModel.dart';
import '../../Salesman/models/serviceRequestSalesman.dart';
import '../Models/cartModel.dart';
import '../Models/cancelledOrderModel.dart';
import '../Models/customerComplaintModel.dart';
import '../Models/mergedProductModel.dart';
import '../Models/myOrdersModel.dart';
import '../Models/subScribedCustomerRegion.dart';
import '../Models/subscribedCustomerModel.dart';
import '../Models/vacationModel.dart';
import 'subscriberController.dart';
import '../views/GuestCustomer/Views/BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../views/LoginCustomer/Views/BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';
import '../views/SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../views/SubscriberCustomer/Profile/markVacationScreen.dart';

class CustomerProvider extends ChangeNotifier {
  // Bottom Navigation Bar For GuestCutomerApp

  FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRootReference = FirebaseDatabase.instance.ref();

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updatedIndexForCustomerAppBottomBar(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  // Bottom Navigation Bar For LoginCustomerApp
  int _LoginAppCurrentIndex = 0;
  int get loginCustomerAppCurrentIndex => _LoginAppCurrentIndex;

  void updateLoginCustomerAppBottomBarIndex(int index) {
    _LoginAppCurrentIndex = index;
    notifyListeners();
  }

  //for increment and decrement for operations

  int _quantityController = 1;

  int get quantityController => _quantityController;

  void increment() {
    _quantityController++;
    notifyListeners();
  }

  void decrement() {
    if (_quantityController > 1) {
      _quantityController--;
      notifyListeners();
    }
  }

  final List<int> _counts = List.generate(4, (index) => 1);

  List<int> get counts => _counts;

  void incrementCount(int index) {
    _counts[index]++;
    notifyListeners();
  }

  void decrementCount(int index) {
    if (_counts[index] > 0) {
      _counts[index]--;
      notifyListeners();
    }
  }

  bool isExpanded = false;

  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }

  String _selectedtab = "All Orders";
  String get selectedTab => _selectedtab;

  void setSelectedTab(String category) {
    _selectedtab = category;
    fetchMyOrders();
    notifyListeners();
  }

  int? loadingIndex;

  void setLoadingIndex(int? index) {
    loadingIndex = index;
    notifyListeners();
  }

  int? loadingIndexList;

  void setLoadingIndexList(int? index) {
    loadingIndexList = index;
    notifyListeners();
  }

  int _selectedIndextab = 0; // Default: No subject selected
  int get selectedIndexTab => _selectedIndextab;

  void setSelectedIndexTab(int index) {
    _selectedIndextab = index;
    notifyListeners();
  }

  bool isExpandedprof = false;

  void toggleprof() {
    isExpandedprof = !isExpandedprof;
    notifyListeners();
  }

  int? _selectedIndex;

  int? get selectedIndex => _selectedIndex;

  void selectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool isExpandedsub = false;

  void toggleSub() {
    isExpandedsub = !isExpandedsub;
    notifyListeners();
  }

  bool _isautoval = false;
  bool get isautoval => _isautoval;

  void toggleautoval(bool value) {
    _isautoval = value;
    notifyListeners();
  }

  bool _isnot = false;
  bool get isnotif => _isnot;

  void togglenot(bool value) {
    _isnot = value;
    notifyListeners();
  }

  bool _isotp = false;
  bool get isotp => _isotp;

  void toggleotp(bool value) {
    _isotp = value;
    notifyListeners();
  }

  bool isExpandedmethod = false;

  void togglemethod() {
    isExpandedmethod = !isExpandedmethod;
    notifyListeners();
  }

  // bool isExtraExpanded(int index) => _isExpandedList[index];
  // bool isCancelExpanded(int index) => _isExpandedList[index];
  // bool isLostExpanded(int index) => _isExpandedList[index];
  // bool isReturnExpanded(int index) => _isExpandedList[index];
  // List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items
  //
  // bool isExpanded(int index) => _isExpandedList[index];
  // void toggle(int index) {
  //   _isExpandedList[index] = !_isExpandedList[index];
  //   notifyListeners();
  // }

//service agreement tabs
  String _selectedCustomerAppCategory = "New";
  String get selectedCustomerAppCategory => _selectedCustomerAppCategory;

  /// for  complaint registration
  int _selectedOption = 0; // Track the selected radio button

  int get selectedOption => _selectedOption;

  void updateSelectedOption(int value) {
    _selectedOption = value;
    notifyListeners(); // Notify listeners to update the UI
  }

  // service and pending change for previous complainPage

  // Maintain the status of each complaint (initially all are 'Pending')
  List<String> complaintStatus = List.generate(4, (_) => "Pending");

  // Function to change the status to 'Serviced' and notify listeners
  void changeStatusToServiced(int index) {
    complaintStatus[index] = "Serviced";
    notifyListeners(); // Notify all listeners (widgets) to rebuild
  }

  // check page Navigation For CustomerApp otp page
  TextEditingController otpControllerCA = TextEditingController();

  int firstOtp = 111111;
  int secondOtp = 222222;
  int thirdOtp = 333333;
  void pageNavigationForCustomerApp(BuildContext context) {
    final enterOtp = otpControllerCA.text.trim();

    if (enterOtp == firstOtp.toString()) {
      callNextReplacement(BottomNavigationBarForGuestCustomerApp(), context);
    } else if (enterOtp == secondOtp.toString()) {
      callNextReplacement(
          BottomNavigationBarForLoginCustomer(
            userId: '',
            userName: '',
          ),
          context);
    } else if (enterOtp == thirdOtp.toString()) {
      callNextReplacement(
          BottomNavigationBarForSubscriberCustomer(
            customerId: '',
            registerType: '',
            customerName: '',
            buildingLocation: '',
            regionName: '',
          ),
          context);
    }
  }

  notifyListeners();

  // increment for GallonBottle guestApp
  int fiveGallonBottleQuantity = 0; // Initial quantity value

  void incrementFive() {
    fiveGallonBottleQuantity++;
    notifyListeners();
  }

  void decrementFive() {
    if (fiveGallonBottleQuantity > 0) {
      fiveGallonBottleQuantity--;
      notifyListeners();
    }
  }

  // increment for GallonBottle SubApp
  int fiveGallonBottleSubAppQuantity = 0; // Initial quantity value

  void incrementFiveSubApp() {
    fiveGallonBottleSubAppQuantity++;
    notifyListeners();
  }

  void decrementFiveSubApp() {
    if (fiveGallonBottleSubAppQuantity > 0) {
      fiveGallonBottleSubAppQuantity--;
      notifyListeners();
    }
  }

  // increment for GallonBottle LogIn
  int fiveGallonBottleLogInAppQuantity = 0; // Initial quantity value

  void incrementFiveLogInApp() {
    fiveGallonBottleLogInAppQuantity++;
    notifyListeners();
  }

  void decrementFiveLogInApp() {
    if (fiveGallonBottleLogInAppQuantity > 0) {
      fiveGallonBottleLogInAppQuantity--;
      notifyListeners();
    }
  }

  /// for cart gif to go to cart

  String _buttonText = 'Add to Cart';

  String get buttonText => _buttonText;

  void updateButtonText(String newText) {
    _buttonText = newText;
    notifyListeners();
  }

  // Add these controllers at the top of your class alongside other controllers
  final complaintTitleController = TextEditingController();
  final complaintDetailsController = TextEditingController();
  final photoUrlController =
      TextEditingController(); // Will store the URL after upload

  // Shifting Location Controllers (7 fields from image)
  final shiftingMainRoadController = TextEditingController();
  final shiftingStreetController = TextEditingController();
  final shiftingLandmarkController = TextEditingController();
  final shiftingBuildingNameController = TextEditingController();
  final shiftingBuildingNumberController = TextEditingController();
  final shiftingFloorController = TextEditingController();
  final shiftingRoomNumberController = TextEditingController();
  final shiftingBottlesCarriedController = TextEditingController();
  final shiftingBottlesNeededController = TextEditingController();

  DateTime? shiftingDate;

  void setShiftingDate(DateTime date) {
    shiftingDate = date;
    notifyListeners();
  }

  String? selectedShiftingRegionId;
  String? selectedShiftingRegionName;
  LatLng? selectedShiftingLocation;
  String selectedShiftingAddress = "";

  void setShiftingLocation(LatLng location, String address) {
    selectedShiftingLocation = location;
    selectedShiftingAddress = address;
    notifyListeners();
  }

  void setShiftingRegion(String id, String name) {
    selectedShiftingRegionId = id;
    selectedShiftingRegionName = name;
    notifyListeners();
  }

  void clearShiftingControllers() {
    shiftingMainRoadController.clear();
    shiftingStreetController.clear();
    shiftingLandmarkController.clear();
    shiftingBuildingNameController.clear();
    shiftingBuildingNumberController.clear();
    shiftingFloorController.clear();
    shiftingRoomNumberController.clear();
    shiftingBottlesCarriedController.clear();
    shiftingBottlesNeededController.clear();
    shiftingDate = null;
    selectedShiftingRegionId = null;
    selectedShiftingRegionName = null;
    selectedShiftingLocation = null;
    selectedShiftingAddress = "";
    notifyListeners();
  }

  // Product Return Controllers
  final returnMessageController = TextEditingController();
  final fiveGallonReturnController = TextEditingController();
  Map<String, TextEditingController> productReturnControllers = {};
  DateTime? returnProductDate;
  bool isReturnLoading = false;

  void setReturnProductDate(DateTime date) {
    returnProductDate = date;
    notifyListeners();
  }

  void clearReturnControllers() {
    returnMessageController.clear();
    fiveGallonReturnController.clear();
    productReturnControllers.values.forEach((controller) => controller.clear());
    returnProductDate = null;
    isReturnLoading = false;
    notifyListeners();
  }

  TextEditingController getProductReturnController(String productId) {
    if (!productReturnControllers.containsKey(productId)) {
      productReturnControllers[productId] = TextEditingController();
    }
    return productReturnControllers[productId]!;
  }

  void setReturnLoading(bool value) {
    isReturnLoading = value;
    notifyListeners();
  }

  bool serviceRequestLoad = false;

  void setServiceRequestLoad(bool value) {
    serviceRequestLoad = value;
    notifyListeners();
  }

  File? serviceRequestPhotoFile;
  String serviceRequestPhotoNetwork = "";

  Future<void> addServiceRequest(
      BuildContext context, String customerId) async {
    print("Service request started");
    final mainProvider = Provider.of<MainProvider>(context, listen: false);

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content:
            Text("Please provide both title and details for your complaint"),
        duration: Duration(milliseconds: 3000),
      ));
      return;
    }

    // Set loading state
    setServiceRequestLoad(true);

    try {
      // First, fetch the customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection('CUSTOMERS').doc(customerId).get();

      if (!customerDoc.exists) {
        throw Exception("Customer not found");
      }

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      String serviceRequestId =
          DateTime.now().millisecondsSinceEpoch.toString();

      // If photo file exists but URL is empty, upload it now
      if (serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        await uploadServiceRequestPhoto();
        photoUrl = photoUrlController.text.trim();
      }

      Map<String, dynamic> serviceRequestMap = {
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        "REQUEST_STATUS": "PENDING",
        "CREATED_DATE": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,

        // Complaint details
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "SERVICE_PHOTO": photoUrl,

        // Customer details
        "CUSTOMER_NAME": customerData["NAME"] ?? "",
        "CUSTOMER_PHONE": customerData["PHONE"] ?? "",
        "CUSTOMER_WHATSAPP": customerData["WHATSAPP_NUMBER"] ?? "",

        // Location details from customer
        "REGION": customerData["REGION"] ?? "",
        "BUILDING_NAME": customerData["BUILDING_NAME"] ?? "",
        "FLOOR": customerData["FLOOR"] ?? "",
        "ROOM_NUMBER": customerData["ROOM_NUMBER"] ?? "",
      };

      await db
          .collection("SERVICE_REQUEST")
          .doc(serviceRequestId)
          .set(serviceRequestMap, SetOptions(merge: true));

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUEST": FieldValue.arrayUnion([serviceRequestId])
      });

      // Success message
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.green,
        content: Text("Service request submitted successfully!"),
        duration: Duration(milliseconds: 3000),
      ));

      // Clear form fields
      complaintTitleController.clear();
      complaintDetailsController.clear();
      photoUrlController.clear();
      serviceRequestPhotoFile = null;
      serviceRequestPhotoNetwork = "";
      notifyListeners();

      // callNext(PreviousComplaintPage(), context);
    } catch (e, stackTrace) {
      print("Error submitting service request: $e");
      print("Stack trace: $stackTrace");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Failed to submit service request. Please try again."),
        duration: Duration(milliseconds: 3000),
      ));
    } finally {
      // Hide loading indicator
      setServiceRequestLoad(false);
    }
  }

  bool isShiftingLoading = false;

  Future<void> submitShiftingRequest(
      BuildContext context, String customerId) async {
    if (selectedShiftingRegionId == null || selectedShiftingRegionId!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Please select an Emirate"),
        backgroundColor: red40000,
      ));
      return;
    }

    if (selectedShiftingLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Please select a location on the map"),
        backgroundColor: red40000,
      ));
      return;
    }

    isShiftingLoading = true;
    notifyListeners();

    try {
      // Fetch customer details for the request map
      DocumentSnapshot customerDoc =
          await db.collection('CUSTOMERS').doc(customerId).get();
      if (!customerDoc.exists) throw Exception("Customer not found");
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      String docId = DateTime.now().millisecondsSinceEpoch.toString();
      String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

      // Searchable fields (prefixes)
      final prefixes = <String>{};
      void addPrefixes(String s) {
        for (int i = 1; i <= s.length; i++) prefixes.add(s.substring(0, i));
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes(customerId.toLowerCase());

      final shiftData = <String, dynamic>{
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? [],
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '-',
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',

        'CALL_TYPE': "SHIFT_LOCATION",
        'CALL_TYPE_STATUS': 'PENDING',
        'SHIFTED_STATUS': "PENDING",
        'CALLED_STATUS': "Pending",
        'DOC_ID': docId,
        'CREATED_AT': FieldValue.serverTimestamp(),
        'DATE': formattedDate,
        'TIME': DateFormat('HH:mm:ss').format(DateTime.now()),
        'SEARCHABLE_FIELD': prefixes.toList(),

        'SHIFTING_DATE': shiftingDate != null
            ? DateFormat('dd-MM-yyyy').format(shiftingDate!)
            : formattedDate,
        'SHIFTING_LOCATION': selectedShiftingAddress, // Map Address
        'SHIFTED_MAIN_ROAD': shiftingMainRoadController.text.trim(),
        'SHIFTED_STREET_NAME': shiftingStreetController.text.trim(),
        'SHIFTED_LAND_MARK': shiftingLandmarkController.text.trim(),
        'SHIFTED_BUILDING_NAME': shiftingBuildingNameController.text.trim(),
        'SHIFTED_BUILDING_NUMBER': shiftingBuildingNumberController.text.trim(),
        'SHIFTED_FLOOR': shiftingFloorController.text.trim(),
        'SHIFTED_ROOM_NUMBER': shiftingRoomNumberController.text.trim(),
        'SHIFTED_STREET_LAT': selectedShiftingLocation!.latitude,
        'SHIFTED_STREET_LONG': selectedShiftingLocation!.longitude,
        'SHIFTED_REGION': selectedShiftingRegionName,
        'SHIFTED_REGION_ID': selectedShiftingRegionId,
        'DSR_IN_SHIFT': shiftingBottlesCarriedController.text.trim() ?? '0',
        'REQUIRED_BOTTLES':
            int.tryParse(shiftingBottlesNeededController.text.trim()) ?? 0,

        'ADDED_BY': "CUSTOMER",
        'FORWARDED_BY_NAME': "CustomerApp",
        'FORWARDED_BY_ID': customerId,
      };

      await db.collection("CUSTOMER_CARE_LOGS").doc(docId).set(shiftData);

      clearShiftingControllers();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Shift location request submitted successfully"),
        backgroundColor: greenCB00,
      ));

      Navigator.pop(context);
    } catch (e) {
      print("Error submitting shifting request: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Failed to submit request"),
        backgroundColor: redFF3B30,
      ));
    } finally {
      isShiftingLoading = false;
      notifyListeners();
    }
  }

  Future<void> submitReturnRequest(
    String customerId,
    BuildContext context,
  ) async {
    if (returnProductDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Please select a return date"),
        backgroundColor: orangeF67F00,
      ));
      return;
    }

    try {
      setReturnLoading(true);

      // Fetch customer data for ticket
      final customerDoc =
          await db.collection('CUSTOMERS').doc(customerId).get();
      if (!customerDoc.exists) {
        throw "Customer not found";
      }
      final customerData = customerDoc.data() as Map<String, dynamic>;

      // Prepare return data
      final returnData = {
        'fiveGallonBottle': {
          'return': double.tryParse(fiveGallonReturnController.text) ?? 0.0
        },
        'products': productReturnControllers.map((productId, controller) =>
            MapEntry(productId,
                {'return': double.tryParse(controller.text) ?? 0.0})),
        'returnDate': returnProductDate!.toIso8601String(),
        'customerMessage': returnMessageController.text,
      };

      // Search prefixes
      final prefixes = <String>{};
      void addPrefixes(String s) {
        for (int i = 1; i <= s.length; i++)
          prefixes.add(s.substring(0, i).toLowerCase());
      }

      addPrefixes(customerData['CUSTOMER_NAME'] ?? '');
      addPrefixes(customerData['CUSTOMER_PHONE'] ?? '');
      addPrefixes(customerId);

      final docId = DateTime.now().millisecondsSinceEpoch.toString();
      final formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

      final ticketData = {
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'CUSTOMER_PRICE': customerData['CUSTOMER_PRICE'] ?? 0.0,
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'STREET_NAME': customerData['STREET_NAME'] ?? '',
        'LAND_MARK': customerData['LAND_MARK'] ?? '',
        'SEARCHABLE_FIELD': prefixes.toList(),
        'DATE': formattedDate,
        'TIME': DateFormat('HH:mm:ss').format(DateTime.now()),
        'ADDED_BY': "CUSTOMER",
        'FORWARDED_BY_NAME': "CustomerApp",
        'FORWARDED_BY_ID': customerId,
        'COMPLAINT_BRIEF': returnMessageController.text,
        'CUSTOMER_MESSAGE': returnMessageController.text,
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "PRODUCT RETURN",
        'PRODUCT_RETURN_DATA': returnData,
        'RETURN_STATUS': 'PENDING',
        'CALL_TYPE_STATUS': 'PENDING',
        'CALLED_STATUS': "Pending",
        'ASSIGNED_REGION_ID': customerData['REGION_ID'] ?? '',
        'RETURN_DATE': Timestamp.fromDate(returnProductDate!),
      };

      final batch = db.batch();
      batch.set(db.collection("PRODUCT RETURN").doc(docId), ticketData);
      batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(docId), ticketData);
      batch.set(
          db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId), ticketData);

      await batch.commit();

      clearReturnControllers();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Product return request submitted successfully"),
        backgroundColor: greenCB00,
      ));

      Navigator.pop(context);
    } catch (e) {
      print("Error submitting return request: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Failed to submit request"),
        backgroundColor: redFF3B30,
      ));
    } finally {
      setReturnLoading(false);
    }
  }

  final ImagePicker picker = ImagePicker();

  bool isUploading = false;
  Future<void> imageFromGallery(
      String from, String id, BuildContext context) async {
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 15);
    if (pickedFile != null) {
      isUploading = true;
      notifyListeners();

      serviceRequestPhotoFile = File(pickedFile.path);
      await uploadServiceRequestPhoto();

      isUploading = false;
      notifyListeners();
    }
  }

  Future<void> imageFromCamera(
      String from, String id, BuildContext context) async {
    final pickedFile =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 15);
    if (pickedFile != null) {
      isUploading = true;
      notifyListeners();

      serviceRequestPhotoFile = File(pickedFile.path);
      await uploadServiceRequestPhoto();
      isUploading = false;
      notifyListeners();
    }
  }

  // Future<void> _cropImage(String path, String from, String id, BuildContext context) async {
  //   final croppedFile = await ImageCropper().cropImage(
  //     compressQuality: 10,
  //     sourcePath: path,
  //     aspectRatioPresets: Platform.isAndroid
  //         ? [
  //       CropAspectRatioPreset.square,
  //       CropAspectRatioPreset.ratio3x2,
  //       CropAspectRatioPreset.original,
  //       CropAspectRatioPreset.ratio4x3,
  //       CropAspectRatioPreset.ratio16x9,
  //     ]
  //         : [
  //       CropAspectRatioPreset.square,
  //     ],
  //     uiSettings: [
  //       AndroidUiSettings(
  //           toolbarTitle: 'Cropper',
  //           toolbarColor: MaterialColors.Colors.white,
  //           toolbarWidgetColor: MaterialColors.Colors.black,
  //           initAspectRatio: CropAspectRatioPreset.original,
  //           lockAspectRatio: false
  //       ),
  //       IOSUiSettings(
  //         title: 'Cropper',
  //       )
  //     ],
  //   );
  //
  //   notifyListeners();
  //
  //   if (croppedFile != null) {
  //     if (from == 'ServiceRequest') {
  //       serviceRequestPhotoFile = File(croppedFile.path);
  //       // Upload the file immediately
  //       await uploadServiceRequestPhoto();
  //     }
  //   }
  //
  //   notifyListeners();
  // }

  Future<void> uploadServiceRequestPhoto() async {
    try {
      if (serviceRequestPhotoFile == null) {
        isUploading = false;
        notifyListeners();
        return;
      }

      String fileName =
          'service_requests/${DateTime.now().millisecondsSinceEpoch}.jpg';

      // Create a reference to the Firebase Storage location
      firebase_storage.Reference ref =
          firebase_storage.FirebaseStorage.instance.ref().child(fileName);

      // Upload the file
      await ref.putFile(serviceRequestPhotoFile!);

      // Get the download URL
      String downloadURL = await ref.getDownloadURL();

      // Set the URL to the controller
      photoUrlController.text = downloadURL;
      serviceRequestPhotoNetwork = downloadURL;

      // Notify listeners to update UI
      notifyListeners();
    } catch (e) {
      print("Error uploading image: $e");
      isUploading = false;
      notifyListeners();
      // Handle error
    }
  }

  Future<Position> _getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request.');
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  String cityName = "";
  String locationName = "";
  String subLocality = "";

  Future<void> getCurrentLocationDetails() async {
    try {
      Position position = await _getCurrentPosition();

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        cityName = place.locality ?? place.subAdministrativeArea ?? "";
        locationName =
            "${place.street}, ${place.subLocality}, ${place.locality}, ${place.country}";
        subLocality = place.subLocality!;

        print("CITY NAME = $cityName");
        print("LOCATION NAME = $locationName");
      }
    } catch (e) {
      print("ERROR: $e");
    }
  }

  List<BannerModel> bannersList = [];

  bool listBannersLoader = false;

  Future<void> fetchBanners() async {
    try {
      listBannersLoader = true;
      notifyListeners();

      bannersList.clear();

      QuerySnapshot snapshot = await db
          .collection("BANNERS")
          .orderBy("ADDED_BY_TIME", descending: true)
          .get();

      for (var doc in snapshot.docs) {
        bannersList.add(
          BannerModel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        );
      }

      print(bannersList.length);
      print("dfdsfdfdsfdsf");
    } catch (e) {
      print("Error fetching banners: $e");
    }

    listBannersLoader = false;
    notifyListeners();
  }

  List<CouponDetailsModel> couponsDataList = [];
  List<CouponDetailsModel> specialCouponsList = [];

  List<String> specialCouponNames = [
    "J Coupon- 28+Cooler (AED 425)",
    "J Coupon- 28+Cooler (AED 375)",
    "U Coupon Cooler - 11",
  ];

  bool couponListLoader = false;

  fetchCoupons() async {
    couponsDataList.clear();
    specialCouponsList.clear();

    couponListLoader = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString("regionId");

    final query = await db
        .collection("COUPONS")
        .where("REGION_ID", isEqualTo: regionId)
        .get();

    if (query.docs.isNotEmpty) {
      for (var element in query.docs) {
        final map = element.data();
        final rawIndex = map["INDEX"] ?? map["INDEX_NUMBER"] ?? map["SORT_INDEX"] ?? 999;
        final int indexVal = rawIndex is num
            ? rawIndex.toInt()
            : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

        final coupon = CouponDetailsModel(
          map["COUPON_ID"] ?? "",
          map["COUPON_IMAGE"] ?? "",
          map["NAME"] ?? "",
          map["SYMBOL"] ?? "",
          map["REGION"] ?? "",
          map["REGION_ID"] ?? "",
          map["DESCRIPTION"] ?? "",
          false,
          map["COUPON_PRICE"] ?? 0,
          map["COUPON_OFFER_PRICE"] ?? 0,
          map["BOTTLE_COUNT"] ?? 0,
          map["LEAF_COUNT"] ?? 0,
          map["STOCK"] ?? 0,
          map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
          map["SERIAL_NUMBER"] ?? '',
          index: indexVal,
        );

        couponsDataList.add(coupon);

        if (specialCouponNames.contains(coupon.couponName)) {
          specialCouponsList.add(coupon);
        }
      }
      couponsDataList.sort((a, b) => a.index.compareTo(b.index));
      specialCouponsList.sort((a, b) => a.index.compareTo(b.index));
    }

    couponListLoader = false;
    notifyListeners();
  }

  List<CouponDetailsModel> similarProductCouponsList = [];
  bool similarCouponLoader = false;
  fetchSimilarCoupons(String couponId) async {
    _quantityController = 1;
    similarProductCouponsList.clear();
    similarCouponLoader = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString("regionId");
    final query = await db
        .collection("COUPONS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("COUPON_ID", isNotEqualTo: couponId)
        .get();
    if (query.docs.isNotEmpty) {
      similarProductCouponsList.clear();
      for (var element in query.docs) {
        Map<dynamic, dynamic> map = element.data();
        similarProductCouponsList.add(CouponDetailsModel(
          map["COUPON_ID"] ?? "",
          map["COUPON_IMAGE"] ?? "",
          map["NAME"] ?? "",
          map["SYMBOL"] ?? "",
          map["REGION"] ?? "",
          map["REGION_ID"] ?? "",
          map["DESCRIPTION"] ?? "",
          false,
          map["COUPON_PRICE"] ?? 0,
          map["COUPON_OFFER_PRICE"] ?? 0,
          map["BOTTLE_COUNT"] ?? 0,
          map["LEAF_COUNT"] ?? 0,
          map["STOCK"] ?? 0,
          map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
          map["SERIAL_NUMBER"] ?? '',
        ));
      }
      similarCouponLoader = false;
      notifyListeners();
    }
  }

  List<MergedProductModel> productPetBottlesAndAccessoriesList = [];

  bool productPetBottlesAndAccessoriesLoader = false;

  Future<void> fetchPetBottlesAndAccessories() async {
    try {
      productPetBottlesAndAccessoriesList.clear();
      productPetBottlesAndAccessoriesLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      const List<String> excludedProducts = [
        "Coupon cooler",
        "Serviced Hot and Cool Dispenser",
        "Damaged Hot and Cool Dispenser",
      ];
      final QuerySnapshot snapshot = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: {"Accessories", "Pet Bottles", "Others"}).get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;
        String productName = map['PRODUCT_NAME'] ?? '';

        if (excludedProducts.contains(productName)) continue;
        double price = 0;
        double offerPrice = 0;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        productPetBottlesAndAccessoriesList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching products: $error");
      productPetBottlesAndAccessoriesList.clear();
      productPetBottlesAndAccessoriesLoader = false;
    }

    productPetBottlesAndAccessoriesList.sort((a, b) {
      int getPriority(String category) {
        if (category == 'Pet Bottles') return 1;
        if (category == 'Others') return 2;
        if (category == 'Accessories') return 3;
        return 4;
      }

      return getPriority(a.productCategory)
          .compareTo(getPriority(b.productCategory));
    });

    productPetBottlesAndAccessoriesLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> productAccessoriesList = [];

  bool productAccessoriesLoader = false;

  Future<void> fetchAccessories() async {
    try {
      productAccessoriesList.clear();
      productAccessoriesLoader = true;
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      const List<String> excludedProducts = [
        "Coupon cooler",
        "Serviced Hot and Cool Dispenser",
        "Damaged Hot and Cool Dispenser",
      ];

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Accessories")
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        String productName = map['PRODUCT_NAME'] ?? '';

        if (excludedProducts.contains(productName)) continue;

        double price = 0;
        double offerPrice = 0;
        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        print("PRICE: $price | OFFER: $offerPrice");
        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        productAccessoriesList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching products: $error");
      productAccessoriesList.clear();
      productAccessoriesLoader = false;
    }
    productAccessoriesLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> similarAccessoriesList = [];

  bool similarAccessoriesLoader = false;

  Future<void> fetchSimilarAccessories(productId) async {
    try {
      _quantityController = 1;
      similarAccessoriesList.clear();
      similarAccessoriesLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      const List<String> excludedProducts = [
        "Coupon cooler",
        "Serviced Hot and Cool Dispenser",
        "Damaged Hot and Cool Dispenser",
      ];

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Accessories")
          .where("PRODUCT_ID", isNotEqualTo: productId)
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = 0;
        double offerPrice = 0;
        String productName = map['PRODUCT_NAME'] ?? '';

        if (excludedProducts.contains(productName)) continue;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        print("PRICE: $price | OFFER: $offerPrice");
        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        similarAccessoriesList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching products: $error");
      similarAccessoriesList.clear();
      similarAccessoriesLoader = false;
    }
    similarAccessoriesLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> productPetBottlesList = [];

  bool productPetBottlesLoader = false;

  Future<void> fetchPetBottles() async {
    try {
      productPetBottlesList.clear();
      productPetBottlesLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Pet Bottles")
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = 0;
        double offerPrice = 0;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        productPetBottlesList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      productPetBottlesList.clear();
      productPetBottlesLoader = false;
    }
    productPetBottlesLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> similarPetBottlesList = [];

  bool similarPetBottlesLoader = false;

  Future<void> fetchSimilarPetBottles(productId) async {
    try {
      _quantityController = 1;
      similarPetBottlesList.clear();
      similarPetBottlesLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Pet Bottles")
          .where("PRODUCT_ID", isNotEqualTo: productId)
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = 0;
        double offerPrice = 0;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        print("PRICE: $price | OFFER: $offerPrice");
        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        similarPetBottlesList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching products: $error");
      similarPetBottlesList.clear();
      similarPetBottlesLoader = false;
    }
    similarPetBottlesLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> otherProductsList = [];

  bool otherProductsLoader = false;

  Future<void> fetchOtherProducts() async {
    try {
      otherProductsList.clear();
      otherProductsLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Others")
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = 0;
        double offerPrice = 0;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        otherProductsList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      otherProductsList.clear();
      otherProductsLoader = false;
    }
    otherProductsLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> similarOtherProductsList = [];

  bool similarOtherProductsLoader = false;

  Future<void> fetchSimilarOtherProducts(productId) async {
    try {
      _quantityController = 1;
      similarOtherProductsList.clear();
      similarOtherProductsLoader = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Others")
          .where("PRODUCT_ID", isNotEqualTo: productId)
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = 0;
        double offerPrice = 0;

        Map<String, dynamic>? productPrice = map["PRODUCT_PRICE"];
        Map<String, dynamic>? regionMap = productPrice?[region];

        if (regionMap != null) {
          price = (regionMap["PRICE"] ?? 0).toDouble();
          offerPrice = (regionMap["OFFER_PRICE"] ?? 0).toDouble();
        }

        print("PRICE: $price | OFFER: $offerPrice");
        double offerPercentage = 0;

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        similarOtherProductsList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching products: $error");
      similarOtherProductsList.clear();
      similarOtherProductsLoader = false;
    }
    similarOtherProductsLoader = false;
    notifyListeners();
  }

  List<SubscribedCustomerRegion> regionModelList = [];

  bool isLoadingRegions = false;

  String selectedRegionId = "";
  TextEditingController regionController = TextEditingController();

  Future<void> getAllRegions() async {
    try {
      isLoadingRegions = true;
      notifyListeners();

      final value = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      regionModelList.clear();

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          final reg = element.data() as Map<String, dynamic>;

          regionModelList.add(
            SubscribedCustomerRegion(
              element.id,
              reg["REGION_NAME"]?.toString() ?? "",
              reg["ARABIC_REGION_NAME"]?.toString() ?? "",
              false,
            ),
          );
        }
        if (selectedRegionId.isNotEmpty &&
            regionModelList.any((r) => r.regionId == selectedRegionId)) {
          regionController.text = regionModelList
              .firstWhere((r) => r.regionId == selectedRegionId)
              .regionName;
        } else if (regionController.text.isNotEmpty &&
            regionModelList.any((r) =>
                r.regionName.toLowerCase() ==
                regionController.text.toLowerCase())) {
          final matched = regionModelList.firstWhere((r) =>
              r.regionName.toLowerCase() ==
              regionController.text.toLowerCase());
          selectedRegionId = matched.regionId;
          regionController.text = matched.regionName;
        }
      }
    } catch (e) {
      print("⚠️ Error fetching regions: $e");
    } finally {
      isLoadingRegions = false;
      notifyListeners();
    }
  }

  void setSelectedRegion(String regionId) {
    selectedRegionId = regionId;
    if (regionModelList.any((r) => r.regionId == regionId)) {
      regionController.text =
          regionModelList.firstWhere((r) => r.regionId == regionId).regionName;
    } else if (regionModelList.any(
        (r) => r.regionName.toLowerCase() == regionId.toLowerCase())) {
      final matched = regionModelList.firstWhere(
          (r) => r.regionName.toLowerCase() == regionId.toLowerCase());
      selectedRegionId = matched.regionId;
      regionController.text = matched.regionName;
    } else {
      regionController.text = regionId != '_' ? regionId : '';
    }

    notifyListeners();
  }

  // Future<void> fetchCustDetails(String custID) async {
  //   try {
  //     DocumentSnapshot doc = await db.collection("CUSTOMERS").doc(custID).get();
  //     if (doc.exists) {
  //       Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
  //
  //       custNameController.text = map["CUSTOMER_NAME"] ?? "_";
  //       custPhoneController.text = map["CUSTOMER_PHONE"] ?? "_";
  //       custCountryCodeController.text = map["COUNTRY_CODE"] ?? "_";
  //       custWhatsAppController.text = map["WHATSAPP_NUMBER"] ?? "_";
  //       custLandMarkController.text = map["LANDMARK"] ?? "_";
  //       custLocationController.text = map["LOCATION"] ?? "_";
  //       custStreetNameController.text = map["STREET_NAME"] ?? "_";
  //       custMainRoadController.text = map["MAIN_ROAD"] ?? "_";
  //       custRegionController.text = map["REGION"] ?? "_";
  //       custRouteController.text = map["ROUTE_NUMBER"] ?? "_";
  //       custFloorController.text = map["FLOOR"] ?? "_";
  //       custRoomNumController.text = map["ROOM_NUMBER"] ?? "_";
  //       custIDController.text = map["CUSTOMER_ID"] ?? "_";
  //       custBuildingNameController.text = map["BUILDING_NAME"] ?? "_";
  //       custBuildingNumberController.text = map["BUILDING_NUMBER"] ?? "_";
  //       custBuildingLocationController.text = map["BUILDING_LOCATION"] ?? "_";
  //       custRegionNameController.text = map["REGION"] ?? "_";
  //       customerPhoneNumbers = map["CUSTOMER_PHONE_NUMBERS"] ?? [];
  //       custPriceController.text =
  //       map["CUSTOMER_PRICE"] != null
  //           ? map["CUSTOMER_PRICE"].toString()
  //           : "_";
  //       custServiceDayController.text = (map["DELIVERY_DAY"] is List) ? (map["DELIVERY_DAY"] as List).join(', ') : (map["DELIVERY_DAY"]?.toString() ?? "_");
  //
  //       if (map["LAST_SERVICE_DATE"] != null) {
  //         Timestamp lastServiceTimestamp = map["LAST_SERVICE_DATE"];
  //         DateTime lastServiceDate = lastServiceTimestamp.toDate();
  //
  //         DateTime nextServiceDate =
  //         lastServiceDate.add(const Duration(days: 7));
  //
  //         custNextServiceDateController.text =
  //         "${nextServiceDate.day.toString().padLeft(2, '0')}/"
  //             "${nextServiceDate.month.toString().padLeft(2, '0')}/"
  //             "${nextServiceDate.year}";
  //       } else {
  //         custNextServiceDateController.text = "-";
  //       }
  //
  //     } else {
  //       debugPrint("Customer document not found!");
  //     }
  //   } catch (e) {
  //     debugPrint("failed to fetch customer : $e");
  //   }
  //
  //   notifyListeners();
  // }
  SubscribedCustomerModel _customer = SubscribedCustomerModel.empty();
  SubscribedCustomerModel get customer => _customer;

  Future<void> fetchCustDetails(String custID) async {
    try {
      final doc = await db.collection('CUSTOMERS').doc(custID).get();
      if (doc.exists) {
        _customer =
            SubscribedCustomerModel.fromMap(doc.data() as Map<String, dynamic>);
      } else {
        debugPrint('Customer document not found!');
      }
    } catch (e) {
      debugPrint('Failed to fetch customer: $e');
    }
    notifyListeners();
  }

  List<SubscribedCustomerModel> accountsListForSwitching = [];
  bool isSwitchingAccount = false;

  Future<List<SubscribedCustomerModel>> fetchAccountsForSwitching() async {
    List<SubscribedCustomerModel> accounts = [];
    Set<String> seenIds = {};

    String waNumber = '';
    if (_customer.whatsApp.isNotEmpty && _customer.whatsApp != '_') {
      waNumber = _customer.whatsApp.trim();
    } else {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? prefWA = prefs.getString('whatsAppNumber');
      if (prefWA != null && prefWA.isNotEmpty && prefWA != '_') {
        waNumber = prefWA.trim();
      } else {
        String? prefPhone = prefs.getString('customerPhone');
        if (prefPhone != null && prefPhone.isNotEmpty && prefPhone != '_') {
          waNumber = prefPhone.trim();
        }
      }
    }

    if (waNumber.isNotEmpty) {
      try {
        final snapWA = await db
            .collection('CUSTOMERS')
            .where('WHATSAPP_NUMBER', isEqualTo: waNumber)
            .get();
        for (var doc in snapWA.docs) {
          if (!seenIds.contains(doc.id)) {
            seenIds.add(doc.id);
            accounts.add(SubscribedCustomerModel.fromMap(doc.data() as Map<String, dynamic>));
          }
        }
      } catch (e) {
        debugPrint("Error querying WHATSAPP_NUMBER: $e");
      }
    }

    accountsListForSwitching = accounts;
    notifyListeners();
    return accounts;
  }

  Future<void> switchAccountTo(
      BuildContext context, SubscribedCustomerModel targetCustomer,
      {bool isFromLogin = false}) async {
    isSwitchingAccount = true;
    notifyListeners();

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('customerId', targetCustomer.customerId);
      await prefs.setString('customerPhone', targetCustomer.phone);
      await prefs.setString('customerName', targetCustomer.name);
      await prefs.setString('region', targetCustomer.region);
      await prefs.setString('registerType', targetCustomer.newRegistered);
      await prefs.setString('whatsAppNumber', targetCustomer.whatsApp);
      await prefs.setString('regionId', targetCustomer.regionId);
      await prefs.setString('buildingLocation', targetCustomer.buildingLocation);
      await prefs.setString('routeNo', targetCustomer.route);
      await prefs.setString('CUSTOMER_PHONE', targetCustomer.phone);

      String routeId = '';
      try {
        final routeSnapshot = await db
            .collection('ROUTES')
            .where('ROUTE_NO', isEqualTo: targetCustomer.route)
            .get();
        if (routeSnapshot.docs.isNotEmpty) {
          routeId = routeSnapshot.docs.first.data()['ROUTE_ID'] ?? '';
        }
      } catch (e) {
        debugPrint('Error fetching ROUTE_ID for switched account: $e');
      }
      await prefs.setString('routeId', routeId);

      // Migrate guest cart items to the selected customer's ID if any
      String? guestId = prefs.getString('guestId');
      if (guestId != null && guestId.isNotEmpty) {
        try {
          final cartSnapshot = await db
              .collection('CART')
              .where('CUSTOMER_ID', isEqualTo: guestId)
              .get();
          if (cartSnapshot.docs.isNotEmpty) {
            final WriteBatch cartBatch = db.batch();
            for (final doc in cartSnapshot.docs) {
              cartBatch.update(doc.reference,
                  {'CUSTOMER_ID': targetCustomer.customerId});
            }
            await cartBatch.commit();
          }
        } catch (e) {
          debugPrint('Error migrating guest cart: $e');
        }
      }

      _customer = targetCustomer;
      photoUrlController.text = targetCustomer.customerImage;
      await fetchCustDetails(targetCustomer.customerId);
      calculateNextDay(days: _customer.serviceDay);
      fetchAllCartProducts();
      loadInHandProductData(targetCustomer.customerId);
      fetchCartProducts();
      fetchBanners();
      fetchCoupons();
      fetchWaterPriceByRegion();
      fetchTotalStock();

      isSwitchingAccount = false;
      notifyListeners();

      if (context.mounted) {
        final subPro = Provider.of<SubscriberProvider>(context, listen: false);
        subPro.updateSubscriberAppBottomBarIndex(3);

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => BottomNavigationBarForSubscriberCustomer(
              customerId: targetCustomer.customerId,
              registerType: targetCustomer.newRegistered,
              customerName: targetCustomer.name,
              buildingLocation: targetCustomer.buildingLocation,
              regionName: targetCustomer.region,
            ),
          ),
          (route) => false,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xff2C3E50),
            content: Text(
              isFromLogin
                  ? "Account selected successfully"
                  : "Switched account to ${targetCustomer.name} (${targetCustomer.location.isNotEmpty && targetCustomer.location != '_' ? targetCustomer.location : targetCustomer.buildingName})",
              style: const TextStyle(color: Colors.white),
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      isSwitchingAccount = false;
      notifyListeners();
      debugPrint("Error switching account: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text("Failed to switch account: $e"),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<bool> _showConfirmationDialog(
      BuildContext context, String title, String message) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: clFFFFFF,
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            child: Text(
              "No",
              style: TextStyle(color: cl000000),
            ),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            child: Text(
              "Yes",
              style: TextStyle(color: cl000000),
            ),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );
  }

  Future<void> pickImage(
      ImageSource source, String id, BuildContext parentContext) async {
    final pickedFile = await picker.pickImage(source: source, imageQuality: 20);

    if (pickedFile == null) return;

    serviceRequestPhotoFile = File(pickedFile.path);

    bool addDb = await _showConfirmationDialog(
      parentContext, // <- MUST use parent context
      "Add Profile Picture?",
      "Do you want to update this customer's profile picture?",
    );

    if (!addDb) return;

    await uploadCustomerImage(id);
  }

  Future<void> uploadCustomerImage(String customerId) async {
    if (serviceRequestPhotoFile == null) return;

    isUploading = true;
    notifyListeners();

    try {
      String fileName =
          "customer_images/${DateTime.now().millisecondsSinceEpoch}.jpg";

      firebase_storage.Reference ref =
          firebase_storage.FirebaseStorage.instance.ref().child(fileName);

      await ref.putFile(serviceRequestPhotoFile!);
      String url = await ref.getDownloadURL();

      await db.collection("CUSTOMERS").doc(customerId).update({
        "CUSTOMER_IMAGE": url,
      });

      // Update local UI state immediately
      _customer = _customer.copyWith(photoUrl: url);
      photoUrlController.text = url;
      serviceRequestPhotoNetwork = url;
    } catch (e) {
      print("Upload error: $e");
    }

    isUploading = false;
    notifyListeners();
  }

  void confirmRemoveImage(BuildContext context, String id) async {
    bool remove = await _showConfirmationDialog(
      context,
      "Remove Image?",
      "Do you want to delete this profile picture?",
    );

    if (!remove) return;

    isUploading = true;
    notifyListeners();

    try {
      await db.collection("CUSTOMERS").doc(id).update({
        "CUSTOMER_IMAGE": "",
      });

      // Update local UI state immediately
      _customer = _customer.copyWith(photoUrl: "");
      photoUrlController.text = "";
    } catch (e) {
      print("Remove image error: $e");
    }

    isUploading = false;
    notifyListeners();
  }

  Future<String> getGuestOrCustomerId() async {
    final prefs = await SharedPreferences.getInstance();
    String? customerId = prefs.getString("customerId");

    if (customerId == null || customerId.isEmpty) {
      customerId = prefs.getString("guestId");
      if (customerId == null || customerId.isEmpty) {
        customerId = "GUEST_${DateTime.now().millisecondsSinceEpoch}";
        await prefs.setString("guestId", customerId);
      }
    }
    return customerId!;
  }

  bool addToCartLoader = false;

  Future<bool> addToCart({
    required BuildContext context,
    required String productId,
    required String productName,
    required String productImage,
    num price = 0, // No longer stored, kept for backward compatibility
    num offerPrice = 0, // No longer stored, kept for backward compatibility
    num offerPercentage =
        0, // No longer stored, kept for backward compatibility
    required String productCategory,
    Map<String, dynamic>? productPrice, // No longer stored
  }) async {
    // Check if product is already in cart — block re-add and notify user
    if (cartProductIds.contains(productId)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This product is already in your cart.'),
            backgroundColor: Color(0xFF2C3F9D),
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }
      return false;
    }

    addToCartLoader = true;
    notifyListeners();

    try {
      final String customerId = await getGuestOrCustomerId();

      final cartCollection = db.collection("CART");

      await db.runTransaction((transaction) async {
        final querySnapshot = await cartCollection
            .where("PRODUCT_ID", isEqualTo: productId)
            .where("CUSTOMER_ID", isEqualTo: customerId)
            .limit(1)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          final doc = querySnapshot.docs.first;
          final docRef = doc.reference;

          final currentQty = (doc["QUANTITY"] ?? 1) as int;

          transaction.update(docRef, {
            "QUANTITY": currentQty + quantityController,
          });
        } else {
          String id = DateTime.now().millisecondsSinceEpoch.toString();
          final cartDocRef = cartCollection.doc(id);

          transaction.set(cartDocRef, {
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": productName,
            "PRODUCT_IMAGE": productImage,
            "PRODUCT_CATEGORY": productCategory,
            "QUANTITY": quantityController,
            "CUSTOMER_ID": customerId,
            "ADDED_BY_DATE": FieldValue.serverTimestamp(),
          });
        }
      });
      cartProductIds.add(productId);
      fetchCartProducts();
      fetchAllCartProducts();
      debugPrint("Item added/updated in cart successfully");
    } catch (e, stack) {
      debugPrint("Add to cart error: $e");
      debugPrint(stack.toString());
    }

    addToCartLoader = false;
    notifyListeners();
    return true;
  }

  num get cartOfferTotal {
    return cartModelList.fold(
      0,
      (sum, item) => sum + (item.offerPrice * item.quantity),
    );
  }

  Set<String> cartProductIds = {};
  bool cartCheckLoader = false;
  Future<void> fetchCartProducts() async {
    try {
      cartProductIds.clear();

      final String customerId = await getGuestOrCustomerId();

      final snapshot = await db
          .collection("CART")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      for (var doc in snapshot.docs) {
        cartProductIds.add(doc["PRODUCT_ID"]);
      }

      notifyListeners();
    } catch (e) {
      debugPrint("Cart fetch error: $e");
    }
  }

  List<CartModel> cartModelList = [];
  bool cartLoader = false;

  List<MergedProductModel> allProductsList = [];
  List<CouponDetailsModel> allCouponsList = [];
  bool fetchAllProductsAndCouponsLoader = false;

  Future<void> fetchAllProductsAndCoupons() async {
    if (fetchAllProductsAndCouponsLoader) {
      // If already fetching, just wait for it to finish and return
      while (fetchAllProductsAndCouponsLoader) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
      return;
    }

    fetchAllProductsAndCouponsLoader = true;
    // Don't call notifyListeners() here to avoid unnecessary rebuilds during splash
    try {
      allProductsList.clear();
      allCouponsList.clear();

      final productsSnapshot = await db.collection("PRODUCTS").get();
      for (var doc in productsSnapshot.docs) {
        final data = doc.data();
        allProductsList.add(MergedProductModel(
          data['PRODUCT_ID']?.toString() ?? doc.id,
          data['PRODUCT_IMAGE']?.toString() ?? '',
          data['PRODUCT_NAME']?.toString() ?? '',
          double.tryParse(data['PRICE']?.toString() ?? '0') ?? 0.0,
          int.tryParse(data['SALES_COUNT']?.toString() ?? '0') ?? 0,
          false,
          data['PLANS']?.toString() ?? '',
          data['PRODUCT_CATEGORY_NAME']?.toString() ??
              data['PRODUCT_CATEGORY']?.toString() ??
              '',
          double.tryParse(data['OFFER_PRICE']?.toString() ?? '0') ?? 0.0,
          double.tryParse(data['OFFER_PERCENTAGE']?.toString() ?? '0') ?? 0.0,
          data['REGION']?.toString() ?? '',
          data['RETURN_PRODUCT_ID']?.toString(),
          data['PRODUCT_DESCRIPTION']?.toString() ?? '',
          data['PRODUCT_PRICE'], // Storing full map for later resolution
        ));
      }

      final couponsSnapshot = await db.collection("COUPONS").get();
      for (var doc in couponsSnapshot.docs) {
        final data = doc.data();
        final rawIndex = data["INDEX"] ?? data["INDEX_NUMBER"] ?? data["SORT_INDEX"] ?? 999;
        final int indexVal = rawIndex is num
            ? rawIndex.toInt()
            : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

        allCouponsList.add(CouponDetailsModel(
          data['COUPON_ID']?.toString() ?? doc.id,
          data['COUPON_IMAGE']?.toString() ?? data['IMAGE']?.toString() ?? '',
          data['NAME']?.toString() ?? data['COUPON_NAME']?.toString() ?? '',
          data['SYMBOL']?.toString() ?? '',
          data['REGION']?.toString() ?? '',
          data['REGION_ID']?.toString() ?? '',
          data['DESCRIPTION']?.toString() ?? '',
          false,
          num.tryParse(data['COUPON_PRICE']?.toString() ??
                  data['PRICE']?.toString() ??
                  '0') ??
              0,
          num.tryParse(data['COUPON_OFFER_PRICE']?.toString() ??
                  data['OFFER_PRICE']?.toString() ??
                  '0') ??
              0,
          num.tryParse(data['BOTTLE_COUNT']?.toString() ??
                  data['NUMBER_OF_BOTTLES']?.toString() ??
                  '0') ??
              0,
          num.tryParse(data['LEAF_COUNT']?.toString() ?? '0') ?? 0,
          int.tryParse(data['STOCK']?.toString() ?? '0') ?? 0,
          num.tryParse(
                  data['COUPON_LEAF_CALCULATION_PRICE']?.toString() ?? '0') ??
              0,
          data['SERIAL_NUMBER']?.toString() ?? '',
          index: indexVal,
        ));
      }
      allCouponsList.sort((a, b) => a.index.compareTo(b.index));
    } catch (e) {
      debugPrint("Fetch all products/coupons error: $e");
    }
    fetchAllProductsAndCouponsLoader = false;
    notifyListeners();
  }

  Future<void> fetchAllCartProducts() async {
    cartLoader = true;
    notifyListeners();

    if (allProductsList.isEmpty || allCouponsList.isEmpty) {
      await fetchAllProductsAndCoupons();
    }

    try {
      final String customerId = await getGuestOrCustomerId();

      final snapshot = await db
          .collection("CART")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      cartModelList.clear();
      cartProductIds.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionName = prefs.getString("region");
      String? regionId = prefs.getString("regionId");

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final String productId = data["PRODUCT_ID"] ?? "";
        final String category = data["PRODUCT_CATEGORY"] ?? "";

        if (productId.isNotEmpty) {
          cartProductIds.add(productId);
        }

        // Fallback to stored price if not found in active products/coupons
        num price = data["PRICE"] ?? 0;
        num offerPrice = data["OFFER_PRICE"] ?? 0;
        num offerPercentage = data["OFFER_PERCENTAGE"] ?? 0;

        if (category.toLowerCase() == "coupons") {
          final coupon = allCouponsList.firstWhere(
            (c) =>
                c.couponId == productId &&
                (regionId == null || c.regionId == regionId),
            orElse: () => allCouponsList.firstWhere(
              (c) =>
                  c.couponId == productId, // Fallback if region matching fails
              orElse: () => CouponDetailsModel(
                  "", "", "", "", "", "", "", false, 0, 0, 0, 0, 0, 0, ""),
            ),
          );
          if (coupon.couponId.isNotEmpty) {
            price = coupon.couponPrice;
            offerPrice = coupon.couponOfferPrice;
          }
        } else {
          final product = allProductsList.firstWhere(
            (p) => p.productId == productId,
            orElse: () => MergedProductModel(
                "", "", "", 0, 0, false, "", "", 0, 0, "", null, "", null),
          );
          if (product.productId.isNotEmpty) {
            price = product.price;
            offerPrice = product.offerPrice;
            if (regionName != null &&
                product.productPrice != null &&
                product.productPrice![regionName] != null) {
              final regionData =
                  product.productPrice![regionName] as Map<String, dynamic>;
              price =
                  num.tryParse(regionData["PRICE"]?.toString() ?? '') ?? price;
              offerPrice =
                  num.tryParse(regionData["OFFER_PRICE"]?.toString() ?? '') ??
                      offerPrice;
            }
          } else {
            // Also attempt to resolve stored productPrice map for fallback
            Map<String, dynamic>? storedProductPriceMap = data["PRODUCT_PRICE"];
            if (regionName != null &&
                storedProductPriceMap != null &&
                storedProductPriceMap[regionName] != null) {
              final regionData =
                  storedProductPriceMap[regionName] as Map<String, dynamic>;
              price =
                  num.tryParse(regionData["PRICE"]?.toString() ?? '') ?? price;
              offerPrice =
                  num.tryParse(regionData["OFFER_PRICE"]?.toString() ?? '') ??
                      offerPrice;
            }
          }
        }

        if (price > 0 && offerPrice > 0 && offerPrice < price) {
          offerPercentage = ((price - offerPrice) / price) * 100;
        }

        final cartItem = CartModel.fromFirestore(
          doc,
          price: price,
          offerPrice: offerPrice,
          offerPercentage: offerPercentage,
        );
        cartModelList.add(cartItem);
      }
    } catch (e) {
      debugPrint("Fetch cart error: $e");
      cartModelList.clear();
      // cartProductIds.clear();
    }

    cartLoader = false;
    notifyListeners();
  }

  // Future<void> updateCartQuantity({
  //   required String cartId,
  //   required bool isIncrement,
  // }) async {
  //   final docRef = db.collection("CART").doc(cartId);
  //
  //   await db.runTransaction((tx) async {
  //     final snap = await tx.get(docRef);
  //     int qty = snap["QUANTITY"] ?? 1;
  //
  //     if (!isIncrement && qty == 1) return;
  //
  //     tx.update(docRef, {
  //       "QUANTITY": isIncrement ? qty + 1 : qty - 1,
  //     });
  //   });
  //
  //   await fetchCartProducts();
  // }

  Future<void> updateCartQuantity({
    required String cartId,
    required bool isIncrement,
  }) async {
    final index = cartModelList.indexWhere((e) => e.cartId == cartId);
    if (index == -1) return;

    int currentQty = cartModelList[index].quantity;

    if (!isIncrement && currentQty == 1) return;

    cartModelList[index] = CartModel(
      cartId: cartModelList[index].cartId,
      productId: cartModelList[index].productId,
      productName: cartModelList[index].productName,
      productImage: cartModelList[index].productImage,
      price: cartModelList[index].price,
      offerPrice: cartModelList[index].offerPrice,
      offerPercentage: cartModelList[index].offerPercentage,
      productCategory: cartModelList[index].productCategory,
      quantity: isIncrement ? currentQty + 1 : currentQty - 1,
      addedByDate: cartModelList[index].addedByDate,
    );

    notifyListeners();
    try {
      await db.collection("CART").doc(cartId).update({
        "QUANTITY": isIncrement ? currentQty + 1 : currentQty - 1,
      });
    } catch (e) {
      debugPrint("Quantity update failed: $e");
    }
  }

  Future<void> removeFromCart(
      String cartId, String productId, BuildContext context) async {
    await db.collection("CART").doc(cartId).delete();
    cartProductIds.remove(productId);
    cartModelList.removeWhere((e) => e.productId == productId);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
              'Removed from cart successfully',
            ),
            backgroundColor: redFF3010),
      );
    }
    notifyListeners();
  }

  Future<void> clearCartByCustomerId() async {
    try {
      final String customerId = await getGuestOrCustomerId();

      if (customerId == null || customerId.isEmpty) return;

      final snapshot = await db
          .collection("CART")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      if (snapshot.docs.isEmpty) return;

      final batch = db.batch();

      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();

      cartProductIds.clear();
      cartModelList.clear();
      notifyListeners();
    } catch (e) {
      debugPrint("Clear cart error: $e");
    }
  }

  /// in hand products

  bool inHandProductIsLoading = true;
  Map<String, dynamic> inHandProductData = {};
  double get totalDepositAmount {
    double total = 0;

    if (inHandProductData.isEmpty) return 0;

    if (inHandProductData.containsKey('fiveGallonBottle')) {
      final fiveGallon = inHandProductData['fiveGallonBottle'];
      total += (fiveGallon['total'] ?? 0).toDouble();
    }

    if (inHandProductData.containsKey('products')) {
      inHandProductData['products'].forEach((key, product) {
        if (product.containsKey('deposit')) {
          total += (product['deposit'] ?? 0).toDouble();
        }
      });
    }

    return total;
  }

  Future<void> loadInHandProductData(String customerId) async {
    print("Loading in-hand products for customerId: $customerId");
    inHandProductIsLoading = true;
    notifyListeners();
    try {
      final data = await fetchInHandProducts(customerId);
      inHandProductData = data;
      inHandProductIsLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error loading product data: $e');
      inHandProductIsLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> fetchInHandProducts(String customerId) async {
    try {
      final customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();
      if (customerDoc.exists) {
        final custData = customerDoc.data() as Map<String, dynamic>;
        if (custData["DSR_STATUS"] == "DSR_CLEARED" ||
            custData["DSR_CLEARED"] == "YES" ||
            custData["DSR_CLEARED"] == true) {
          return {
            'fiveGallonBottle': {
              'deposit': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'total': 0.0,
              'image': '',
              'totalFiveGallon': 0.0,
            },
            'products': {},
            'productsTotal': 0.0,
            'productsCount': 0.0
          };
        }
      }
    } catch (e) {
      debugPrint("Error checking customer DSR clearance: $e");
    }

    final billQuerySnapshot = await db
        .collection("SERVICE_AGREEMENTS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .get();

    Map<String, dynamic> results = {
      'fiveGallonBottle': {
        'deposit': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
        'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
        'total': 0.0,
        'image': '',
        'totalFiveGallon': 0.0,
      },
      'products': {},
      'productsTotal': 0.0,
      'productsCount': 0.0
    };

    if (billQuerySnapshot.docs.isEmpty) return results;

    double depositIssuedCount = 0.0;
    double depositReturnCount = 0.0;
    double facilityIssuedCount = 0.0;
    double facilityReturnCount = 0.0;
    double depositPricePerUnit = 0.0;
    String productImage = "";

    for (var doc in billQuerySnapshot.docs) {
      final map = Map<String, dynamic>.from(doc.data());
      final agreementType = (map["AGREEMENT_TYPE"] ?? "").toString();
      final existingCustomer = (map["EXISTING_CUSTOMER"] ?? "").toString();
      final isNewOrExtra = agreementType == "NEW" || agreementType == "EXTRA";

      // ---- Handle Five Gallon Bottle ----
      if (map["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData = Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);

        final deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
        final facility = (bottleData["FACILITY"] ?? 0).toDouble();
        productImage = (bottleData["PRODUCT_IMAGE"] ?? "").toString();
        depositPricePerUnit = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();

        if (existingCustomer == "YES" && agreementType.isEmpty) {
          depositIssuedCount += deposit;
          facilityIssuedCount += facility;
        } else {
          if (isNewOrExtra) {
            depositIssuedCount += deposit;
            facilityIssuedCount += facility;
          } else {
            depositReturnCount += deposit;
            facilityReturnCount += facility;
          }
        }
      }

      // ---- Handle Products ----
      if (map['PRODUCTS'] is Map<String, dynamic>) {
        print("dsjbhfjhdfsbh");
        try {
          final productsMap = Map<String, dynamic>.from(map['PRODUCTS']);

          for (var entry in productsMap.entries) {
            final productId = entry.key;
            final productData = Map<String, dynamic>.from(entry.value);

            // final productId = (productData["PRODUCT_ID"] ?? '').toString();
            final planType = (productData["PLAN"] ?? '').toString();
            final category = (productData["CATEGORY"] ?? '').toString();
            final productName = (productData["NAME"] ?? '').toString();
            final imageUrl = (productData["IMAGE_URL"] ?? '').toString();
            final quantity = (productData["QUANTITY"] ?? 0).toDouble();
            final price = (productData["PRICE"] ?? 0).toDouble();

            if (category == "Accessories" && productName != "Tissue (5pcs)") {
              // Use product name as the unique key instead of productId to group same products
              final uniqueKey = productName;

              results['products'].putIfAbsent(
                  uniqueKey,
                  () => {
                        'name': productName,
                        'image': imageUrl,
                        'price': price,
                        'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                        'sale': {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                        'total': 0.0,
                        'totalCount': 0.0
                      });

              final product = results['products'][uniqueKey];

              if (existingCustomer == "YES" && agreementType.isEmpty) {
                if (planType == "Facility") {
                  product['facility']['issued'] += quantity;
                } else if (planType == "Sale") {
                  product['sale']['issued'] += quantity;
                }
              } else {
                if (planType == "Facility") {
                  isNewOrExtra
                      ? product['facility']['issued'] += quantity
                      : product['facility']['return'] += quantity;
                } else if (planType == "Sale") {
                  isNewOrExtra
                      ? product['sale']['issued'] += quantity
                      : product['sale']['return'] += quantity;
                }
              }
            }
          }
        } catch (e, stackTrace) {
          debugPrint('Error parsing PRODUCTS: $e');
          debugPrintStack(stackTrace: stackTrace);
        }
      }
    }

    // ---- Final calculations ----
    final depositNet = depositIssuedCount - depositReturnCount;
    final facilityNet = facilityIssuedCount - facilityReturnCount;
    final totalFiveGallon = depositNet + facilityNet;

    results['fiveGallonBottle']['deposit'] = {
      'issued': depositIssuedCount,
      'return': depositReturnCount,
      'net': depositNet,
      'total': depositNet * depositPricePerUnit,
      'image': productImage,
    };

    results['fiveGallonBottle']['facility'] = {
      'issued': facilityIssuedCount,
      'return': facilityReturnCount,
      'net': facilityNet,
      'total': 0.0,
      'image': productImage,
    };

    results['fiveGallonBottle']['total'] =
        results['fiveGallonBottle']['deposit']['total'];
    results['fiveGallonBottle']['totalFiveGallon'] = totalFiveGallon;

    double totalProductsAmount = 0.0;
    double totalProductsCount = 0.0;

    results['products'].forEach((_, product) {
      product['facility']['net'] = (product['facility']['issued'] ?? 0.0) -
          (product['facility']['return'] ?? 0.0);
      product['sale']['net'] = (product['sale']['issued'] ?? 0.0) -
          (product['sale']['return'] ?? 0.0);

      product['total'] = product['sale']['net'] * (product['price'] ?? 0.0);
      product['totalCount'] =
          product['sale']['net'] + product['facility']['net'];

      totalProductsAmount += product['total'];
      totalProductsCount += product['totalCount'];
    });

    results['productsTotal'] = totalProductsAmount;
    results['productsCount'] = totalProductsCount;

    return results;
  }

  List<ConsumptionModel> consumptionList = [];
  bool consumptionLoader = false;

  Future<void> fetchLast3ConsumptionHistory(String customerId) async {
    consumptionList.clear();
    consumptionLoader = true;
    notifyListeners();

    try {
      final querySnapshot = await db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime addedDate = DateTime.now();
          if (map['ADDED_BY_DATE'] is Timestamp) {
            addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          } else if (map['ADDED_BY_DATE'] is String) {
            addedDate =
                DateTime.tryParse(map['ADDED_BY_DATE']) ?? DateTime.now();
          }

          String paymentType = '';
          if (map['PAYMENT_TYPE'] != null) {
            paymentType = (map['PAYMENT_TYPE'] as List).join(", ");
          }

          // Handle TIME
          String formattedTime = "-";
          if (map["ADDED_BY_DATE"] != null &&
              map['ADDED_BY_DATE'] is Timestamp) {
            try {
              // DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
              DateTime parsedTime =
                  (map['ADDED_BY_DATE'] as Timestamp).toDate();
              formattedTime = DateFormat('hh:mm a').format(parsedTime);
            } catch (e) {
              formattedTime = '-';
            }
          }

          // Handle DATE
          String formattedDate = "-";
          if (map["ADDED_BY_DATE"] != null) {
            if (map["ADDED_BY_DATE"] is Timestamp) {
              formattedDate = DateFormat('dd-MM-yyyy')
                  .format((map["ADDED_BY_DATE"] as Timestamp).toDate());
            } else if (map["ADDED_BY_DATE"] is String) {
              try {
                DateTime parsedDate = DateTime.parse(map["ADDED_BY_DATE"]);
                formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
              } catch (e) {
                formattedDate = '-';
              }
            }
          }

          List<SelectedProduct> selectedProductsForCC = [];
          if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
            Map<String, dynamic> productsMap =
                Map<String, dynamic>.from(map["PRODUCTS"]);
            productsMap.forEach((productId, productData) {
              selectedProductsForCC.add(
                SelectedProduct.fromMap(
                    productId, Map<String, dynamic>.from(productData)),
              );
            });
          } // Extract COUPON_DATA
          List<CouponData> couponDataList = [];
          if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
            Map<String, dynamic> couponMap =
                Map<String, dynamic>.from(map["COUPON_DATA"]);
            couponMap.forEach((couponId, couponDataMap) {
              couponDataList.add(
                CouponData.fromMap(
                    couponId, Map<String, dynamic>.from(couponDataMap)),
              );
            });
          }

          consumptionList.add(ConsumptionModel(
            dsrCount: (map["DSR_BOTTLES"]?.toString()) ?? "",
            paymentType: paymentType,
            addedDate: addedDate,
            date: formattedDate,
            time: formattedTime,
            totalAmount: (map["GRAND_TOTAL"]?.toString()) ?? "",
            saledCount: (map["FILLED_FIVE_GALLON_BOTTLE"]) ?? 0,
            productModel: selectedProductsForCC,
            filledFiveGallonCount:
                (map['FILLED_FIVE_GALLON_BOTTLE']?.toString()) ?? '0',
            customerPrice: (map['CUSTOMER_PRICE']?.toString()) ?? '0',
            couponData: couponDataList,
            billId: (map["BILL_ID"]?.toString()) ?? "",
            agreementType: (map["AGREEMENT_TYPE"]?.toString()) ?? "",
            bottleDeposit: (map["FIVE_GALLON_BOTTLE"] != null &&
                    map["FIVE_GALLON_BOTTLE"] is Map)
                ? (map["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0).toDouble()
                : 0.0,
            fiveGallonBottle: map["FIVE_GALLON_BOTTLE"],
          ));
        }
      }

      print("Last 3 history length : ${consumptionList.length}");
      notifyListeners();
    } catch (e) {
      print("Error fetching last 3 history: $e");
    }
    consumptionLoader = false;
    notifyListeners();
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? _nextDeliveryDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;
  DateTime? get nextDeliveryDate => _nextDeliveryDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";
  String get formattedSelectedVacationEnd => _nextDeliveryDate != null
      ? "${_nextDeliveryDate!.day}/${_nextDeliveryDate!.month}/${_nextDeliveryDate!.year}"
      : "Next Delivery Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime today = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? today,
      firstDate: today,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      _selectedToDate = null;
      _nextDeliveryDate = null;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    if (_selectedFromDate == null) return;

    DateTime minToDate = _selectedFromDate!.add(const Duration(days: 1));

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? minToDate,
      firstDate: minToDate,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> setNextDeliveryDate(BuildContext context) async {
    if (_selectedFromDate == null) return;

    DateTime minToDate = _selectedFromDate!.add(const Duration(days: 1));

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _nextDeliveryDate ?? minToDate,
      firstDate: minToDate,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _nextDeliveryDate = pickedDate;
      notifyListeners();
    }
  }

  TextEditingController vacationRemarkController = TextEditingController();
  Map<String, dynamic>? customerDetailsForExistingCustomer;

  clearCustomerMessage() {
    _selectedFromDate = null;
    _nextDeliveryDate = null;
    _selectedToDate = null;
    vacationRemarkController.clear();
    notifyListeners();
  }

  bool isEditableVacation = false;
  bool markLoading = false;

  Future<bool> markCustomerVacation({
    String? remark,
    String? docId,
    required BuildContext context,
  }) async {
    print(upComingVacationId);
    print(docId);
    print("docId");
    markLoading = true;
    if (_selectedFromDate == null || _selectedToDate == null) {
      debugPrint('Vacation dates not set');
      markLoading = false;
      notifyListeners();
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    String forwardedById = prefs.getString('customerId') ?? 'Unknown';
    String forwardedByName = prefs.getString('customerName') ?? 'Unknown';

    try {
      final int vacationDays =
          _selectedToDate!.difference(_selectedFromDate!).inDays + 1;

      WriteBatch batch = db.batch();

      String key = docId ?? DateTime.now().millisecondsSinceEpoch.toString();
      upComingVacationId = key;

      final customerRef = db.collection('CUSTOMERS').doc(forwardedById);

      batch.update(customerRef, {
        'VACATION_FROM': Timestamp.fromDate(_selectedFromDate!),
        'VACATION_TO': Timestamp.fromDate(_selectedToDate!),
        // 'VACATION_NEXT_DELIVERY_DATE':
        // Timestamp.fromDate(_nextDeliveryDate!),
        'VACATION_NEXT_DELIVERY_DATE': _nextDeliveryDate != null
            ? Timestamp.fromDate(_nextDeliveryDate!)
            : null,
        'VACATION_ID': key,
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        // 'CUSTOMER_MESSAGE': messageController.text,
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': forwardedById,
        'VACATION_STATUS': 'ON_VACATION',
        'VACATION_DAYS': vacationDays,
      });

      // Fetch customer data
      DocumentSnapshot customerDoc = await customerRef.get();
      if (!customerDoc.exists) {
        debugPrint('Customer $forwardedById not found');
        return false;
      }
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes(forwardedById.toLowerCase());

      // Ticket data
      final ticketData = {
        'CUSTOMER_ID': forwardedById,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'ADDED_BY_ID': forwardedById,
        'ADDED_BY_DESIGNATION': "CUSTOMER",
        'SEARCHABLE_FIELD': prefixes.toList(),
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        // 'ROLE': selectedRole ?? '',
        'COMPLAINT_BRIEF': remark ?? '',
        // 'CUSTOMER_MESSAGE': customerMessage ?? '',
        'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "MARK VACATION",
        'VACATION_STATUS': 'ON_VACATION',
        'VACATION_FROM': Timestamp.fromDate(_selectedFromDate!),
        'VACATION_TO': Timestamp.fromDate(_selectedToDate!),
        // 'VACATION_NEXT_DELIVERY_DATE': Timestamp.fromDate(_nextDeliveryDate!),
        'VACATION_NEXT_DELIVERY_DATE': _nextDeliveryDate != null
            ? Timestamp.fromDate(_nextDeliveryDate!)
            : null,
        'VACATION_ID': key,
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        // 'CUSTOMER_MESSAGE': messageController.text,
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'ADDED_ADMIN_TYPE': "CUSTOMER",
        'VACATION_DAYS': vacationDays,
        // 'SELECTED_CHANNEL': selectedActionLabel,
      };

      // Add ticket data to collections

      batch.set(db.collection("MARK VACATION").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_LOGS").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(
          db
              .collection("CUSTOMERS")
              .doc(forwardedById)
              .collection('VACATION')
              .doc(key),
          ticketData,
          SetOptions(merge: true));

      // customerDetailsForExistingCustomer!["CUSTOMER_STATUS"] = "VACATION";
      // customerDetailsForExistingCustomer!['VACATION_FROM'] =
      //     Timestamp.fromDate(_selectedFromDate!);
      // customerDetailsForExistingCustomer!['VACATION_TO'] =
      //     Timestamp.fromDate(_selectedToDate!);

      // Commit the batch
      await batch.commit();
      clearCustomerMessage();

      debugPrint('Vacation marked successfully');
      markLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error marking vacation: $e');
      markLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> cancelCustomerVacation({
    required String vacationDocId,
    required String from,
    required BuildContext context,
  }) async {
    print(vacationDocId);
    print("vacationDocId");
    markLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String customerId = prefs.getString('customerId') ?? 'Unknown';
      final vacationDoc =
          await db.collection('MARK VACATION').doc(vacationDocId).get();
      final vacationData = vacationDoc.data();

      int vacationDays = 0;

      if (vacationData != null) {
        final Timestamp? vacationFromTs = vacationData['VACATION_FROM'];

        if (vacationFromTs != null) {
          final DateTime vacationFromDate = vacationFromTs.toDate();
          final DateTime vacationToDate =
              Timestamp.fromDate(DateTime.now()).toDate();
          vacationDays = vacationToDate.difference(vacationFromDate).inDays;
        }
      }

      WriteBatch batch = db.batch();

      final Map<String, dynamic> cancelData = {
        'VACATION_STATUS': from == "cancel" ? 'CANCELLED' : 'COMPLETED',
        from == "cancel" ? 'VACATION_CANCELLED_AT' : 'VACATION_COMPLETED_AT':
            FieldValue.serverTimestamp(),
        if (from != "cancel") 'VACATION_TO': Timestamp.fromDate(DateTime.now()),
        'VACATION_DAYS': vacationDays,
      };

      batch.update(
        db.collection('MARK VACATION').doc(vacationDocId),
        cancelData,
      );

      batch.update(
        db.collection('CUSTOMER_CARE_LOGS').doc(vacationDocId),
        cancelData,
      );

      batch.update(
        db.collection('CUSTOMER_LOGS').doc(vacationDocId),
        cancelData,
      );

      batch.update(
        db
            .collection('CUSTOMERS')
            .doc(customerId)
            .collection('VACATION')
            .doc(vacationDocId),
        cancelData,
      );

      batch.update(
        db.collection('CUSTOMERS').doc(customerId),
        {
          'VACATION_STATUS': from == "cancel" ? 'CANCELLED' : 'COMPLETED',
          'VACATION_FROM': null,
          'VACATION_TO': null,
          'VACATION_NEXT_DELIVERY_DATE': null,
          'VACATION_DAYS': 0,
          'VACATION_UPDATED_AT': DateTime.now(),
        },
      );

      await batch.commit();

      // fetchCustomerVacations();
      markLoading = false;
      clearUpcomingVacation();
      isEditableVacation = false;
      callNextReplace(MarkVacationScreen(), context);

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error cancelling vacation: $e');
      markLoading = false;
      notifyListeners();
      return false;
    }
  }

  List<VacationModel> vacationModelList = [];
  bool customerVacationLoader = false;
  Future<void> fetchCustomerVacations() async {
    customerVacationLoader = true;
    vacationModelList.clear();
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String customerId = prefs.getString('customerId') ?? '';

      if (customerId.isEmpty) {
        customerVacationLoader = false;
        notifyListeners();
        return;
      }

      DateTime now = DateTime.now();
      DateTime todayOnly = DateTime(
          now.year, now.month, now.day, now.hour, now.minute, now.second);

      final snapshot = await db
          .collection('CUSTOMERS')
          .doc(customerId)
          .collection('VACATION')
          .where(
            'VACATION_TO',
            isLessThan: Timestamp.fromDate(todayOnly),
          )
          .orderBy('VACATION_TO')
          .orderBy('VACATION_FROM', descending: true)
          .get();

      vacationModelList = snapshot.docs
          .map((doc) => VacationModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('Error fetching vacations: $e');
    }

    customerVacationLoader = false;
    notifyListeners();
  }

  String upComingVacationId = '';
  DateTime? upComingVacationStartDate;
  DateTime? upComingVacationEndDate;
  DateTime? upComingVacationNextDeliveryDate;
  DateTime? upComingVacationAddedDate;
  int upComingVacationVacationDays = 0;
  String? upComingVacationRemarks;

  Future<void> fetchUpcomingCustomerVacation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String customerId = prefs.getString('customerId') ?? '';

      if (customerId.isEmpty) return;

      final doc = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(customerId)
          .get();

      if (!doc.exists) return;

      final data = doc.data()!;
      DateTime now = DateTime.now();
      DateTime todayOnly = DateTime(now.year, now.month, now.day);

      final Timestamp? vacationToTs = data['VACATION_TO'];

      if (vacationToTs != null && vacationToTs.toDate().isAfter(todayOnly)) {
        upComingVacationId = data['VACATION_ID'] ?? '';

        upComingVacationStartDate =
            (data['VACATION_FROM'] as Timestamp?)?.toDate();

        upComingVacationEndDate = (data['VACATION_TO'] as Timestamp?)?.toDate();

        upComingVacationNextDeliveryDate =
            (data['VACATION_NEXT_DELIVERY_DATE'] as Timestamp?)?.toDate();

        upComingVacationAddedDate =
            (data['VACATION_UPDATED_AT'] as Timestamp?)?.toDate();

        upComingVacationVacationDays = data['VACATION_DAYS'] ?? 0;

        upComingVacationRemarks = data['VACATION_REMARKS'];
      } else {
        clearUpcomingVacation();
      }
      isEditableVacation = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching upcoming vacation: $e');
    }
  }

  void clearUpcomingVacation() {
    upComingVacationId = '';
    upComingVacationStartDate = null;
    upComingVacationEndDate = null;
    upComingVacationNextDeliveryDate = null;
    upComingVacationAddedDate = null;
    upComingVacationVacationDays = 0;
    upComingVacationRemarks = null;
    notifyListeners();
  }

  bool canEditVacation(DateTime endDate) {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final endDateOnly = DateTime(endDate.year, endDate.month, endDate.day);

    return endDateOnly.isAfter(todayDate);
  }

  void fetchSingleVacation() {
    isEditableVacation = true;
    _selectedFromDate = upComingVacationStartDate;
    _selectedToDate = upComingVacationEndDate;
    _nextDeliveryDate = upComingVacationNextDeliveryDate;
    vacationRemarkController.text = upComingVacationRemarks ?? "";
    notifyListeners();
  }

  bool isNewUnregisteredCustomer = false;
  bool isFromToSubscribe = false;

  List<MergedProductModel> productFiveGallonList = [];

  bool productFiveGallonLoader = false;

  Future<void> fetchFiveGallon() async {
    try {
      productFiveGallonList.clear();
      productFiveGallonLoader = true;
      notifyListeners();

      double waterPrice = 0;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? region = prefs.getString("region");

      final DocumentSnapshot waterPriceDoc =
          await db.collection("FIVE_GALLON_BOTTLE").doc(region).get();

      if (waterPriceDoc.exists) {
        final data = waterPriceDoc.data() as Map<String, dynamic>;
        waterPrice = (data["WATER_PRICE"] ?? 0).toDouble();
      }

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .where("PRODUCT_NAME", isNotEqualTo: "Empty Five Gallon Bottle")
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = waterPrice;
        double offerPrice = waterPrice;
        double offerPercentage = 0;

        productFiveGallonList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region!,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching FiveGallon products: $error");
      productFiveGallonList.clear();
    }

    productFiveGallonLoader = false;
    notifyListeners();
  }

  List<MergedProductModel> similarFiveGallonList = [];

  bool similarFiveGallonLoader = false;

  Future<void> fetchSimilarFiveGallon(String region, String productId) async {
    try {
      _quantityController = 1;
      similarFiveGallonList.clear();
      similarFiveGallonLoader = true;
      notifyListeners();

      double waterPrice = 0;

      final DocumentSnapshot waterPriceDoc =
          await db.collection("FIVE_GALLON_BOTTLE").doc(region).get();

      if (waterPriceDoc.exists) {
        final data = waterPriceDoc.data() as Map<String, dynamic>;
        waterPrice = (data["WATER_PRICE"] ?? 0).toDouble();
      }

      final QuerySnapshot snapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .where("PRODUCT_ID", isNotEqualTo: productId)
          .get();

      for (var document in snapshot.docs) {
        Map<String, dynamic> map = document.data() as Map<String, dynamic>;

        double price = waterPrice;
        double offerPrice = waterPrice;
        double offerPercentage = 0;

        similarFiveGallonList.add(
          MergedProductModel(
            map["PRODUCT_ID"] ?? "",
            map["PRODUCT_IMAGE"] ?? "",
            map["PRODUCT_NAME"] ?? "",
            price,
            0,
            false,
            '',
            map["PRODUCT_CATEGORY_NAME"] ?? "",
            offerPrice,
            offerPercentage,
            region,
            map["RETURN_PRODUCT_ID"] ?? "",
            map["PRODUCT_DESCRIPTION"] ?? "",
            map["PRODUCT_PRICE"],
          ),
        );
      }
    } catch (error) {
      debugPrint("Error fetching similar FiveGallon products: $error");
      similarFiveGallonList.clear();
    }

    similarFiveGallonLoader = false;
    notifyListeners();
  }

  Future<void> makeSupportPhoneCall(String phoneNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }

  Future<void> openWhatsApp(String phoneNumber) async {
    final Uri uri = Uri.parse("https://wa.me/$phoneNumber");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch WhatsApp for $phoneNumber');
    }
  }

  Future<CustomerDetailsModel?> getCustomerDetails(String customerId) async {
    debugPrint('Customer enquiry $customerId');

    try {
      final docSnapshot =
          await db.collection('CUSTOMERS').doc(customerId).get();
      // final docSnapshot = await db.collection('enquiries_test').doc(enquiryId).get();
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $customerId exist');
        try {
          return CustomerDetailsModel.fromMap(
              docSnapshot.data()!, docSnapshot.id);
        } catch (e) {
          debugPrint(e.toString() + "wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $customerId does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    }
    return null;
  }

  ///addCustomer Complaint
  Future<void> addCustomerComplaint(
    String userId,
    String userName,
    String selectedComplaints,
    String bottleType,
    int bottleCount,
    String mainSubIssue,
    String complaintDetails,
    String fiveGallonId, {
    Map<String, dynamic>? additionalData,
    CustomerDetailsModel? customerDataSalesMan,
  }) async {
    String complaintId =
        'Complaint${DateTime.now().millisecondsSinceEpoch.toString()}';
    String complaintIdSale = DateTime.now().millisecondsSinceEpoch.toString();
    final prefs = await SharedPreferences.getInstance();

    String? userIdSalesMn = prefs.getString('customerId');
    String? regionId = prefs.getString('regionId');
    // String? regionId = '1757318619480000';

    String? imageUrl = await uploadComplaintImage(complaintId);

    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(userId).get();
    Map<String, dynamic> customerData =
        customerDoc.exists && customerDoc.data() != null
            ? customerDoc.data() as Map<String, dynamic>
            : {};

    Map<String, dynamic> complaintData = {
      "COMPLAINT_ID": complaintId,
      "COMPLAINT_TYPES": selectedComplaints,
      "BOTTLE_TYPE": selectedComplaints == 'Replacement' ? bottleType : '',
      "BOTTLE_COUNT": selectedComplaints == 'Replacement' ? bottleCount : '',
      "MAIN_ISSUE": selectedComplaints != 'Replacement' ? bottleType : '',
      "SUB_ISSUE": selectedComplaints != 'Replacement' ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "STATUS": "PENDING",
      "CALL_TYPE_STATUS": "PENDING",
      "CUSTOMER_ID": userId,
      "CUSTOMER_NAME": userName,
      "ADDED_DATE": DateTime.now(),
      "ADDED_BY": 'CUSTOMER',
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      'COMPLAINT_IMAGE': imageUrl,
    };
    Map<String, dynamic> complaintDataSalesMan = {
      "COMPLAINT_ID": complaintIdSale,
      "DOC_ID": complaintIdSale,
      "CALLED_STATUS": "Pending",
      "ADDED_BY_ID": userIdSalesMn,
      "ADDED_BY": 'CUSTOMER',
      "REGION_ID": regionId,
      "CALL_TYPE":
          selectedComplaints == "Other" ? "OTHERCALL" : selectedComplaints,
      "BOTTLE_TYPE": selectedComplaints == 'Replacement' ? bottleType : '',
      "BOTTLE_COUNT": selectedComplaints == 'Replacement' ? bottleCount : '',
      "MAIN_ISSUE": selectedComplaints != 'Replacement' ? bottleType : '',
      "SUB_ISSUE": selectedComplaints != 'Replacement' ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "CALL_TYPE_STATUS": "PENDING",
      "ADDED_DATE": DateTime.now(),
      "CREATED_AT": DateTime.now(),
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      "ASSIGNED_ROUTE": (customerDataSalesMan?.route != null &&
              customerDataSalesMan!.route.isNotEmpty)
          ? customerDataSalesMan.route
          : (customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '')
              .toString(),
      'COMPLAINT_IMAGE': imageUrl,
      if (customerDataSalesMan != null) ...{
        'CUSTOMER_PHONE': customerDataSalesMan.customerPhone,
        'CUSTOMER_NAME': customerDataSalesMan.customerName,
        'CUSTOMER_ID': customerDataSalesMan.customerId,
        // 'CUSTOMER_PHONE_NUMBERS': customerDataSalesMan.customerPhoneNumbers,
        'BUILDING_NAME': customerDataSalesMan.buildingName,
        'BUILDING_NUMBER': customerDataSalesMan.buildingNumber,
        'LOCATION': customerDataSalesMan.location,
        'REGION': customerDataSalesMan.region,
        'ROUTE_NUMBER': customerDataSalesMan.route,
        'ROOM_NUMBER': customerDataSalesMan.roomNumber,
        'MAIN_ROAD': customerDataSalesMan.mainRoad,
        'LAND_MARK': customerDataSalesMan.landMark,

        'EMAIL_ID': customerDataSalesMan.email,
        'STREET_NAME': customerDataSalesMan.streetName,
        'CUSTOMER_WHATSAP': customerDataSalesMan.whatsappNumber,
        // 'CUSTOMER_WHATSAPP_NUMBERS': customerDataSalesMan.customerWhatsappNumbers ?? [],
        'CUSTOMER_PRICE': customerDataSalesMan.customerPrice,
        'CUSTOMER_STATUS': customerDataSalesMan.customerStatus,
        'DND_STATUS': customerDataSalesMan.dndStatus,
        // 'PAYMENT_MODE': customerDataSalesMan.paymentMode,
        // 'PAYMENT_TYPE': customerDataSalesMan.paymentType,
        'LATITUDE': customerDataSalesMan.latitude,
        'LONGITUDE': customerDataSalesMan.longitude,
        'SECTION': customerDataSalesMan.section,
        'REMARKS': customerDataSalesMan.remarks,
        'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption,
        'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor,
        'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer,
        'APPROVED_CREDIT_CUSTOMER': customerDataSalesMan.approvedCreditCustomer,
        'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
        'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
      },
    };

    if (additionalData != null) {
      complaintData.addAll(additionalData);
    }

    if (bottleType == 'Water Quality') {
      complaintData['WATER_QUALITY_ISSUES'] =
          additionalData?['waterQualityIssues'] ?? [];
    } else if (bottleType == 'Bottle Quality') {
      complaintData['BOTTLE_QUALITY_ISSUES'] =
          additionalData?['bottleQualityIssues'] ?? [];
    } else if (bottleType == 'Delivery Problems') {
      complaintData['DELIVERY_PROBLEMS'] =
          additionalData?['deliveryProblems'] ?? [];
    } else if (bottleType == 'Salesman Behavior') {
      complaintData['SALESMAN_BEHAVIOR_ISSUES'] =
          additionalData?['salesmanBehavior'] ?? [];
    } else if (bottleType == 'Subscription Issues') {
      complaintData['SUBSCRIPTION_ISSUES'] =
          additionalData?['subscriptionIssues'] ?? [];
    } else if (bottleType == 'Cooler Problems') {
      complaintData['COOLER_PROBLEMS'] =
          additionalData?['coolerProblems'] ?? [];
    } else if (bottleType == 'Bottle Dispenser Issues') {
      complaintData['BOTTLE_DISPENSER_ISSUES'] =
          additionalData?['bottleDispenserIssue'] ?? [];
    }

    String forwardedById = prefs.getString('customerId') ?? 'Unknown';
    String forwardedByName = prefs.getString('customerName') ?? 'Unknown';

    final ticketData = {
      'CUSTOMER_ID': userId,
      'ASSIGNED_ROUTE':
          (customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '')
              .toString(),
      'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
      'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
      'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
      'FLOOR': customerData['FLOOR'] ?? '',
      'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
      'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
      'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
      'REGION': customerData['REGION'] ?? '',
      'REGION_ID': customerData['REGION_ID'] ?? '',
      'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
      'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
      'ADDED_BY_NAME': forwardedByName,
      'SEARCHABLE_FIELD': [
        customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
        customerData['CUSTOMER_PHONE'] ?? '',
        userId.toLowerCase()
      ],
      'DATE': DateTime.now().toLocal().toString().split(' ')[0],
      'TIME': DateTime.now().toLocal().toString().split(' ')[1],
      'FORWARDED_BY_ID': forwardedById,
      'FORWARDED_BY_NAME': forwardedByName,
      'MAIN_ISSUE': bottleType,
      // 'SUB_ISSUE': additionalData,
      'SUB_ISSUE': (additionalData != null && additionalData.values.isNotEmpty)
          ? additionalData.values.first.toString()
          : '',
      // 'SUB_DETAILS_ISSUE': _subDetailComplaint,
      'CREATED_AT': FieldValue.serverTimestamp(),
      'CALL_TYPE': "TICKET",
      'CUSTOMER_STATUS': "PENDING",
      'ADDED_ADMIN_TYPE': 'CUSTOMER',
      'COMPLAINT_IMAGE': imageUrl,
    };
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    db
        .collection("CUSTOMER_LOGS")
        .doc(key)
        .set(ticketData, SetOptions(merge: true));
    db
        .collection("CUSTOMER_COMPLAINTS")
        .doc(complaintId)
        .set(complaintData, SetOptions(merge: true));
    db
        .collection("CUSTOMER_CARE_LOGS")
        .doc(complaintIdSale)
        .set(complaintDataSalesMan, SetOptions(merge: true));

    // getCustomerComplaints();
    notifyListeners();
  }

  File? _complaintImage;
  File? _compressedComplaintImage;
  String? _uploadedImageUrl;

  File? get complaintImage => _complaintImage;
  File? get compressedComplaintImage => _compressedComplaintImage;
  String? get uploadedImageUrl => _uploadedImageUrl;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickComplaintImage({
    required ImageSource source,
  }) async {
    try {
      final pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 100,
      );

      if (pickedFile != null) {
        // await cropImage(pickedFile.path);
      }
    } catch (e) {
      debugPrint("Pick image error: $e");
    }
  }

  // Future<void> cropImage(String path) async {
  //   try {
  //     final croppedFile = await ImageCropper().cropImage(
  //       sourcePath: path,
  //       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
  //       uiSettings: [
  //         AndroidUiSettings(
  //           toolbarTitle: 'Crop Image',
  //           toolbarColor: clFFFFFF,
  //           toolbarWidgetColor: cl000000,
  //         ),
  //         // IOSUiSettings(title: 'Crop Image'),
  //       ],
  //     );
  //
  //     if (croppedFile == null) return;
  //
  //     final File croppedImage = File(croppedFile.path);
  //     _complaintImage = croppedImage;
  //
  //     _compressedComplaintImage = await compressImage(croppedImage);
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("❗ Crop error: $e");
  //   }
  // }

  Future<File> compressImage(File file) async {
    try {
      final dir = await getTemporaryDirectory();
      final targetPath =
          "${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg";

      final XFile? result = await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: 50,
        minWidth: 800,
        minHeight: 800,
        format: CompressFormat.jpeg,
      );

      return result != null ? File(result.path) : file;
    } catch (e) {
      debugPrint("❗ Compress error: $e");
      return file;
    }
  }

  Future<String?> uploadComplaintImage(String complaintId) async {
    try {
      if (_compressedComplaintImage == null) return null;

      final ref = FirebaseStorage.instance
          .ref()
          .child("COMPLAINT_IMAGES")
          .child("$complaintId.jpg");

      await ref.putFile(_compressedComplaintImage!);
      _uploadedImageUrl = await ref.getDownloadURL();

      notifyListeners();
      return _uploadedImageUrl;
    } catch (e) {
      debugPrint("Upload error: $e");
      return null;
    }
  }

  void clearSelectedImage() {
    _complaintImage = null;
    _compressedComplaintImage = null;
    _uploadedImageUrl = null;
    notifyListeners();
  }

  void showImagePickerBottomSheet(BuildContext context, String from) {
    final navigator = Navigator.of(context);

    showModalBottomSheet(
      context: context,
      shape: const m.RoundedRectangleBorder(
        borderRadius: m.BorderRadius.vertical(top: m.Radius.circular(16)),
      ),
      builder: (context) {
        return m.SafeArea(
          child: m.Wrap(
            children: [
              m.ListTile(
                leading: const m.Icon(m.Icons.photo_library),
                title: const m.Text('Choose from Gallery'),
                onTap: () async {
                  navigator.pop();
                  await Future.delayed(const Duration(milliseconds: 100));
                  if (context.mounted) {
                    pickComplaintImage(source: ImageSource.gallery);
                  }
                },
              ),
              m.ListTile(
                leading: const m.Icon(m.Icons.camera_alt),
                title: const m.Text('Take a Photo'),
                onTap: () async {
                  navigator.pop();
                  await Future.delayed(const Duration(milliseconds: 100));
                  if (context.mounted) {
                    pickComplaintImage(source: ImageSource.camera);
                  }
                },
              ),
              const m.Divider(height: 1),
              m.ListTile(
                leading: const m.Icon(m.Icons.close),
                title: const m.Text('Cancel'),
                onTap: () => navigator.pop(),
              ),
            ],
          ),
        );
      },
    );
  }

  List<ServiceRequestSalesMan> customerServiceRequests = [];
  bool isServiceRequestLoading = false;

  Future<void> fetchServiceRequestsByCustomer(String customerId) async {
    isServiceRequestLoading = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("SERVICE_REQUEST")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          // .orderBy("CREATED_AT", descending: true)
          .get();

      customerServiceRequests = snapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
    } catch (e) {
      debugPrint("Error fetching service requests: $e");
    } finally {
      isServiceRequestLoading = false;
      notifyListeners();
    }
  }

  List<CustomerComplaintModelForCA> customerComplaintsList = [];
  bool isLoadingComplaints = false;

  Future<void> fetchCustomerComplaints(String customerId) async {
    isLoadingComplaints = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("CUSTOMER_COMPLAINTS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .orderBy("ADDED_DATE", descending: true)
          .get();

      customerComplaintsList = snapshot.docs
          .map((doc) => CustomerComplaintModelForCA.fromMap(doc.data()))
          .toList();
    } catch (e) {
      debugPrint("Error fetching complaints: $e");
    }

    isLoadingComplaints = false;
    notifyListeners();
  }

  TextEditingController enquiryCustomerWaterPriceCt = TextEditingController();
  double regionWaterPrice = 0.0;
  Future<void> fetchWaterPriceByRegion() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? regionName = prefs.getString('region');
      DocumentSnapshot regionPriceDoc =
          await db.collection("FIVE_GALLON_BOTTLE").doc(regionName).get();

      if (regionPriceDoc.exists) {
        Map<String, dynamic>? data =
            regionPriceDoc.data() as Map<String, dynamic>?;

        double waterPrice = (data?["WATER_PRICE"] ?? 0).toDouble();
        regionWaterPrice = waterPrice;
        enquiryCustomerWaterPriceCt.text = waterPrice.toString();
        notifyListeners();
      } else {
        enquiryCustomerWaterPriceCt.clear();
      }
    } catch (e) {
      debugPrint("Error fetching water price: $e");
      enquiryCustomerWaterPriceCt.clear();
    }
  }

  bool isEnquiryLoading = false;
  isEnquiryLoaderOn() {
    isEnquiryLoading = true;
    notifyListeners();
  }

  isEnquiryLoaderOff() {
    isEnquiryLoading = false;
    notifyListeners();
  }

  Map<String, bool> enquiryLoadingMap = {};

  bool isCouponLoading(String couponId) {
    return enquiryLoadingMap[couponId] ?? false;
  }

  void _setCouponLoading(String couponId, bool value) {
    enquiryLoadingMap[couponId] = value;
    notifyListeners();
  }

  bool checkWaterPriceChange() {
    double? newPrice = double.tryParse(enquiryCustomerWaterPriceCt.text);

    // print('   Text Field Value: "${enquiryCustomerWaterPriceCt.text}"');
    // print('   Parsed newPrice: $newPrice');
    // print('   waterPrice variable: $waterPrice');
    // print('   regionWaterPrice variable: $regionWaterPrice');
    // print('   Are they equal? ${newPrice == regionWaterPrice }');
    // print('==========================================');

    if (newPrice == null) return false;

    bool hasChanged = false;

    if (newPrice > regionWaterPrice) {
      hasChanged = true;
      print('Water price increased to $newPrice');
    } else if (newPrice < regionWaterPrice) {
      hasChanged = true;
      print('Water price decreased to $newPrice');
    } else {
      hasChanged = false;
      print('Water price unchanged (6.5 AED)');
    }

    notifyListeners();
    return hasChanged;
  }

  addEnquiry(
    BuildContext context, {
    required String fromWhere,
    required String productId,
    required String productName,
    required num productPrice,
    required num offerPrice,
    required String productCategory,
    required String productImage,
  }) async {
    print("this function called");
    isEnquiryLoaderOn();
    _setCouponLoading(productId, true);
    HashMap<String, Object> enquiryMap = HashMap();
    HashMap<String, Object> orderMap = HashMap();
    DateTime now = DateTime.now();
    String enquiryId = "";
    String customerId = "";

    final prefs = await SharedPreferences.getInstance();

    String? loginUserId = prefs.getString('customerId');
    String? loginUserName = prefs.getString('customerName');
    String? loginPhoneNumber = prefs.getString('customerPhone');
    String? whatsAppNumber = prefs.getString('whatsAppNumber');
    String? regionId = prefs.getString('regionId');
    String? region = prefs.getString('region');
    String? dndStatus = prefs.getString('dndStatus');
    String? vacationStatus = prefs.getString('vacationStatus');
    String? registerType = prefs.getString('registerType');
    String? buildingLocation = prefs.getString('buildingLocation');

    Map<String, Map<String, dynamic>> convertProductsToMap = {};
    if (fromWhere == 'cart') {
      for (final item in cartModelList) {
        convertProductsToMap[item.productId] = {
          'NAME': item.productName,
          'PRICE': item.offerPrice,
          'QUANTITY': item.quantity,
          'TOTAL_PRICE': item.offerPrice * item.quantity,
          'CATEGORY': item.productCategory,
          'IMAGE': item.productImage,
        };
      }
    } else {
      convertProductsToMap[productId] = {
        'NAME': productName,
        'PRICE': offerPrice,
        'TOTAL_PRICE': offerPrice * quantityController,
        'CATEGORY': productCategory,
        'QUANTITY': quantityController,
        'IMAGE': productImage,
      };
    }
    String newCode = loginUserId!.replaceFirst("CT", "");
    String docId = "EN${newCode}";
    // String docId = "EN${DateTime.now().millisecondsSinceEpoch}";

    // if(fromWhere=="NEW"){
    enquiryId = docId;
    customerId = loginUserId!;
    // }

    bool changed = checkWaterPriceChange();
    if (changed) {
      print("Water price has been changed — update in data");
    }

    orderMap["CUSTOMER_NAME"] = loginUserName!;
    orderMap["NAME_SEARCH"] = loginUserName.toLowerCase();
    List<String> phoneNumbers =
        loginPhoneNumber != null ? [loginPhoneNumber] : [];
    orderMap["CUSTOMER_PHONE"] = loginPhoneNumber!;
    orderMap['ORDERED_PRODUCTS'] = convertProductsToMap;
    orderMap["ADDED_BY_ID"] = loginUserId!;
    orderMap["ADDED_BY_NAME"] = loginUserName!;
    orderMap["ADDED_BY_PHONE"] = loginPhoneNumber!;
    orderMap["ADDED_ADMIN_TYPE"] = 'CUSTOMER'.toLowerCase();
    orderMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
    orderMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
    orderMap["DOC_ID"] = enquiryId;
    orderMap["CUSTOMER_ID"] = customerId;
    orderMap["ORDER_TYPE"] = 'ENQUIRY';
    orderMap["ORDER_STATUS"] = 'PENDING';

    final customerDoc =
        await db.collection('CUSTOMERS').doc(customerId).get();
    final cData = customerDoc.data() ?? {};

    enquiryMap["ACKNOWLEDGMENT_STATUS"] = 'PENDING';
    enquiryMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [];
    enquiryMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [];
    enquiryMap["ASSIGNED_REGION_ID"] = '';
    enquiryMap["ASSIGNED_STAFF_ID"] = [];

    enquiryMap["CUSTOMER_TAX_CATEGORY"] = 'INCLUDING';

    enquiryMap["CUSTOMER_NAME"] = loginUserName!;

    enquiryMap["NAME_SEARCH"] = loginUserName.toLowerCase();

    enquiryMap["CUSTOMER_PHONE"] = loginPhoneNumber!;
    enquiryMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
    enquiryMap["CALLED_STATUS"] = 'Pending';
    enquiryMap["CALL_TYPE_STATUS"] = 'PENDING';
    enquiryMap["EMAIL_ID"] =
        cData['CUSTOMER_EMAIL'] ?? cData['EMAIL_ID'] ?? '';
    enquiryMap["CUSTOMER_BACHELOR"] = "NO";
    enquiryMap["CUSTOMER_EXISTING_CUSTOMER"] = "NO";
    enquiryMap["CREDIT_CUSTOMER"] = "NO";
    enquiryMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
    enquiryMap["DOC_ID"] = docId;
    // if (fromWhere == 'products') {
    enquiryMap['ORDERED_PRODUCTS'] = convertProductsToMap;

    enquiryMap["SAME_AS_MOBILE"] =
        whatsAppNumber == loginPhoneNumber ? true : false;
    enquiryMap['SEARCHABLE_FIELD'] = [
      loginUserName.toLowerCase(),
      phoneNumbers.first,
      customerId.toLowerCase(),
    ];
    enquiryMap["WHATSAPP_NUMBER"] = whatsAppNumber!;
    // enquiryMap["CUSTOMER_TAX_CATEGORY"]=customerVatType;
    enquiryMap["TRN_NUMBER"] = '';
    enquiryMap["REGION"] = region!;
    enquiryMap["ASSIGNED_REGION_ID"] = regionId!;
    enquiryMap["REGION_ID"] = regionId!;
    enquiryMap["ROUTE_NUMBER"] =
        cData['ROUTE_NUMBER'] ?? cData['ROUTE'] ?? '';
    enquiryMap["ROUTE"] = cData['ROUTE'] ?? cData['ROUTE_NUMBER'] ?? '';
    enquiryMap["ROUTE_ID"] = cData['ROUTE_ID'] ?? '';
    enquiryMap["STREET_NAME"] = cData['STREET_NAME'] ?? '';
    enquiryMap["MAIN_ROAD"] = cData['MAIN_ROAD'] ?? '';
    enquiryMap["LAND_MARK"] = cData['LANDMARK'] ?? cData['LAND_MARK'] ?? '';
    enquiryMap["BUILDING_NAME"] = (cData['BUILDING_NAME'] != null &&
            cData['BUILDING_NAME'].toString().toUpperCase() != 'NIL')
        ? cData['BUILDING_NAME']
        : '';
    enquiryMap["BUILDING_NAME_SEARCH"] =
        (enquiryMap["BUILDING_NAME"] ?? '').toString().toLowerCase();
    enquiryMap["BUILDING_NUMBER"] = cData['BUILDING_NUMBER'] ?? '';
    enquiryMap["SECTION"] = cData['SECTION'] ?? '';
    enquiryMap["BUILDING_ID"] = cData['BUILDING_ID'] ?? '';
    enquiryMap["REQUIRED_BOTTLES"] = quantityController;

    enquiryMap["FLOOR"] = cData['FLOOR'] ?? '';
    enquiryMap["CALL_TYPE"] = 'ENQUIRY';
    enquiryMap["ROOM_NUMBER"] = cData['ROOM_NUMBER'] ?? '';
    enquiryMap["DND_STATUS"] = dndStatus!;
    enquiryMap["VACATION_STATUS"] = vacationStatus!;
    enquiryMap["REMARKS"] = '';
    enquiryMap["DELIVERY_DAY"] = cData['DELIVERY_DAY'] ?? [];
    enquiryMap["LOCATION"] = cData['LOCATION'] ?? '';
    // enquiryMap["CUSTOMER_PRICE"]=waterPrice;
    enquiryMap["CUSTOMER_PRICE"] =
        double.tryParse(enquiryCustomerWaterPriceCt.text.trim()) ?? 0.0;
    enquiryMap["CURRENT_WEEKLY_CONSUMPTION"] = 0;
    enquiryMap["CURRENT_PRICE"] = 0.0;
    enquiryMap["LATITUDE"] = cData['LATITUDE'] ?? 0.0;
    enquiryMap["LONGITUDE"] = cData['LONGITUDE'] ?? 0.0;
    enquiryMap["BUILDING_LOCATION"] =
        cData['BUILDING_LOCATION'] ?? buildingLocation ?? '';
    enquiryMap["COUNTRY_CODE"] = cData['COUNTRY_CODE'] ?? '';
    enquiryMap["WHATSAPP_COUNTRY_CODE"] =
        cData['WHATSAPP_COUNTRY_CODE'] ?? '';
    enquiryMap["CURRENT_SUPPLIER"] = '';
    enquiryMap["CURRENT_SUPPLIER_ID"] = '';
    enquiryMap["FOLLOW_UP_DATE"] = now;
    enquiryMap["FOLLOW_UP_DATE_MILLIS"] = now.millisecondsSinceEpoch;
    enquiryMap["CUSTOMER_CATEGORY"] =
        cData['CUSTOMER_CATEGORY'] ?? "Residence Customer";

    // if(fromWhere=="NEW"){
    enquiryMap["CREATED_AT"] = now;
    enquiryMap["FROM_CUSTOMER"] = 'YES';
    enquiryMap["ENQUIRY_DATE"] = now;
    enquiryMap["ENQUIRY_STATUS"] = "SAVED";
    enquiryMap["FOLLOWUP_STATUS"] = "NOT_VIEWED";
    enquiryMap["ENQUIRY_ID"] = enquiryId;
    enquiryMap["CUSTOMER_ID"] = customerId;
    enquiryMap["ADDED_DATE"] = now;
    enquiryMap["ADDED_BY_ID"] = loginUserId!;
    enquiryMap["ADDED_BY_NAME"] = loginUserName!;
    enquiryMap["ADDED_BY_PHONE"] = loginPhoneNumber!;
    enquiryMap["ADDED_ADMIN_TYPE"] = 'CUSTOMER'.toLowerCase();
    enquiryMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
    enquiryMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
    Map<String, dynamic> newFollowUp = {
      "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
      "ADDED_DATE": now,
      "DATE": now,
      "DATE_MILLI": now.millisecondsSinceEpoch,
      "REMARKS": '',
    };
    enquiryMap["FOLLOWUP_HISTORY"] = FieldValue.arrayUnion([newFollowUp]);

    if (changed) {
      debugPrint("Water price has been changed — update in data");
      double discountPrice =
          double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0;
      await db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(enquiryId).set({
        ...enquiryMap,
        "DISCOUNT_PRICE": discountPrice,
        "APPROVAL_STATUS": 'PENDING'
      }, SetOptions(merge: true));
      debugPrint("Water price has been changed — update in data");
    }
    await db
        .collection("ENQUIRIES")
        .doc(enquiryId)
        .set(enquiryMap, SetOptions(merge: true));
    await db
        .collection("ORDERS")
        .doc(enquiryId)
        .set(orderMap, SetOptions(merge: true));
    await db
        .collection("CUSTOMER_CARE_LOGS")
        .doc(enquiryId)
        .set(enquiryMap, SetOptions(merge: true));
    addEnquiryToPendingTasks(enquiryId, enquiryMap);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Enquiry added successfully'),
        backgroundColor: green00A82A,
      ),
    );
    if (isNewUnregisteredCustomer == true && isFromToSubscribe == true) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => BottomNavigationBarForSubscriberCustomer(
            customerId: loginUserId,
            registerType: registerType!,
            customerName: locationName,
            buildingLocation: buildingLocation!,
            regionName: region,
          ),
        ),
        (route) => false,
      );
    } else if (fromWhere != 'cart' && fromWhere != 'specific') {
      back(context);
    }
    if (fromWhere == 'cart') {
      clearCartByCustomerId();
    }

    isEnquiryLoaderOff();
    _setCouponLoading(productId, false);
    isNewUnregisteredCustomer = false;
    isFromToSubscribe = false;
    isAnyPendingOrder = true;
    notifyListeners();
  }

  Future<void> addEnquiryToPendingTasks(
      String enquiryId, Map<String, dynamic> enquiryMap) async {
    final docRef = db.collection("CUSTOMER_CARE_LOGS").doc(enquiryId);
    final snapshot = await docRef.get();

    if (snapshot.exists) {
      await docRef.set(enquiryMap, SetOptions(merge: true));
    }
  }

  bool addCustomerPhoneOrderLoading = false;

  bool phoneOrderLoading = false;

  void togglePhoneOrderLoading(bool value) {
    phoneOrderLoading = value;
    notifyListeners();
  }

  Future<void> addCustomerPhoneOrder(
    BuildContext context, {
    required String productId,
    required String productName,
    required num productPrice,
    required num offerPrice,
    required String productCategory,
    required String productImage,
    required String fromWhere,
  }) async {
    isEnquiryLoaderOn();
    _setCouponLoading(productId, true);
    addCustomerPhoneOrderLoading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final db = FirebaseFirestore.instance;

      final customerId = prefs.getString('customerId') ?? 'Unknown';
      final customerName = prefs.getString('customerName') ?? 'Unknown';
      final routeNo = prefs.getString('routeNo') ?? 'Unknown';

      String now_milli = DateTime.now().millisecondsSinceEpoch.toString();

      final phoneOrderId = "CA_PHORD$now_milli";
      final now = DateTime.now();

      final formattedDate = DateTime.now() != null
          ? DateFormat('dd/MM/yy').format(DateTime.now()!)
          : '';
      final customerDoc =
          await db.collection('CUSTOMERS').doc(customerId).get();
      final customerData = customerDoc.data() ?? {};
      final buildingLocation = prefs.getString('buildingLocation') ?? '';

      Map<String, Map<String, dynamic>> convertProductsToMap = {};
      if (fromWhere == 'cart') {
        for (final item in cartModelList) {
          convertProductsToMap[item.productId] = {
            'NAME': item.productName,
            'PRICE': item.offerPrice,
            'QUANTITY': item.quantity,
            'TOTAL_PRICE': item.offerPrice * item.quantity,
            'CATEGORY': item.productCategory,
            'IMAGE': item.productImage,
            'LOCATION': buildingLocation,
          };
        }
      } else {
        convertProductsToMap[productId] = {
          'NAME': productName,
          'PRICE': offerPrice,
          'TOTAL_PRICE': offerPrice * quantityController,
          'CATEGORY': productCategory,
          'QUANTITY': quantityController,
          'IMAGE': productImage,
        };
      }

      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      List<String> convertProductsId = [];

      if (fromWhere == 'cart') {
        for (final item in cartModelList) {
          convertProductsId.add(item.productId);
        }
      } else {
        if (productId != null) {
          convertProductsId.add(productId);
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes(customerId.toLowerCase());

      HashMap<String, Object> orderMap = HashMap();

      orderMap["CUSTOMER_NAME"] = customerName!;
      orderMap["NAME_SEARCH"] = customerName.toLowerCase();
      orderMap["CUSTOMER_PHONE"] = customerData['CUSTOMER_PHONE'] ?? '';
      orderMap['ORDERED_PRODUCTS'] = convertProductsToMap;
      orderMap["ADDED_BY_ID"] = customerId!;
      orderMap["ADDED_BY_NAME"] = customerName!;
      orderMap["ADDED_BY_PHONE"] = customerData['CUSTOMER_PHONE'] ?? '';
      orderMap["ADDED_ADMIN_TYPE"] = 'CUSTOMER'.toLowerCase();
      orderMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      orderMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
      orderMap["DOC_ID"] = phoneOrderId;
      orderMap["CUSTOMER_ID"] = customerId;
      orderMap["ORDER_TYPE"] = 'PHONE_ORDER';
      orderMap["ORDER_STATUS"] = 'PENDING';

      final Map<String, dynamic> phoneOrderData = {
        'DELIVERY_DATE': formattedDate,
        'PHONE_ORDER_PAYMENT_STATUS': "PENDING",
        'DELIVERY_DATE_MILLIES': now_milli,
        'PRODUCTS': convertProductsToMap,
        'ORDERED_PRODUCTS': convertProductsToMap,
        'PRODUCTS_IDS': convertProductsId,
        'GRAND_TOTAL': fromWhere == 'cart'
            ? cartOfferTotal
            : (offerPrice * quantityController),
        // "FIVE_GALLON_BOTTLE": fiveGallonBottles,

        // -- Document/urgent
        'DOCUMENT_IMAGE': '',
        'URGENT_ORDER': 'No',
        'PAYMENT_TYPE': 'Cash',
        'CUSTOMER_MESSAGE': '',
        'BANK_TRANSFER_AMOUNT': 0,
        // 'BANK_TRANSFER_AMOUNT':int.parse(phoneOrderAmountController.text),
        // -- Assignment
        'ASSIGNED_TO': '',
        'ASSIGNED_ROUTE': routeNo ?? '',
        'ASSIGNED_STAFF_ID': [],
        "ASSIGNED_STAFF_NAME": [],
        // -- Admin log
        'ADDED_ADMIN_TYPE': 'CUSTOMER',
        'ORDER_TIME': now,
        'CALL_TYPE': 'PHONEORDER',
        'PHONE_ORDER_DELIVERY_DATE': DateTime.now(),

        // -- Customer details
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '-',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '',
        'STREET_NAME': customerData['STREET_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'LAND_MARK': customerData['LAND_MARK'] ?? '',

        'ADDED_BY_NAME': customerName,
        'ORDER_BY_NAME': customerName,

        'FORWARDED_BY_ID': '',
        'ID': phoneOrderId,
        'PHONE_ORDER_ID': phoneOrderId,
        'CUSTOMER_STATUS': 'PENDING',
        'PHONE_ORDER_STATUS': 'PENDING',
        'CUSTOMER_CARE_ID': phoneOrderId,
        'CUSTOMER_LOGS_ID': phoneOrderId,
        'FROM_WHERE': "CUSTOMER_CARE",
        'DSR_BOTTLES': 0,
        'VIEWED_BY': null,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'SELECTED_CHANNEL': 'Call',
      };

      phoneOrderData['CREATED_AT'] = FieldValue.serverTimestamp();
      phoneOrderData['DATE'] = now.toLocal().toString().split(' ')[0];
      phoneOrderData['TIME'] = now.toLocal().toString().split(' ')[1];
      phoneOrderData['ADDED_DATE'] = now;
      phoneOrderData['CALLED_STATUS'] = "Pending";

      // if (compressedImage != null) {
      phoneOrderData['TRANSACTION_IMAGE'] = '';
      phoneOrderData['PHONE_ORDER_PAYMENT_STATUS'] = "PENDING";
      // }

      // --- Firestore Batch Write
      WriteBatch batch = db.batch();

      // Always write to PHONE_ORDERS and CUSTOMER_LOGS
      batch.set(db.collection('CUSTOMER_LOGS').doc(phoneOrderId),
          phoneOrderData, SetOptions(merge: true));
      batch.set(db.collection('ORDERS').doc(phoneOrderId), orderMap,
          SetOptions(merge: true));
      batch.set(db.collection('PHONE_ORDERS').doc(phoneOrderId), phoneOrderData,
          SetOptions(merge: true));
      await batch.commit();

      clearCustomerMessage();

      notifyListeners();
      if (fromWhere != 'cart' && fromWhere != 'specific') {
        back(context);
      }
      if (fromWhere == 'cart') {
        clearCartByCustomerId();
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Phone order saved successfully'),
            backgroundColor: greenC5000,
          ),
        );
      }
    } catch (e) {
      print('Error in addCustomerPhoneOrder: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to save phone order: $e')));
      }
    } finally {
      _setCouponLoading(productId, false);
      isEnquiryLoaderOff();
      addCustomerPhoneOrderLoading = false;
      notifyListeners();
    }
  }

  List<OrderModel> myOrdersModelList = [];
  bool isLoadingMyOrders = false;

  Future<void> fetchMyOrders() async {
    searchOrdersCt.clear();
    filteredOrders.clear();
    myOrdersModelList.clear();
    isLoadingMyOrders = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? customerId = prefs.getString('customerId');

      final snapshot = await db
          .collection("ORDERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      myOrdersModelList =
          snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList();
      filteredOrders = myOrdersModelList;
    } catch (e) {
      debugPrint("Error fetching complaints: $e");
    }

    isLoadingMyOrders = false;
    notifyListeners();
  }

  List<OrderModel> filteredOrders = [];
  FocusNode searchFocusNode = FocusNode();
  String _searchText = "";

  void setSearchText(String value) {
    _searchText = value.toLowerCase();
    _applySearch();
  }

  // void _applySearch() {
  //   if (_searchText.isEmpty) {
  //     filteredOrders = myOrdersModelList;
  //   } else {
  //     filteredOrders = myOrdersModelList.where((order) {
  //       return order.orderedProducts.values.any((product) {
  //         return product.name.toLowerCase().contains(_searchText);
  //       });
  //     }).toList();
  //   }
  //   notifyListeners();
  // }

  void _applySearch() {
    filteredOrders = myOrdersModelList.where((order) {
      final couponProducts = order.orderedProducts.values
          .where((p) => p.category.toLowerCase() == "coupons")
          .toList();

      if (selectedTab.toLowerCase() == "coupons") {
        return couponProducts.isNotEmpty &&
            (_searchText.isEmpty ||
                couponProducts
                    .any((p) => p.name.toLowerCase().contains(_searchText)));
      }

      // All Orders
      return order.orderedProducts.values.any((p) =>
          _searchText.isEmpty || p.name.toLowerCase().contains(_searchText));
    }).toList();

    notifyListeners();
  }

  TextEditingController searchOrdersCt = TextEditingController();

  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) return parsed;
      final parsedDouble = double.tryParse(value);
      if (parsedDouble != null) return parsedDouble.toInt();
    }
    return 0;
  }

  bool isAnyPendingOrder = false;

  Future<bool> hasPendingOrder(String customerId) async {
    final snapshot = await db
        .collection("ENQUIRIES")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("ENQUIRY_STATUS", isEqualTo: "SAVED")
        .limit(1)
        .get();

    return snapshot.docs.isNotEmpty;
  }

  Future<bool> hasCustomerEnquiries(String customerId) async {
    if (customerId.isEmpty) return false;
    try {
      final snapshot = await db
          .collection("ENQUIRIES")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) return true;

      String docId = customerId.startsWith("CT")
          ? "EN${customerId.replaceFirst("CT", "")}"
          : "EN$customerId";
      final docSnap = await db.collection("ENQUIRIES").doc(docId).get();
      if (docSnap.exists) return true;

      final orderSnapshot = await db
          .collection("ORDERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("ORDER_TYPE", isEqualTo: "ENQUIRY")
          .limit(1)
          .get();
      if (orderSnapshot.docs.isNotEmpty) return true;

      return false;
    } catch (e) {
      debugPrint("Error checking customer enquiries: $e");
      return false;
    }
  }

  bool isVacationActive = false;
  String vacationId = "";

  Future<bool> hasVacationActive() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String customerId = prefs.getString('customerId') ?? '';

    if (customerId.isEmpty) return false;

    final doc = await db.collection("CUSTOMERS").doc(customerId).get();

    if (!doc.exists) return false;

    final data = doc.data() as Map<String, dynamic>;

    if (data['VACATION_FROM'] == null || data['VACATION_TO'] == null) {
      return false;
    }

    DateTime vacationFrom = (data['VACATION_FROM'] as Timestamp).toDate();
    DateTime vacationTo = (data['VACATION_TO'] as Timestamp).toDate();

    DateTime now = DateTime.now();
    DateTime todayOnly = DateTime(now.year, now.month, now.day);

    bool isActive = (vacationFrom.isBefore(todayOnly) ||
            vacationFrom.isAtSameMomentAs(todayOnly)) &&
        (vacationTo.isAfter(todayOnly) ||
            vacationTo.isAtSameMomentAs(todayOnly));

    if (isActive) {
      vacationId = data['VACATION_ID'] ?? '';
      return true;
    }

    vacationId = '';
    return false;
  }

  int totalInHandCoupons = 0;

  Future<void> fetchTotalStock() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String customerId = prefs.getString('customerId') ?? '';

    final QuerySnapshot couponsSnapshot = await db
        .collection('CUSTOMERS')
        .doc(customerId)
        .collection('COUPONS')
        .get();

    int sum = 0;

    for (var doc in couponsSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final stock = data['CURRENT_STOCK'];

      if (stock != null && stock is num) {
        sum += stock.toInt();
      }
    }

    totalInHandCoupons = sum;
    debugPrint('Total Stock: $totalInHandCoupons');
    notifyListeners();
  }

  BillModel? phoneOrderedBill;
  bool isBillsLoading = false;

  Future<void> fetchBillsByPhoneOrderId(String phoneOrderId) async {
    isBillsLoading = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('PHONE_ORDER_ID', isEqualTo: phoneOrderId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        phoneOrderedBill = BillModel.fromMap(snapshot.docs.first.data());
      } else {
        phoneOrderedBill = null;
      }
    } catch (e) {
      debugPrint('Error fetching bills: $e');
    }

    isBillsLoading = false;
    notifyListeners();
  }

  String? selectedCancelReason;
  final TextEditingController otherReasonController = TextEditingController();
  bool isOtherSelected = false;
  DateTime? selectedCancelDeliveryDate;

  void setSelectedCancelReason(String? reason) {
    selectedCancelReason = reason;
    isOtherSelected = reason == "Other";
    notifyListeners();
  }

  void setSelectedCancelDeliveryDate(DateTime date) {
    selectedCancelDeliveryDate = date;
    notifyListeners();
  }

  void clearCancellationState() {
    selectedCancelReason = null;
    otherReasonController.clear();
    isOtherSelected = false;
    selectedCancelDeliveryDate = null;
    notifyListeners();
  }

  bool isCustomerInactive(DateTime lastServiceDate) {
    DateTime now = DateTime.now();
    int differenceInDays = now.difference(lastServiceDate).inDays;
    return differenceInDays >= 42;
  }

  bool isDeliveryAdded = false;
  Future<void> cancelTodaysDelivery(String reason, BuildContext context) async {
    try {
      isDeliveryAdded = true;
      notifyListeners();

      final customerData = await getCustomerDetails(_customer.customerId);
      if (customerData == null) {
        showSnackbar(context, "Customer details not found");
        return;
      }

      final DateTime selectedDate = selectedCancelDeliveryDate ?? DateTime.now();

      final now = DateTime.now().toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
        0,
        0,
      );
      String addedDateStr =
          '${selectedDate.year}-'
          '${selectedDate.month.toString().padLeft(2, '0')}-'
          '${selectedDate.day.toString().padLeft(2, '0')} '
          '${uaeTime.hour.toString().padLeft(2, '0')}:'
          '${uaeTime.minute.toString().padLeft(2, '0')}:'
          '${uaeTime.second.toString().padLeft(2, '0')}';

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String routeId = prefs.getString('routeId') ?? '';
      if (routeId.isEmpty) {
        routeId = customerData.routeId;
      }
      if (routeId.isEmpty) {
        routeId =
            customerData.route.isNotEmpty ? customerData.route : 'UnknownRoute';
      }

      String key = DateTime.now().microsecondsSinceEpoch.toString();
      String routeInfo =
          customerData.route.isEmpty ? "NoRoute" : customerData.route;
      String billId = "${routeInfo}_$key";

      final cancelMap = {
        "BILL_ID": billId,
        "ADDED_BY_ID": customerData.customerId,
        "ADDED_BY_NAME": customerData.customerName,
        "ADDED_BY_PHONE": customerData.customerPhone,
        "ADDED_BY_DESIGNATION": "CUSTOMER",
        "STATUS": "CANCELLED",
        "PHONE_ORDER_STATUS": "CANCELLED",
        "CANCELLATION_TYPE": "Cancelled",
        "RESPONSE_STATUS": "PENDING",
        "CANCELLED_DATE": DateTime.now(),
        "REASON": reason,
        "DELIVERY_STATUS": "PENDING",
        "DSR_BOTTLES": customerData.dsrBottles,
        "REQUIRED_BOTTLES": customerData.dsrBottles,
        "CUSTOMER_PRICE": customerData.customerPrice,
        "LAST_SERVICE_QUANTITY": 0,
        "RETURN_BOTTLES": 0,
        "TOTAL_FIVE_GALLON_BOTTLE_PRICE": 0,
        "CUSTOMER_CATEGORY": customerData.classification,
        "CUSTOMER_ID": customerData.customerId,
        "CUSTOMER_PHONE": customerData.customerPhone,
        "CUSTOMER_NAME": customerData.customerName,
        "ROUTE_NUMBER": customerData.route,
        "BUILDING_NAME": customerData.buildingName,
        "BUILDING_NUMBER": customerData.buildingNumber,
        "SECTION": customerData.section ?? "",
        "BUILDING_ID": customerData.buildingId,
        "BUILDING_LOCATION": customerData.buildingLocation,
        "REGION": customerData.region,
        "REGION_ID": customerData.regionId,
        "FLOOR": customerData.floor,
        "ROOM_NUMBER": customerData.roomNumber,
        "ADDED_BY_DATE": addedDateStr,
        "ADDED_BY_DATE_MILLIS": DateTime.now().microsecondsSinceEpoch,
        "ORDER_TYPE": 'DSR',
        "CANCELLED_USER_TYPE": "Customer",
        "CANCELLED_BY_NAME": customerData.customerName,
        "CANCELLED_BY_ID": customerData.customerId,
      };

      final cancelMapForCustomerCare = {
        'BILL_ID': billId,
        'CUSTOMER_ID': customerData.customerId,
        'BUILDING_NAME': customerData.buildingName,
        'SECTION': customerData.section ?? "",
        'CUSTOMER_CATEGORY': customerData.classification,
        'DELIVERY_DAY': customerData.serviceDay,
        'FLOOR': customerData.floor,
        'NAME': customerData.customerName,
        'PHONE': customerData.customerPhone,
        'REGION': customerData.region,
        'ROOM_NUMBER': customerData.roomNumber,
        'ROUTE': customerData.route,
        'CANCELLATION_TYPE': "Cancelled",
        'RESPONSE_STATUS': "PENDING",
        'REASON': reason,
        'ADDED_BY_NAME': customerData.customerName,
        'ADDED_BY_ID': customerData.customerId,
        'ADDED_BY_PHONE': customerData.customerPhone,
        'ADDED_BY_DESIGNATION': "CUSTOMER",
        'CANCELLED_BY_DESIGNATION': "CUSTOMER",
        'CANCELLED_BY_NAME': customerData.customerName,
        'CANCELLED_BY_ID': customerData.customerId,
        'PHONE_ORDER_STATUS': "CANCELLED",
        'SEARCHABLE_FIELD': [
          customerData.customerName.toLowerCase(),
          customerData.customerPhone,
          customerData.customerId.toLowerCase(),
        ],
        'DATE': DateFormat('yyyy-MM-dd').format(selectedDate),
        'TIME': DateFormat('HH:mm:ss').format(DateTime.now()),
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "CANCELLED_ORDER",
        "CANCELLED_USER_TYPE": "Customer",
      };

      await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("STOCK_TRANSFER")
          .doc(billId)
          .set(cancelMap);

      await db.collection("BILLS").doc(billId).set(cancelMap);
      await db.collection("CANCELLED_ORDERS").doc(billId).set(cancelMap);

      final cancelledDsrMap = {
        'CANCELLED_DATE': FieldValue.serverTimestamp(),
        'REGION': customerData.region,
        'ROUTE': customerData.route,
        'CUSTOMER_CODE': customerData.customerCode,
        'CUSTOMER_ID': customerData.customerId,
        'CUSTOMER_NAME': customerData.customerName,
        'CUSTOMER_PHONE': customerData.customerPhone,
        'LOCATION': customerData.location,
        'BUILDING_NAME': customerData.buildingName,
        'BUILDING_NUMBER': customerData.buildingNumber,
        'ROOM': customerData.roomNumber,
        'SERVICE_DAY': customerData.serviceDay,
        'CANCELLED_REASON': reason,
        'CANCELLED_TYPE': "Customer Cancelled",
        'CANCELLED_STAFF': "Customer",
        'CANCELLED_STAFF_TYPE': "Customer",
        'CUSTOMER_CATEGORY': customerData.classification,
      };

      await db.collection("CANCELLED_DSR").doc(billId).set(cancelledDsrMap);

      await db
          .collection("CUSTOMER_LOGS")
          .doc(DateTime.now().microsecondsSinceEpoch.toString())
          .set(cancelMapForCustomerCare, SetOptions(merge: true));

      if (customerData.lastServiceDate != null) {
        if (isCustomerInactive(customerData.lastServiceDate!)) {
          await db.collection("CUSTOMERS").doc(customerData.customerId).set(
              {"CUSTOMER_STATUS": "INACTIVE", "INACTIVE_DATE": DateTime.now()},
              SetOptions(merge: true));
        }
      }

      await db
          .collection("CUSTOMERS")
          .doc(customerData.customerId)
          .collection("DSR_REMARKS")
          .doc(DateTime.now().microsecondsSinceEpoch.toString())
          .set({
        "REMARKS": reason,
        "CANCELLED_USER_TYPE": "Customer",
        "CANCELLED_USER": customerData.customerName,
        "CANCELLED_USER_PHONE": customerData.customerPhone,
        "CANCELLED_USER_DESIGNATION": "CUSTOMER",
        "CANCELLED_DATE": DateTime.now(),
        "CANCELLED_DATE_MILLIS": DateTime.now().microsecondsSinceEpoch,
      }, SetOptions(merge: true));

      isDeliveryAdded = false;
      notifyListeners();
      showSuccessSnackbar(context, "Delivery cancelled successfully");
      Navigator.pop(context);
    } catch (e, stackTrace) {
      debugPrint("Error cancelling delivery: $e");
      debugPrint("Stack trace: $stackTrace");
      isDeliveryAdded = false;
      notifyListeners();
      showSnackbar(context, "Failed to cancel delivery: $e");
    }
  }

  Future<({bool hasCancelled, String reason})>
      hasCancelledTodaysDelivery() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String customerId = prefs.getString('customerId') ?? '';

      if (customerId.isEmpty) return (hasCancelled: false, reason: '');

      final DateTime now = DateTime.now();
      final DateTime startOfDay =
          DateTime(now.year, now.month, now.day, 0, 0, 0);
      final DateTime endOfDay =
          DateTime(now.year, now.month, now.day, 23, 59, 59);

      final querySnapshot = await db
          .collection("CANCELLED_ORDERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final String reason = querySnapshot.docs.first.data()['REASON'] ?? '';
        return (hasCancelled: true, reason: reason);
      }

      return (hasCancelled: false, reason: '');
    } catch (e) {
      debugPrint("Error checking today's cancellation: $e");
      return (hasCancelled: false, reason: '');
    }
  }

  List<CancelledOrderModel> customerCancellationsList = [];

  bool isLoadingCancellations = false;

  Future<void> fetchCustomerCancellations(String customerId) async {
    isLoadingCancellations = true;
    notifyListeners();
    try {
      final querySnapshot = await db
          .collection("CUSTOMER_LOGS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      customerCancellationsList = querySnapshot.docs
          .map((doc) => CancelledOrderModel.fromMap(doc.data()))
          .toList();
      customerCancellationsList.sort((a, b) {
        return b.cancelledDate.compareTo(a.cancelledDate);
      });
    } catch (e) {
      debugPrint("Error fetching cancellations: $e");
    } finally {
      isLoadingCancellations = false;
      notifyListeners();
    }
  }


  DateTime? nextDate;
  String nextDateString = "-";
  void calculateNextDay({required String days}) {
    List<String> dayList = days.split(',').map((e) => e.trim()).toList();
    // Week order
    List<String> weekDays = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday"
    ];

    DateTime today = DateTime.now();

    int todayIndex = weekDays.indexOf(DateFormat('EEEE').format(today));

    int nearestDiff = 7;
    String nextDay = "";

    for (String day in dayList) {
      int dayIndex = weekDays.indexOf(day);

      int diff = (dayIndex - todayIndex + 7) % 7;

      // Skip today
      if (diff == 0) {
        diff = 7;
      }

      if (diff <= nearestDiff) {
        nearestDiff = diff;
        nextDay = day;
        nextDate = today.add(Duration(days: diff));
      }
    }
    print("Next Day : $nextDay");
    if (nextDate != null) {
      nextDateString = DateFormat('dd/MM/yyyy').format(nextDate!);
    }
  }

  Stream<int> getUnreadNotificationsCountForCustomer(
    String currentUserId,
  ) async* {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String regionId = prefs.getString('regionId') ?? '';
    final String routeNo = prefs.getString('routeNo') ?? '';
    yield* db
        .collection("NOTIFICATIONS")
        .where("NOTIFICATION_JOB_ROLE", arrayContains: "Customer")
        .snapshots()
        .map((snapshot) {
      int count = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

        final List<String> regions =
            List<String>.from(data["NOTIFICATION_REGION_ID"] ?? []);
        final List<String> routes =
            List<String>.from(data["NOTIFICATION_ROUTES"] ?? []);

        if (!regions.contains(regionId)) continue;
        if (!routes.contains(routeNo)) continue;

        List<String> viewedBy = [];
        if (data["VIEWED_BY"] is List) {
          viewedBy = List<String>.from(data["VIEWED_BY"]);
        } else if (data["VIEWED_BY"] != null) {
          viewedBy = [data["VIEWED_BY"].toString()];
        }

        if (!viewedBy.contains(currentUserId)) {
          count++;
        }
      }

      return count;
    });
  }

  Future<void> markNotificationsAsViewedForCustomer(String userId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String regionId = prefs.getString('regionId') ?? '';
    final String routeNo = prefs.getString('routeNo') ?? '';

    final snapshot = await db
        .collection("NOTIFICATIONS")
        .where("NOTIFICATION_JOB_ROLE", arrayContains: "Customer")
        .get();

    WriteBatch batch = FirebaseFirestore.instance.batch();
    for (var doc in snapshot.docs) {
      final data = doc.data();
      final List<String> regions =
          List<String>.from(data["NOTIFICATION_REGION_ID"] ?? []);
      final List<String> routes =
          List<String>.from(data["NOTIFICATION_ROUTES"] ?? []);

      if (!regions.contains(regionId)) continue;
      if (!routes.contains(routeNo)) continue;

      List<dynamic> viewedBy = data["VIEWED_BY"] ?? [];
      if (!viewedBy.contains(userId)) {
        batch.update(doc.reference, {
          "VIEWED_BY": FieldValue.arrayUnion([userId])
        });
      }
    }
    await batch.commit();
  }

  List<NotificationModelForSe> notificationsList = [];
  bool isLoadingNotification = false;

  void loadingNotification(bool value) {
    isLoadingNotification = value;
    notifyListeners();
  }

  Future<void> fetchNotificationForCustomer() async {
    loadingNotification(true);
    notificationsList.clear();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String regionId = prefs.getString('regionId') ?? '';
    final String routeNo = prefs.getString('routeNo') ?? '';
    try {
      final snapshot = await db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_JOB_ROLE", arrayContains: "Customer")
          .orderBy("NOTIFICATION_ADDED_TIME", descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final map = doc.data();

          final List<String> regionIds =
              List<String>.from(map["NOTIFICATION_REGION_ID"] ?? []);
          final List<String> routes =
              List<String>.from(map["NOTIFICATION_ROUTES"] ?? []);

          if (!regionIds.contains(regionId)) continue;
          if (!routes.contains(routeNo)) continue;

          final List<String> regions =
              List<String>.from(map["NOTIFICATION_REGION"] ?? []);
          final List<String> viewedBy =
              List<String>.from(map["VIEWED_BY"] ?? []);

          final Timestamp? timestamp = map['NOTIFICATION_ADDED_TIME'];
          final DateTime addedDate = timestamp?.toDate() ?? DateTime.now();

          notificationsList.add(NotificationModelForSe(
            doc.id,
            map["NOTIFICATION_TITLE"] ?? "",
            map["NOTIFICATION_DESCRIPTION"] ?? "",
            regions,
            regionIds,
            routes,
            viewedBy,
            map["NOTIFICATION_ADDED_BY"] ?? "",
            addedDate,
          ));
        }
      }
    } catch (e) {
      print("Error fetching notifications for customer: $e");
    }

    loadingNotification(false);
  }
}
