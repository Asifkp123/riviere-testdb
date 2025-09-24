import 'dart:core';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

import '../../../Models/productModel.dart';
import '../../../Providers/MainProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';

class Servicerequestcontrollers extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRootReference = FirebaseDatabase.instance.ref();
  final ImagePicker picker = ImagePicker(); // Initialize ImagePicker
  String _selectedCategory = "Pending";

  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> imageFromGallery(String from, String id,
      BuildContext context) async {
    try {
      final pickedFile = await picker.pickImage(
          source: ImageSource.gallery, imageQuality: 15);
      if (pickedFile != null) {
        setServiceRequestPhotoFile(
            File(pickedFile.path)); // Set local file and notify UI
      }
    } catch (e) {
      print('Error picking image from gallery: $e');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to pick image from gallery"),
        duration: Duration(milliseconds: 2000),
      ));
    }
  }

  Future<void> imageFromCamera(String from, String id,
      BuildContext context) async {
    try {
      final pickedFile = await picker.pickImage(
          source: ImageSource.camera, imageQuality: 15);
      if (pickedFile != null) {
        setServiceRequestPhotoFile(
            File(pickedFile.path)); // Set local file and notify UI
      }
    } catch (e) {
      print('Error picking image from camera: $e');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to pick image from camera"),
        duration: Duration(milliseconds: 2000),
      ));
    }
  }

  Future<void> retrieveLostData() async {
    final LostDataResponse response = await picker.retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      setServiceRequestPhotoFile(
          File(response.file!.path)); // Set retrieved file
    }
  }

  final TextEditingController complaintTitleController = TextEditingController();
  final TextEditingController complaintDetailsController = TextEditingController();
  final TextEditingController photoUrlController = TextEditingController();
  File? _serviceRequestPhotoFile;
  String serviceRequestPhotoNetwork = '';
  bool _isLoading = false;
  bool _isUploading = false;
  bool _isPhotoUploading = false;
  bool _isSubmittingRequest = false;
  final TextEditingController remarkController = TextEditingController();

  bool get isPhotoUploading => _isPhotoUploading;

  bool get isSubmittingRequest => _isSubmittingRequest;

  void setPhotoUploading(bool value) {
    _isPhotoUploading = value;
    notifyListeners();
  }

  void setSubmittingRequest(bool value) {
    _isSubmittingRequest = value;
    notifyListeners();
  }

  File? get serviceRequestPhotoFile => _serviceRequestPhotoFile;

  bool get isLoading => _isLoading;

  bool get isUploading => _isUploading;

  void setServiceRequestPhotoFile(File? file) {
    _serviceRequestPhotoFile = file;
    notifyListeners(); // Ensure UI updates when image is picked
  }

  void setServiceRequestLoad(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setUploading(bool value) {
    _isUploading = value;
    notifyListeners();
  }

  Future<void> uploadServiceRequestPhoto(File file) async {
    try {
      setUploading(true);
      final storageRef = firebase_storage.FirebaseStorage.instance
          .ref()
          .child('service_requests')
          .child('${DateTime
          .now()
          .millisecondsSinceEpoch}.jpg');
      await storageRef.putFile(file);
      final photoUrl = await storageRef.getDownloadURL();
      photoUrlController.text = photoUrl;
    } catch (e) {
      print('Error uploading photo: $e');
      photoUrlController.text = '';
    } finally {
      setUploading(false);
    }
  }
  Future<Blob?> uploadServiceRequestPhotoAsBlob(File file) async {
    try {
      setUploading(true);

      // Convert file to bytes
      Uint8List bytes = await file.readAsBytes();

      // Create Firestore Blob
      Blob photoBlob = Blob(bytes);

      return photoBlob;
    } catch (e) {
      print('Error converting photo to blob: $e');
      return null;
    } finally {
      setUploading(false);
    }
  }

  Future<void> addServiceRequestSalesman(BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      String customerRoute, String salesmanName,String key) async {
    print("Service request started");
    final db = FirebaseFirestore.instance;

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text(
            "Please provide both title and details for your complaint"),
        duration: Duration(seconds: 3),
      ));
      return;
    }


    // Fetch customer data (assuming pro is a provider or global variable)
    DocumentSnapshot customerDoc;
    try {
      customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();
      if (!customerDoc.exists) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Customer not found"),
          duration: Duration(seconds: 3),
        ));
        return;
      }
    } catch (e) {
      print("Error fetching customer: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to fetch customer data"),
        duration: Duration(seconds: 3),
      ));
      return;
    }

    Map<String, dynamic> customerData = customerDoc.data() as Map<
        String,
        dynamic>;

    setServiceRequestLoad(true);
    Map<String, dynamic> blobMap = {};
    try {
      String serviceRequestId = key; // Firestore auto-ID
      Blob? serviceProductImage;
      // Upload photo if it exists and URL is empty
      if (_serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        try {
          await uploadServiceRequestPhoto(_serviceRequestPhotoFile!);
        final  blobImage = await uploadServiceRequestPhotoAsBlob(_serviceRequestPhotoFile!);
          if (blobImage != null) {
            serviceProductImage = blobImage;
          }

          photoUrl = photoUrlController.text.trim();
        } catch (e) {
          print("Error uploading photo: $e");
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Failed to upload photo"),
            duration: Duration(seconds: 3),
          ));
          setServiceRequestLoad(false);
          return;
        }
      }

      Map<String, dynamic> serviceRequestMap = {
        "image": serviceProductImage,
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        "REQUEST_STATUS": "PENDING", // Standardized casing
        "CREATED_DATE": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime
            .now()
            .millisecondsSinceEpoch,
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "SERVICE_PHOTO": photoUrl,
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": customerPhone,
        "CUSTOMER_TYPE": customerType,
        "ROUTE": customerRoute,
        "ROUTE_NUMBER": customerRoute,
        "ROOM_NUMBER": customerData['ROOM_NUMBER'] ?? '',
        "FLOOR": customerData['FLOOR'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
        "ADDED_ADMIN_TYPE": 'SALESMAN',
        "ADDED_ADMIN_NAME": salesmanName,

      };

      await db
          .collection("SERVICE_REQUEST")
          .doc(key)
          .set({ ...serviceRequestMap, ...blobMap,}, SetOptions(merge: true));

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUEST": FieldValue.arrayUnion([serviceRequestId])
      });


      final serviceRequest = ServiceRequestSalesMan(
        serviceRequestId: key,
        customerId: customerId,
        requestStatus: "PENDING",
        createdDate: Timestamp.now(),
        pickedupDate: Timestamp.now(),
        serviceDate: Timestamp.now(),
        returnDate: Timestamp.now(),
        inProgressDate: Timestamp.now(),
        completedDate: Timestamp.now(),
        approvalAwaitDate: Timestamp.now(),
        postponedDate: Timestamp.now(),
        serviceDateTime: Timestamp.now(),
        servicePendingDate: Timestamp.now(),
        createdDateMillis: DateTime.now().millisecondsSinceEpoch,
        complaintTitle: complaintTitle,
        complaintDetails: complaintDetails,
        servicePhoto: photoUrl,
        customerName: customerName,
        customerPhone: customerPhone,
        customerType: customerType,
        buildingname: customerData['BUILDING_NAME'] ?? '',
        buildingno: customerData['ROOM_NUMBER'] ?? '',
        routeno: customerRoute,
        floorno: customerData['FLOOR'] ?? '',
        addedByName: salesmanName,
        roomNo: customerData['ROOM_NUMBER'] ?? '',
        whatsappnum: customerData['WHATSAPP_NUMBER'] ?? '',
        email: customerData['EMAIL'] ?? '',
        location: customerData['LOCATION'] ?? '',
        street: customerData['STREET_NAME'] ?? '',
        mainroad: customerData['MAIN_ROAD'] ?? '',
        salesmanName: salesmanName,
        salesexeutiveName: '', // you can fill if needed
        region: customerData['REGION'] ?? '',
        customerPrice: 0,
        deliveryDay: '',
        charges: [],
        fiveGallonBottle: null,
        products: null,
        customerPhoneNumbers: null,
        serviceProductImage: serviceProductImage!.bytes,
      );
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.green,
        content: Text("Service request submitted successfully!"),
        duration: Duration(seconds: 3),
      ));

      final prefs = await SharedPreferences.getInstance();
      final userName = prefs.getString('userName') ?? "Unknown";
      final userId = prefs.getString('userId') ?? "Unknown";
      final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
      final region = prefs.getString('region') ?? "Unknown";
      final regionId = prefs.getString('regionId') ?? "Unknown";


      print("sadkjanskdjnaklsd");

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                ServiceScreenForPhoneOrders(addedByPhone: userPhone,addedById: userId,addedByName: userName,request:serviceRequest, region: region, regionId: regionId ,)),
      );
      // Clear form fields

      notifyListeners();
      setSubmittingRequest(false);
      // Navigator.pop(context);
      // Pop dialog on success

    } catch (e, stackTrace) {
      print("Error submitting service request: $e");
      print("Stack trace: $stackTrace");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to submit service request: ${e.toString()}"),
        duration: const Duration(seconds: 3),
      ));
    } finally {
      complaintTitleController.clear();
      complaintDetailsController.clear();
      photoUrlController.clear();
      _serviceRequestPhotoFile = null;
      serviceRequestPhotoNetwork = "";
      setServiceRequestLoad(false);
      setSubmittingRequest(false);
      // Navigator.pop(context);
    }
  }

  List<ServiceRequestSalesMan> _pendingserviceRequests = [];
  List<ServiceRequestSalesMan> _approvedserviceRequests = [];
  List<ServiceRequestSalesMan> _approvalwaitingserviceRequests = [];
  List<ServiceRequestSalesMan> _pickedupserviceRequests = [];
  List<ServiceRequestSalesMan> _pickedupfacilityserviceRequests = [];
  List<ServiceRequestSalesMan> _servicePendingRequests = [];
  List<ServiceRequestSalesMan> _servicefacilityPendingRequests = [];
  List<ServiceRequestSalesMan> _inprogressserviceRequests = [];
  List<ServiceRequestSalesMan> _inprogressfacilityserviceRequests = [];
  List<ServiceRequestSalesMan> _postponedserviceRequests = [];
  List<ServiceRequestSalesMan> _postponedfacilityserviceRequests = [];
  List<ServiceRequestSalesMan> _serviceRequests = [];
  List<ServiceRequestSalesMan> _servicefacilityRequests = [];
  List<ServiceRequestSalesMan> _returnedRequests = [];
  List<ServiceRequestSalesMan> _returnedfacilityRequests = [];
  List<ServiceRequestSalesMan> _completedRequests = [];
  List<ServiceRequestSalesMan> _completedfacilityRequests = [];
  List<ServiceRequestSalesMan> _allserviceRequests = [];
  List<ServiceRequestSalesMan> _allFacilityserviceRequests = [];

  List<ServiceRequestSalesMan> allServiceRequests = [];
  String? _error;

  ///counts
  int _pendingServiceRequestsCount = 0;
  int _pickedupserviceRequestsCount = 0;
  int _servicePendingRequestsCount = 0;
  int _inprogressserviceRequestsCount = 0;
  int _postponedserviceRequestsCount = 0;
  int _serviceRequestsCount = 0;
  int _returnedRequestsCount = 0;
  int _completedRequestsCount = 0;
  int _awaitingCustomerApprovalCount = 0;
  int _pendingServiceRequestsFacilityCount = 0;
  int _pickedupserviceRequestsFacilityCount = 0;
  int _servicePendingRequestsFacilityCount = 0;
  int _inprogressserviceRequestsFacilityCount = 0;
  int _postponedserviceRequestsFacilityCount = 0;
  int _serviceRequestsFacilityCount = 0;
  int _returnedRequestsFacilityCount = 0;
  int _completedRequestsFacilityCount = 0;


  int get pendingServiceRequestsCount => _pendingServiceRequestsCount;

  int get pendingServiceRequestsFacilityCount =>
      _pendingServiceRequestsFacilityCount;

  int get pickedupserviceRequestsCount => _pickedupserviceRequestsCount;
  int get awaitingCustomerApprovalCount => _awaitingCustomerApprovalCount;
  int get pickedupserviceRequestsFacilityCount =>
      _pickedupserviceRequestsFacilityCount;

  int get servicePendingRequestsCount => _servicePendingRequestsCount;

  int get servicePendingRequestsFacilityCount =>
      _servicePendingRequestsFacilityCount;

  int get inprogressserviceRequestsCount => _inprogressserviceRequestsCount;

  int get inprogressserviceRequestsFacilityCount =>
      _inprogressserviceRequestsFacilityCount;

  int get postponedserviceRequestsCount => _postponedserviceRequestsCount;

  int get postponedserviceRequestsFacilityCount =>
      _postponedserviceRequestsFacilityCount;

  int get serviceRequestsCount => _serviceRequestsCount;

  int get serviceRequestsFacilityCount => _serviceRequestsFacilityCount;

  int get returnedRequestsCount => _returnedRequestsCount;

  int get returnedRequestsFacilityCount => _returnedRequestsFacilityCount;

  int get completedRequestsCount => _completedRequestsCount;

  int get completedRequestsFacilityCount => _completedRequestsFacilityCount;

  int get totalRequestsCount =>
      _pendingServiceRequestsCount +
          _pickedupserviceRequestsCount +
          _servicePendingRequestsCount +
          _inprogressserviceRequestsCount +
          _postponedserviceRequestsCount +
          _serviceRequestsCount +
          _returnedRequestsCount + _completedRequestsCount+_awaitingCustomerApprovalCount;


  int get totalFacilityCount =>
      _pendingServiceRequestsFacilityCount +
          _pickedupserviceRequestsFacilityCount +
          _servicePendingRequestsFacilityCount +
          _inprogressserviceRequestsFacilityCount +
          _postponedserviceRequestsFacilityCount +
          _serviceRequestsFacilityCount +
          _returnedRequestsFacilityCount + _completedRequestsFacilityCount;


  List<ServiceRequestSalesMan> get pendingserviceRequests =>
      _pendingserviceRequests;

  List<ServiceRequestSalesMan> get approvedserviceRequests =>
      _approvedserviceRequests;
  List<ServiceRequestSalesMan> get approvalwaitingserviceRequests =>
      _approvalwaitingserviceRequests;

  List<ServiceRequestSalesMan> get pickedupserviceRequests =>
      _pickedupserviceRequests;

  List<ServiceRequestSalesMan> get servicePendingRequests =>
      _servicePendingRequests;

  List<ServiceRequestSalesMan> get inprogressserviceRequests =>
      _inprogressserviceRequests;

  List<ServiceRequestSalesMan> get postponedserviceRequests =>
      _postponedserviceRequests;

  List<ServiceRequestSalesMan> get serviceRequests =>
      _serviceRequests;

  List<ServiceRequestSalesMan> get returnedRequests =>
      _returnedRequests;

  List<ServiceRequestSalesMan> get allserviceRequests =>
      _allserviceRequests;

  List<ServiceRequestSalesMan> get allFacilityserviceRequests =>
      _allFacilityserviceRequests;

  List<ServiceRequestSalesMan> get servicefacilityPendingRequests =>
      _servicefacilityPendingRequests;

  List<ServiceRequestSalesMan> get pickedupfacilityserviceRequests =>
      _pickedupfacilityserviceRequests;

  List<ServiceRequestSalesMan> get inprogressfacilityserviceRequests =>
      _inprogressfacilityserviceRequests;

  List<ServiceRequestSalesMan> get postponedfacilityserviceRequests =>
      _postponedfacilityserviceRequests;

  List<ServiceRequestSalesMan> get servicefacilityRequests =>
      _servicefacilityRequests;

  List<ServiceRequestSalesMan> get returnedfacilityRequests =>
      _returnedfacilityRequests;

  List<ServiceRequestSalesMan> get completedfacilityRequests =>
      _completedfacilityRequests;
  List<ServiceRequestSalesMan> _filteredAllSaleServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredAllFacilityServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredPendingServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredPickedUpServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredPickedUpFacilityServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredServicePendingRequests = [];
  List<ServiceRequestSalesMan> _filteredServiceFacilityPendingRequests = [];
  List<ServiceRequestSalesMan> _filteredInProgressServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredInProgressFacilityServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredPostponedServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredPostponedFacilityServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredServiceFacilityRequests = [];
  List<ServiceRequestSalesMan> _filteredReturnedRequests = [];
  List<ServiceRequestSalesMan> _filteredReturnedFacilityRequests = [];
  List<ServiceRequestSalesMan> _filteredApprovedServiceRequests = [];
  List<ServiceRequestSalesMan> _filteredCompletedFacilityRequests = [];
  List<ServiceRequestSalesMan> _filteredapprovalwaitingServiceRequests = [];

  String get searchQuery => _searchQuery;

  // Getter for filtered lists (example for one category, add for others as needed)
  List<ServiceRequestSalesMan> get filteredAllSalesServiceRequests =>
      _filteredAllSaleServiceRequests;

  List<ServiceRequestSalesMan> get filteredAllFacilityServiceRequests =>
      _filteredAllFacilityServiceRequests;

  List<ServiceRequestSalesMan> get filteredPendingServiceRequests =>
      _filteredPendingServiceRequests;

  List<ServiceRequestSalesMan> get filteredPickedUpServiceRequests =>
      _filteredPickedUpServiceRequests;

  List<ServiceRequestSalesMan> get filteredPickedUpFacilityServiceRequests =>
      _filteredPickedUpFacilityServiceRequests;

  List<ServiceRequestSalesMan> get filteredServicePendingRequests =>
      _filteredServicePendingRequests;

  List<ServiceRequestSalesMan> get filteredServiceFacilityPendingRequests =>
      _filteredServiceFacilityPendingRequests;

  List<ServiceRequestSalesMan> get filteredInProgressServiceRequests =>
      _filteredInProgressServiceRequests;

  List<ServiceRequestSalesMan> get filteredInProgressFacilityServiceRequests =>
      _filteredInProgressFacilityServiceRequests;

  List<ServiceRequestSalesMan> get filteredPostponedServiceRequests =>
      _filteredPostponedServiceRequests;

  List<ServiceRequestSalesMan> get filteredPostponedFacilityServiceRequests =>
      _filteredPostponedFacilityServiceRequests;

  List<ServiceRequestSalesMan> get filteredServiceRequests =>
      _filteredServiceRequests;

  List<ServiceRequestSalesMan> get filteredServiceFacilityRequests =>
      _filteredServiceFacilityRequests;

  List<ServiceRequestSalesMan> get filteredReturnedRequests =>
      _filteredReturnedRequests;

  List<ServiceRequestSalesMan> get filteredReturnedFacilityRequests =>
      _filteredReturnedFacilityRequests;

  List<ServiceRequestSalesMan> get filteredApprovedServiceRequests =>
      _filteredApprovedServiceRequests;

  List<ServiceRequestSalesMan> get filteredCompletedFacilityRequests =>
      _filteredCompletedFacilityRequests;

  List<ServiceRequestSalesMan> get filteredapprovalwaitingServiceRequests =>
      _filteredapprovalwaitingServiceRequests;

  String _searchQuery = '';

  String? get error => _error;
  List<Map<String, dynamic>> _salesProducts = []; // To store Sales products
  List<Map<String, dynamic>> _facilityProducts = [
  ]; // To store Facility products
  List<Map<String, dynamic>> get salesProducts => _salesProducts;

  List<Map<String, dynamic>> get facilityProducts => _facilityProducts;
  int combinedTotalCount = 0;
  int pendingTotalCount = 0;
  int combinedcompletedCount = 0;

  Future<void> fetchServiceRequestCount(String serviceTechRoute, String region,
      {String statusFilter = 'ALL'}) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Initialize counts
      combinedcompletedCount = 0;
      pendingTotalCount = 0;
      combinedTotalCount = 0;

      // Base query for service requests by salesman route
      var query = FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: serviceTechRoute);

      // Apply status filter if not 'ALL'
      if (statusFilter != 'ALL') {
        query = query.where('REQUEST_STATUS', isEqualTo: statusFilter);
      }

      // Fetch data from Firestore
      final snap = await query.get();

      // Process requests
      final allRequests = snap.docs
          .map((d) => ServiceRequestSalesMan.fromFirestore(d.data()))
          .toList();

      // Counters for individual statuses
      int servicedCount = 0;
      int returnedCount = 0;
      int completedCount = 0;
      int servicePendingCount = 0;
      int inProgressCount = 0;
      int postponedCount = 0;

      // Process each request
      for (var r in allRequests) {
        // Count statuses for completed and pending totals
        switch (r.requestStatus?.toUpperCase()) {
          case 'SERVICED':
            servicedCount++;
            break;
          case 'RETURNED FROM STORE':
            returnedCount++;
            break;
          case 'COMPLETED':
            completedCount++;
            break;
          case 'SERVICE_PENDING':
            servicePendingCount++;
            break;
          case 'IN_PROGRESS':
            inProgressCount++;
            break;
          case 'POSTPONED':
            postponedCount++;
            break;
          default:
            break;
        }
      }

      // Calculate total counts
      combinedTotalCount = combinedcompletedCount + pendingTotalCount;
      combinedcompletedCount = servicedCount + returnedCount + completedCount;
      pendingTotalCount =
          servicePendingCount + inProgressCount + postponedCount;

      // Log counts for debugging
      debugPrint(
          'Service request counts for route=$serviceTechRoute, region=$region, status=$statusFilter:');
      debugPrint('Total Requests: $combinedTotalCount');
      debugPrint(
          'Completed (Serviced: $servicedCount, Returned: $returnedCount, Completed: $completedCount): $combinedcompletedCount');
      debugPrint(
          'Pending (Service Pending: $servicePendingCount, In Progress: $inProgressCount, Postponed: $postponedCount): $pendingTotalCount');
    } catch (e) {
      debugPrint('Error fetching service request counts: $e');
      // Handle error (e.g., set error state, notify UI)
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<String> allRoutes = ["All"];
  List<String> routeNumbers = ["All"];
  List<String> routeNumber = ["Select Route"];

  Future<void> getRouteNumbers(String region) async {
    print(region + "ddddddddddd");
    if (region
        .trim()
        .isEmpty) {
      debugPrint("⚠️ Skipping route fetch: empty region");
      return;
    }

    final snapshot = await db
        .collection('ROUTES')
        .where('REGION_NAME', isEqualTo: region.trim())
        .get();

    final routes = <String>{};
    for (final doc in snapshot.docs) {
      final no = doc.data()['ROUTE_NO'];
      if (no != null) routes.add(no.toString());
    }

    routeNumbers
      ..clear()
      ..addAll(['All', ...routes.toList()
        ..sort()
      ]);

    debugPrint('✅ routeNumbers = $routeNumbers');
    notifyListeners();
  }


  Future<void> pickUpServiceRequest(String requestId,String serialNumber) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'PICKED_UP',
      'SERIAL_NUMBER': serialNumber,
      'PICKED_UP_TIMESTAMP': FieldValue.serverTimestamp(), // optional
    });

final querySnapShot=await db.collection("SERIAL_NUMBER").where("SERIAL_NUMBER",isEqualTo:serialNumber).get();
if(querySnapShot.docs.isNotEmpty){
  db.collection("SERIAL_NUMBER").doc(querySnapShot.docs.first.id).set({"STATUS": "PICKED_UP",'PICKED_UP_TIMESTAMP': FieldValue.serverTimestamp()},SetOptions(merge: true));
}

    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
  }
  addExtraAgreementFromServiceRequest(
      BuildContext context,
      String customerId,String userID,String userName,String  userPhone,String serviceRequestId
      ) async {
    // Fetch customer details from CUSTOMERS collection
    DocumentSnapshot customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();

    if (!customerDoc.exists) {
      print("Customer with ID $customerId not found.");
      return; // Exit if customer does not exist
    }

    // Extract customer data
    Map<String, dynamic> customerData = customerDoc.data() as Map<String, dynamic>;

    // Create a new map for SERVICE_AGREEMENTS
    Map<String, dynamic> serviceAgreementMap = {};

    // Add new location to SERVICE_AGREEMENTS


    serviceAgreementMap["CUSTOMER_STATUS"] = "ACTIVE";
    serviceAgreementMap["CUSTOMER_ID"] = customerId;
    serviceAgreementMap["ADDED_DATE"] = DateTime.now();
    serviceAgreementMap["ADDED_BY_ID"] = userID; // Not shown in referrals
    serviceAgreementMap["ADDED_BY_NAME"] = userName;
    serviceAgreementMap["ADDED_BY_PHONE"] = userPhone;
    serviceAgreementMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
    serviceAgreementMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
    serviceAgreementMap["CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE"] = customerData["CUSTOMER_PHONE"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE_NUMBERS"] = customerData["CUSTOMER_PHONE_NUMBERS"] ?? '';
    serviceAgreementMap["EMAIL_ID"] = customerData["EMAIL_ID"] ?? '';
    serviceAgreementMap["BACHELOR"] = customerData["BACHELOR"] ?? '';
    serviceAgreementMap["WHATSAPP_NUMBER"] = customerData["WHATSAPP_NUMBER"] ?? '';
    serviceAgreementMap["REGION"] = customerData["REGION"] ?? '';
    serviceAgreementMap["REGION_ID"] = customerData["REGION_ID"] ?? '';
    serviceAgreementMap["ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? '';
    serviceAgreementMap["STREET_NAME"] = customerData["STREET_NAME"] ?? '';
    serviceAgreementMap["MAIN_ROAD"] = customerData["MAIN_ROAD"] ?? '';
    serviceAgreementMap["LAND_MARK"] = customerData["LAND_MARK"] ?? '';
    serviceAgreementMap["BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? '';
    serviceAgreementMap["BUILDING_NUMBER"] = customerData["BUILDING_NUMBER"] ?? '';
    serviceAgreementMap["BUILDING_ID"] = customerData["BUILDING_ID"] ?? '';
    serviceAgreementMap["SECTION"] = customerData["SECTION"] ?? '';
    serviceAgreementMap["REQUIRED_BOTTLES"] = customerData["REQUIRED_BOTTLES"] ??'';
    serviceAgreementMap["FLOOR"] = customerData["FLOOR"] ?? '';
    serviceAgreementMap["ROOM_NUMBER"] = customerData["ROOM_NUMBER"] ?? '';
    serviceAgreementMap["REMARKS"] = customerData["REMARKS"] ?? '';
    serviceAgreementMap["DELIVERY_DAY"] = customerData["DELIVERY_DAY"] ?? '';
    serviceAgreementMap["LOCATION"] = customerData["LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_PRICE"] = customerData["CUSTOMER_PRICE"] ?? '';
    serviceAgreementMap["LATITUDE"] = customerData["LATITUDE"] ?? '';
    serviceAgreementMap["LONGITUDE"] = customerData["LONGITUDE"] ?? '';
    serviceAgreementMap["BUILDING_LOCATION"] = customerData["BUILDING_LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_CATEGORY"] = customerData["CUSTOMER_CATEGORY"] ?? '';
    serviceAgreementMap["SERVICE_REQUESTID"] =serviceRequestId ;
    serviceAgreementMap["AGREEMENT_TYPE"] ='EXTRA' ;
    serviceAgreementMap["AGREEMENT_ID"] =('EX$customerId') ;
    if (customerData.containsKey("ORDERED_PRODUCTS")) {
      serviceAgreementMap["ORDERED_PRODUCTS"] = customerData["ORDERED_PRODUCTS"] ?? {};
    }
    if (customerData.containsKey("FIVE_GALLON_BOTTLE")) {
      serviceAgreementMap["FIVE_GALLON_BOTTLE"] = customerData["FIVE_GALLON_BOTTLE"] ?? {};
    }
    if (customerData.containsKey("PRODUCTS")) {
      serviceAgreementMap["PRODUCTS"] = customerData["PRODUCTS"] ?? {};
    }
    print('customerId is snackbar $customerId');
    await db.collection("SERVICE_AGREEMENTS").doc('EX$customerId').set(serviceAgreementMap, SetOptions(merge: true));

    notifyListeners();
  }
  addReturnAgreementFromServiceRequest(
      BuildContext context,
      String customerId,
      String userID,
      String userName,
      String userPhone,
      String serviceRequestId) async {
    // Validate customerId
    if (customerId == null || customerId.isEmpty) {
      print("Invalid customerId: $customerId");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text("Invalid customer ID. Please try again.")),
      // );
      return; // Exit if customerId is invalid
    }

    // Fetch customer details from CUSTOMERS collection
    DocumentSnapshot customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();

    if (!customerDoc.exists) {
      print("Customer with ID $customerId not found.");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Customer with ID $customerId not found.")),
      );
      return; // Exit if customer does not exist
    }

    // Extract customer data
    Map<String, dynamic> customerData = customerDoc.data() as Map<String, dynamic>;

    // Create a new map for SERVICE_AGREEMENTS
    Map<String, dynamic> serviceAgreementMap = {};

    // Add new location to SERVICE_AGREEMENTS
    serviceAgreementMap["CUSTOMER_STATUS"] = "ACTIVE";
    serviceAgreementMap["CUSTOMER_ID"] = customerId;
    serviceAgreementMap["ADDED_DATE"] = DateTime.now();
    serviceAgreementMap["ADDED_BY_ID"] = userID;
    serviceAgreementMap["ADDED_BY_NAME"] = userName;
    serviceAgreementMap["ADDED_BY_PHONE"] = userPhone;
    serviceAgreementMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
    serviceAgreementMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
    serviceAgreementMap["CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE"] = customerData["CUSTOMER_PHONE"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE_NUMBERS"] = customerData["CUSTOMER_PHONE_NUMBERS"] ?? '';
    serviceAgreementMap["EMAIL_ID"] = customerData["EMAIL_ID"] ?? '';
    serviceAgreementMap["BACHELOR"] = customerData["BACHELOR"] ?? '';
    serviceAgreementMap["WHATSAPP_NUMBER"] = customerData["WHATSAPP_NUMBER"] ?? '';
    serviceAgreementMap["REGION"] = customerData["REGION"] ?? '';
    serviceAgreementMap["REGION_ID"] = customerData["REGION_ID"] ?? '';
    serviceAgreementMap["ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? '';
    serviceAgreementMap["STREET_NAME"] = customerData["STREET_NAME"] ?? '';
    serviceAgreementMap["MAIN_ROAD"] = customerData["MAIN_ROAD"] ?? '';
    serviceAgreementMap["LAND_MARK"] = customerData["LAND_MARK"] ?? '';
    serviceAgreementMap["BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? '';
    serviceAgreementMap["BUILDING_NUMBER"] = customerData["BUILDING_NUMBER"] ?? '';
    serviceAgreementMap["BUILDING_ID"] = customerData["BUILDING_ID"] ?? '';
    serviceAgreementMap["SECTION"] = customerData["SECTION"] ?? '';
    serviceAgreementMap["REQUIRED_BOTTLES"] = customerData["REQUIRED_BOTTLES"] ?? '';
    serviceAgreementMap["FLOOR"] = customerData["FLOOR"] ?? '';
    serviceAgreementMap["ROOM_NUMBER"] = customerData["ROOM_NUMBER"] ?? '';
    serviceAgreementMap["REMARKS"] = customerData["REMARKS"] ?? '';
    serviceAgreementMap["DELIVERY_DAY"] = customerData["DELIVERY_DAY"] ?? '';
    serviceAgreementMap["LOCATION"] = customerData["LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_PRICE"] = customerData["CUSTOMER_PRICE"] ?? '';
    serviceAgreementMap["LATITUDE"] = customerData["LATITUDE"] ?? '';
    serviceAgreementMap["LONGITUDE"] = customerData["LONGITUDE"] ?? '';
    serviceAgreementMap["BUILDING_LOCATION"] = customerData["BUILDING_LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_CATEGORY"] = customerData["CUSTOMER_CATEGORY"] ?? '';
    serviceAgreementMap["SERVICE_REQUESTID"] = serviceRequestId;
    serviceAgreementMap["AGREEMENT_TYPE"] = 'RETURN';
    serviceAgreementMap["AGREEMENT_ID"] = 'Rt$customerId';

    if (customerData.containsKey("ORDERED_PRODUCTS")) {
      serviceAgreementMap["ORDERED_PRODUCTS"] = customerData["ORDERED_PRODUCTS"] ?? {};
    }
    if (customerData.containsKey("FIVE_GALLON_BOTTLE")) {
      serviceAgreementMap["FIVE_GALLON_BOTTLE"] = customerData["FIVE_GALLON_BOTTLE"] ?? {};
    }
    if (customerData.containsKey("PRODUCTS")) {
      serviceAgreementMap["PRODUCTS"] = customerData["PRODUCTS"] ?? {};
    }

    print('customerId is snackbar $customerId');
    try {
      await db.collection("SERVICE_AGREEMENTS").doc('Rt$customerId').set(serviceAgreementMap, SetOptions(merge: true));
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text("Return agreement added successfully for customer ID: $customerId")),
      // );
    } catch (e) {
      print("Error adding return agreement: $e");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text("Failed to add return agreement. Please try again.")),
      // );
    }


  }
  Future<void> standByServiceRequest(String requestId) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'STAND_BY',
      'STAND_BY_TIMESTAMP': FieldValue.serverTimestamp(), // optional
    });


    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
  }
  Future<void> returnedServiceRequest(String requestId) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURN_PRODUCT_STANDBY',
      'RETURN_PRODUCT_STANDBY_TIMESTAMP': FieldValue.serverTimestamp(), // optional
    });


    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
  }
  Future<void> pendingServicedRequest(String requestId) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'SERVICE_PENDING',


    });


    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
  }

  Future<void> inProgressRequest(String requestId, DateTime eta,) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'IN_PROGRESS',
      'INPROGRESS_TIME': FieldValue.serverTimestamp(),
      'ESTIMATED_SERVICE_TIME': Timestamp.fromDate(eta),
    });


    _servicePendingRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _servicePendingRequestsCount = _servicePendingRequests.length;

    notifyListeners();
  }
  Future<void> awaitApprovalRequest(String requestId) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'APPROVAL WAITING',
      'APPROVALREQUEST_TIME': FieldValue.serverTimestamp(),

    });


    _servicePendingRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _servicePendingRequestsCount = _servicePendingRequests.length;

    notifyListeners();
  }

  Future<void> postponedRequest(String requestId, DateTime eta,
      String reason) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'POSTPONED',
      'POSTPONED_REASON': reason,
      'POSTPONED_TIME': FieldValue.serverTimestamp(),
      'ESTIMATED_SERVICE_TIME': Timestamp.fromDate(eta),
    });


    _postponedserviceRequests.removeWhere((r) =>
    r.serviceRequestId == requestId);
    _postponedserviceRequestsCount = _postponedserviceRequests.length;

    notifyListeners();
  }

  Future<void> servicedRequest(String requestId, String reason) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'SERVICED',
      'REMARK': reason,
      'SERVICE_TIME': FieldValue.serverTimestamp(),


    });


    _serviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _serviceRequestsCount = _serviceRequests.length;

    notifyListeners();
  }

  Future<void> returnRequest(String requestId, DateTime eta,) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURNED FROM STORE',
      'ESTIMATED_RETURN_TIME': Timestamp.fromDate(eta),

    });


    _returnedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _returnedRequestsCount = _returnedRequests.length;

    notifyListeners();
  }

  Future<void> completedRequest(String requestId, DateTime eta,) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'COMPLETED',
      'COMPLETED_TIME': Timestamp.fromDate(eta),

    });


    _completedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _completedRequestsCount = _completedRequests.length;

    notifyListeners();
  }
  bool isAccessoryGeneratedServiceRequest = false;

  void notifyAgreementPdfServiceRequest(bool value) {
    isAccessoryGeneratedServiceRequest = value;
    notifyListeners();
  }
  void updateAgreementGeneratedStatusSR(List<ProductModel> accessoriesList) {
    bool hasSelectedAccessory = accessoriesList.any((product) => product.isSelected);
    notifyAgreementPdfServiceRequest(hasSelectedAccessory);
  }
  int _selectedIndexforinvoiceSR =
  1; // Initialize with -1 to indicate no selection

  int get selectedIndexforinvoiceSR => _selectedIndexforinvoiceSR;

  void updateIndexforinvoiceSR(int index) {
    _selectedIndexforinvoiceSR = index;
    notifyListeners();
  }
  bool _isGeneratePdf = false;

  bool get isGeneratePdf => _isGeneratePdf;
  void isLoadingPdf(bool val) {
    _isGeneratePdf = val;
    notifyListeners();
  }

  // Setter for search query
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    filterServiceRequests();
    notifyListeners();
  }

  void filterServiceRequests() {
    bool matchesSearchAndDate(ServiceRequestSalesMan request,
        String searchQuery) {
      final matchesSearch = searchQuery.isEmpty ||
          request.serviceRequestId.toLowerCase().contains(
              searchQuery.toLowerCase()) ||
          request.customerName.toLowerCase().contains(
              searchQuery.toLowerCase()) ||
          request.complaintTitle.toLowerCase().contains(
              searchQuery.toLowerCase());


      final matchesDate = salesManagerHomeScreenSelectedFromDate == null ||
          salesManagerHomeScreenSelectedToDate == null ||
          (request.createdDate.toDate().isAfter(
              salesManagerHomeScreenSelectedFromDate!.subtract(
                  const Duration(days: 1))) &&
              request.createdDate.toDate().isBefore(
                  salesManagerHomeScreenSelectedToDate!.add(
                      const Duration(days: 1))));


      return matchesSearch && matchesDate;
    }


    _filteredAllSaleServiceRequests = _allserviceRequests.where((request) {
      return matchesSearchAndDate(request, _searchQuery);
    }).toList();

    _filteredAllFacilityServiceRequests =
        _allFacilityserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredPendingServiceRequests = _pendingserviceRequests.where((request) {
      return matchesSearchAndDate(request, _searchQuery);
    }).toList();

    _filteredPickedUpServiceRequests =
        _pickedupserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredPickedUpFacilityServiceRequests =
        _pickedupfacilityserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredServicePendingRequests = _servicePendingRequests.where((request) {
      return matchesSearchAndDate(request, _searchQuery);
    }).toList();

    _filteredServiceFacilityPendingRequests =
        _servicefacilityPendingRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredInProgressServiceRequests =
        _inprogressserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredInProgressFacilityServiceRequests =
        _inprogressfacilityserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredPostponedServiceRequests =
        _postponedserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredPostponedFacilityServiceRequests =
        _postponedfacilityserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredServiceRequests = _serviceRequests.where((request) {
      return matchesSearchAndDate(request, _searchQuery);
    }).toList();

    _filteredServiceFacilityRequests =
        _servicefacilityRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredReturnedRequests = _returnedRequests.where((request) {
      return matchesSearchAndDate(request, _searchQuery);
    }).toList();

    _filteredReturnedFacilityRequests =
        _returnedfacilityRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredApprovedServiceRequests =
        _approvedserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();

    _filteredCompletedFacilityRequests =
        _completedfacilityRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();
    _filteredapprovalwaitingServiceRequests =
        _approvalwaitingserviceRequests.where((request) {
          return matchesSearchAndDate(request, _searchQuery);
        }).toList();
    // Debugging output
    print('Search query: $_searchQuery');
    print('Date range: ${salesManagerHomeScreenSelectedFromDate?.toString() ??
        'null'} to ${salesManagerHomeScreenSelectedToDate?.toString() ??
        'null'}');
    print('Filtered All Service Requests: ${_filteredAllSaleServiceRequests
        .length} items');
    for (var request in _filteredAllSaleServiceRequests) {
      print('  - Service Request ID: ${request
          .serviceRequestId}, Customer Name: ${request
          .customerName}, Complaint Title: ${request
          .complaintTitle}, Created Date: ${request.createdDate.toDate()}');
    }
    print(
        'Filtered All Facility Service Requests: ${_filteredAllFacilityServiceRequests
            .length} items');
    _filteredAllFacilityServiceRequests.forEach((request) {
      print('  - Service Request ID: ${request
          .serviceRequestId}, Customer Name: ${request
          .customerName}, Complaint Title: ${request
          .complaintTitle}, Created Date: ${request.createdDate.toDate()}');
    });
    // Add similar print statements for other lists if needed

    notifyListeners();
  }

  Future<void> fetchAllSalesServiceRequests(String regionId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      _allserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      print("Initial service requests fetched: ${_allserviceRequests.length}");
      print(
          "Customer IDs in service requests: ${_allserviceRequests.map((r) => r
              .customerId).toList()}");

      if (_allserviceRequests.isEmpty) {
        print("Warning: serviceRequests is empty. No customer IDs to process.");
        _allserviceRequests = [];
        _filteredAllSaleServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }

      List<String> customerIds = _allserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();
      print("Unique customer IDs: $customerIds");

      List<Map<String, dynamic>> salesProducts = [];
      List<String> salesCustomerIds = [];
      for (String customerId in customerIds) {
        print("Fetching customer data for ID: $customerId");
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();
        print("Customer documents found for $customerId: ${customerSnapshot.docs
            .length}");

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          print("Customer data for $customerId: $customerData");
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                salesProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                salesCustomerIds.add(customerId);
                print("Added sale product for $customerId: $productName");
              }
            });
          } else {
            print("No valid PRODUCTS map for customer $customerId");
          }
        }
      }

      print("Sales customer IDs: $salesCustomerIds");
      // _allserviceRequests = _allserviceRequests
      //     .where((request) => salesCustomerIds.contains(request.customerId))
      //     .toList();
      print("Filtered service requests: ${_allserviceRequests.length}");

      _salesProducts = salesProducts;
      filterServiceRequests();
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_allserviceRequests
          .length} service requests for route: $regionId");
      print("Fetched ${_salesProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAllFacilityServiceRequests(String regionId) async {
    print("region id for facility ........."+regionId);
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      _allFacilityserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allFacilityserviceRequests (not _allserviceRequests)
      if (_allFacilityserviceRequests.isEmpty) {
        print(
            "Warning: _allFacilityserviceRequests is empty. No customer IDs to process.");
        _allFacilityserviceRequests = [];
        _filteredAllFacilityServiceRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _allFacilityserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Rest of the code remains the same...
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(customerId);
              }
            });
          }
        }
      }

      _allFacilityserviceRequests = _allFacilityserviceRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_allFacilityserviceRequests
          .length} facility service requestsssssssssss for REGION: $regionId");
      print("Fetched facilituuuuu${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }



Future<void> fetchAllServiceRequests(String regionId, String status) async {
  print("Fetching service requests for region: $regionId with status: $status");

  try {
    _isLoading = true;
    _error = null;
    notifyListeners();
    allServiceRequests.clear();
    final db = FirebaseFirestore.instance;
    final targetPlan = status.toLowerCase() == 'sale' ? 'Sale' : 'Facility';

    // Fetch service requests
    final QuerySnapshot querySnapshot = await db
        .collection('SERVICE_REQUEST')
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    List<ServiceRequestSalesMan> serviceRequests = querySnapshot.docs
        .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data() as Map<String, dynamic>))
        .toList();
    print("Initial service requests fetched: ${serviceRequests.length}");

    if (serviceRequests.isEmpty) {
      print("Warning: serviceRequests is empty. No customer IDs to process.");
      allServiceRequests.clear();
      _isLoading = false;
      notifyListeners();
      return;
    }

    // Extract unique customer IDs
    Set<String> customerIdsSet = serviceRequests
        .map((request) => request.customerId)
        .toSet();
    List<String> customerIds = customerIdsSet.toList();

    print("Unique customer IDs: $customerIds");

    // Batch fetch all customers in chunks to avoid Firestore 'in' query limit (10 items)
    List<Map<String, dynamic>> products = [];
    Set<String> filteredCustomerIds = <String>{};

    const int batchSize = 10; // Firestore 'in' query limit

    for (int i = 0; i < customerIds.length; i += batchSize) {
      int end = (i + batchSize < customerIds.length) ? i + batchSize : customerIds.length;
      List<String> batch = customerIds.sublist(i, end);

      print("Processing batch ${i ~/ batchSize + 1}: ${batch.length} customers");

      // Fetch customers in this batch
      final QuerySnapshot customerBatchSnapshot = await db
          .collection('CUSTOMERS')
          .where('CUSTOMER_ID', whereIn: batch)
          .get();

      // Process each customer document
      for (var doc in customerBatchSnapshot.docs) {
        var customerData = doc.data() as Map<String, dynamic>;
        String customerId = customerData['CUSTOMER_ID'];

        if (customerData.containsKey('PRODUCTS') &&
            customerData['PRODUCTS'] is Map) {
          Map<String, dynamic> customerProducts = customerData['PRODUCTS'];

          // Process products for this customer
          customerProducts.forEach((productName, productDetails) {
            if (productDetails is Map && productDetails['PLAN'] == targetPlan) {
              products.add({
                'CUSTOMER_ID': customerId,
                'PRODUCT_NAME': productName,
                'PRODUCT_DETAILS': productDetails,
              });
              filteredCustomerIds.add(customerId);
              print("Added $targetPlan product for $customerId: $productName");
            }
          });
        } else {
          print("No valid PRODUCTS map for customer $customerId");
        }
      }
    }

    print("${status.capitalize()} customer IDs: ${filteredCustomerIds.toList()}");

    // Filter and assign results based on status
    if (status.toLowerCase() == 'sale') {
      // For sales, keep all service requests (as per original code)
      allServiceRequests = serviceRequests;
      _salesProducts = products;
      print("Filtered service requests: ${_allserviceRequests.length}");

      // Print results for sales
      print("Fetched ${_allserviceRequests.length} sale service requests for route: $regionId");
      print("Fetched ${products.length} sale products with Five Gallon Bottle for customers.");

    }
    else if (status.toLowerCase() == 'facility') {
      // For facility, filter service requests by facility customer IDs
      allServiceRequests = serviceRequests
          .where((request) => filteredCustomerIds.contains(request.customerId))
          .toList();
      _facilityProducts = products;
      print("Filtered facility service requests: ${_allFacilityserviceRequests.length}");

      // Print results for facility
      print("Fetched ${_allFacilityserviceRequests.length} facility service requestsssssssssss for REGION: $regionId");
      print("Fetched facilituuuuu${products.length} facility products with Five Gallon Bottle for customers.");
    }

    // Call filterServiceRequests only once after all data is ready
    filterServiceRequests();
    _isLoading = false;
    notifyListeners();

  } catch (e) {
    print('Error fetching service requests or products: $e');
    _error = e.toString();
    _isLoading = false;
    notifyListeners();
  }
}


  Future<void> fetchPendingServiceRequests(String servicetechroute,String regionId) async {
    print("${servicetechroute} dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', whereIn: ['PENDING', 'SERVICED', 'RETURNED FROM STORE'])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: servicetechroute)
          .get();

      _pendingserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _pendingServiceRequestsCount = _pendingserviceRequests.length;
      filterServiceRequests();
      _isLoading = false;

      notifyListeners();
      print("Fetched ${_pendingserviceRequests.length} pending service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _pendingServiceRequestsCount = 0; // Reset count on error
      _pendingserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPickUpServiceRequests(String servicetechroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST').where(
          'REQUEST_STATUS', isEqualTo: 'PICKED_UP')
          .where('ROUTE', isEqualTo: servicetechroute)
          .get();

      _pickedupserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from service requests
      List<String> customerIds = _pickedupserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Sales' plan
      List<Map<String, dynamic>> salesProducts = [];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();
        if(customerSnapshot.docs.isNotEmpty){
          var customerData = customerSnapshot.docs.first.data();
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                salesProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
              }
            });
          }
        }

          // Check if PRODUCTS field exists and is a map

      }


      _salesProducts = salesProducts;
      filterServiceRequests();
      _isLoading = false;
      _pickedupserviceRequestsCount = _pickedupserviceRequests.length;
      notifyListeners();

      print("Fetched ${_pickedupserviceRequests
          .length} pending service requests for route: $servicetechroute");
      print("Fetched ${salesProducts
          .length} sales products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPickUpFacilityServiceRequests(String servicetechroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'PICKED_UP')
          .get();

      _pickedupfacilityserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_pickedupfacilityserviceRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _pickedupfacilityserviceRequests = [];
        _filteredPickedUpFacilityServiceRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _pickedupfacilityserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _pickedupfacilityserviceRequests = _pickedupfacilityserviceRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _isLoading = false;
      _pickedupserviceRequestsFacilityCount =
          _pickedupfacilityserviceRequests.length;
      notifyListeners();

      print("Fetched ${_pickedupfacilityserviceRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchServicePendingRequests(String regionId) async {
    print("region id ........."+regionId);
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST').where(
          'REQUEST_STATUS', isEqualTo: 'SERVICE_PENDING')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      _servicePendingRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from service requests
      List<String> customerIds = _servicePendingRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
              }
            });
          }
        }
      }

      // Step 3: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _isLoading = false;
      _serviceRequestsCount = _servicePendingRequests.length;
      notifyListeners();

      print("Fetched ${_servicePendingRequests
          .length} pending service requests for region: $regionId");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceFacilityServiceRequests(String regionId) async {
    print("region id ........."+regionId);
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REGION_ID', isEqualTo: regionId)
          .where('REQUEST_STATUS', isEqualTo: 'SERVICE_PENDING')
          .get();

      _servicefacilityPendingRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_servicefacilityPendingRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _servicefacilityPendingRequests = [];
        _filteredServiceFacilityPendingRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _servicefacilityPendingRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _servicefacilityPendingRequests = _servicefacilityPendingRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _servicePendingRequestsFacilityCount =
          _servicefacilityPendingRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_servicefacilityPendingRequests
          .length} facility service requests for region: $regionId");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;

      notifyListeners();
    }
  }

  Future<void> fetchInProgressServiceRequests(String servicetechroute) async {
    print(servicetechroute + "inprogresssssds dddddddd");
    print("inProgress");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      print("Executing Firestore query for route: $servicetechroute");
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute)
          .where('REQUEST_STATUS', isEqualTo: 'IN_PROGRESS')
          .get()
          .catchError((error) {
        print("Firestore query failed: $error");
        throw error; // Re-throw to ensure catch block handles it
      });
      print("Query returned ${querySnapshot.docs.length} documents");

      _inprogressserviceRequests = querySnapshot.docs
          .map((doc) {
        print("Processing document: ${doc.data()}");
        try {
          return ServiceRequestSalesMan.fromFirestore(doc.data());
        } catch (e) {
          print("Error parsing document ${doc.id}: $e");
          return null;
        }
      })
          .where((request) => request != null)
          .map((request) => request!) // Assert non-null
          .toList();
      print("Mapped ${_inprogressserviceRequests.length} service requests");

      if (_inprogressserviceRequests.isEmpty) {
        print(
            "Warning: _inprogressserviceRequests is empty. No customer IDs to process.");
        _inprogressserviceRequests = [];
        _filteredInProgressServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }

      List<String> customerIds = _inprogressserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();
      print("Customer IDs: $customerIds");

      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [];
      for (String customerId in customerIds) {
        print("Fetching customer data for ID: $customerId");
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();
        print("Customer $customerId has ${customerSnapshot.docs
            .length} documents");

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          print("Customer data: $customerData");
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            print("Products for $customerId: $products");
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(customerId);
                print("Added sale product for $customerId: $productName");
              } else {
                print(
                    "Product $productName skipped, PLAN is ${productDetails['PLAN']}");
              }
            });
          } else {
            print("No valid PRODUCTS map for customer $customerId");
          }
        }
      }
      print("Sale customer IDs: $saleCustomerIds");

      // _inprogressserviceRequests = _inprogressserviceRequests
      //     .where((request) => saleCustomerIds.contains(request.customerId))
      //     .toList();
      print("Filtered in-progress requests: ${_inprogressserviceRequests
          .length}");

      _salesProducts = saleProducts;
      filterServiceRequests();
      _inprogressserviceRequestsCount = _inprogressserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_inprogressserviceRequestsCount} count service requests for route: $servicetechroute");
      print("Fetched ${_inprogressserviceRequests
          .length} sale service requests for route: $servicetechroute");
      print("Fetched ${_salesProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e, stackTrace) {
      print('Error fetching service requests or products: $e');
      print('Stack trace: $stackTrace');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchInProgressFacilityServiceRequests(
      String servicetechroute)
  async {print("inProgressfacility");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'IN_PROGRESS')
          .get();

      _inprogressfacilityserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_inprogressfacilityserviceRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _inprogressfacilityserviceRequests = [];
        _filteredInProgressFacilityServiceRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _inprogressfacilityserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _inprogressfacilityserviceRequests = _inprogressfacilityserviceRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _inprogressserviceRequestsFacilityCount =
          _inprogressfacilityserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_inprogressfacilityserviceRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPostponedServiceRequests(String servicetechroute) async {
    print(servicetechroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'POSTPONED')
          .get();

      _postponedserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_postponedserviceRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _postponedserviceRequests = [];
        _filteredPostponedServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _postponedserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _postponedserviceRequests = _postponedserviceRequests
          .where((request) => saleCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _salesProducts = saleProducts;
      filterServiceRequests();
      _postponedserviceRequestsCount = _postponedserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_postponedserviceRequests
          .length} sale service requests for route: $servicetechroute");
      print("Fetched ${saleProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPostponedFacilityServiceRequests(
      String servicetechroute)
  async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'POSTPONED')
          .get();

      _postponedfacilityserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_postponedfacilityserviceRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _postponedfacilityserviceRequests = [];
        _filteredPostponedFacilityServiceRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _postponedfacilityserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _postponedfacilityserviceRequests = _postponedfacilityserviceRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      _postponedserviceRequestsFacilityCount =
          _postponedfacilityserviceRequests.length;
      filterServiceRequests();
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_postponedfacilityserviceRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchServicedRequests(String servicetechroute) async {
    print(servicetechroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'SERVICED')
          .get();

      _serviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: _serviceRequests customer IDs from _allserviceRequests
      if (_serviceRequests.isEmpty) {
        print(
            "Warning: _serviceRequests is empty. No customer IDs to process.");
        _serviceRequests = [];
        _filteredServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _serviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _serviceRequests = _serviceRequests
          .where((request) => saleCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _salesProducts = saleProducts;
      _serviceRequestsCount = _serviceRequests.length;
      filterServiceRequests();
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_serviceRequests
          .length} sale service requests for route: $servicetechroute");
      print("Fetched ${saleProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchServicedFacilityServiceRequests(
      String servicetechroute)
  async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'SERVICED')
          .get();

      _servicefacilityRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_servicefacilityRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _servicefacilityRequests = [];
        _filteredServiceFacilityRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _servicefacilityRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _servicefacilityRequests = _servicefacilityRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _serviceRequestsFacilityCount = _servicefacilityRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_servicefacilityRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchReturnRequests(String servicetechroute) async {
    print(servicetechroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE')
          .get();

      _returnedRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_returnedRequests.isEmpty) {
        print("Warning: _returnRequests is empty. No customer IDs to process.");
        _returnedRequests = [];
        _filteredReturnedRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _returnedRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _returnedRequests = _returnedRequests
          .where((request) => saleCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _salesProducts = saleProducts;
      filterServiceRequests();
      _returnedRequestsCount = _returnedRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_returnedRequests
          .length} sale service requests for route: $servicetechroute");
      print("Fetched ${saleProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchReturnedFacilityServiceRequests(
      String servicetechroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE')
          .get();

      _returnedfacilityRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      // Step 1: Extract customer IDs from _allserviceRequests
      if (_returnedfacilityRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _returnedfacilityRequests = [];
        _filteredReturnedFacilityRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _returnedfacilityRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ]; // Track customers with Facility products
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // Step 3: Filter _allFacilityserviceRequests to include only service requests for customers with Facility products
      _returnedfacilityRequests = _returnedfacilityRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      // Step 4: Store the filtered facility products
      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _returnedRequestsFacilityCount = _returnedfacilityRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_returnedfacilityRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchApprovedServiceRequests(String servicetechoute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechoute).where(
          'REQUEST_STATUS', isEqualTo: 'COMPLETED')
          .get();

      _approvedserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();


      if (_approvedserviceRequests.isEmpty) {
        print("Warning: _No customer IDs to process.");
        _approvedserviceRequests = [];
        _filteredApprovedServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _approvedserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();


      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [
      ];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];

            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }


      _approvedserviceRequests = _approvedserviceRequests
          .where((request) => saleCustomerIds.contains(request.customerId))
          .toList();


      _salesProducts = saleProducts;
      filterServiceRequests();
      _completedRequestsCount = _approvedserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_approvedserviceRequests
          .length} sale service requests for route: $servicetechoute");
      print("Fetched ${_salesProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchApprovedFacilityServiceRequests(
      String servicetechroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute).where(
          'REQUEST_STATUS', isEqualTo: 'COMPLETED')
          .get();

      _completedfacilityRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();


      if (_completedfacilityRequests.isEmpty) {
        print(
            "Warning: _allserviceRequests is empty. No customer IDs to process.");
        _completedfacilityRequests = [];
        _filteredCompletedFacilityRequests = [];
        _facilityProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _completedfacilityRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();

      // Step 2: Fetch products for each customer ID and filter for 'Facility' plan
      List<Map<String, dynamic>> facilityProducts = [];
      List<String> facilityCustomerIds = [
      ];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();

          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];
            // Iterate over each product entry in the PRODUCTS map
            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Facility') {
                facilityProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                facilityCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }


      _completedfacilityRequests = _completedfacilityRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();


      _facilityProducts = facilityProducts;
      filterServiceRequests();
      _completedRequestsFacilityCount = _completedfacilityRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_completedfacilityRequests
          .length} facility service requests for route: $servicetechroute");
      print("Fetched ${facilityProducts
          .length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchCustomerApprovalServiceRequests(String servicetechoute) async {
    print("ddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechoute).where(
          'REQUEST_STATUS', isEqualTo: 'APPROVAL WAITING')
          .get();

      _approvalwaitingserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();


      if (_approvalwaitingserviceRequests.isEmpty) {
        print("Warning: _No customer IDs to process.");
        _approvalwaitingserviceRequests = [];
        _filteredapprovalwaitingServiceRequests = [];
        _salesProducts = [];
        _isLoading = false;
        notifyListeners();
        return;
      }
      List<String> customerIds = _approvalwaitingserviceRequests
          .map((request) => request.customerId)
          .toSet()
          .toList();


      List<Map<String, dynamic>> saleProducts = [];
      List<String> saleCustomerIds = [
      ];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        for (var doc in customerSnapshot.docs) {
          var customerData = doc.data();
          // Check if PRODUCTS field exists and is a map
          if (customerData.containsKey('PRODUCTS') &&
              customerData['PRODUCTS'] is Map) {
            Map<String, dynamic> products = customerData['PRODUCTS'];

            products.forEach((productName, productDetails) {
              if (productDetails['PLAN'] == 'Sale') {
                saleProducts.add({
                  'CUSTOMER_ID': customerId,
                  'PRODUCT_NAME': productName,
                  'PRODUCT_DETAILS': productDetails,
                });
                saleCustomerIds.add(
                    customerId); // Track customers with Facility products
              }
            });
          }
        }
      }


      // _approvalwaitingserviceRequests = _approvalwaitingserviceRequests
      //     .where((request) => saleCustomerIds.contains(request.customerId))
      //     .toList();
      _salesProducts = saleProducts;
      filterServiceRequests();
      _awaitingCustomerApprovalCount = _approvalwaitingserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print("Fetched ${_approvalwaitingserviceRequests
          .length} sale approvallllservice requests for route: $servicetechoute");
      print("Fetched ${_salesProducts
          .length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateServiceRequestStatus(BuildContext context,
      String serviceRequestId,
      String status,
      String remarks,) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      await FirebaseFirestore.instance
          .collection("SERVICE_REQUEST")
          .doc(serviceRequestId)
          .update({
        "REQUEST_STATUS": status,
        "SERVICE_REMARKS": remarks,
        "UPDATED_AT": Timestamp.now(),
      });
      Navigator.pop(context); // Close loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text("Service request marked as $status"),
          duration: const Duration(seconds: 3),
        ),
      );
    } catch (e) {
      Navigator.pop(context); // Close loading dialog
      print("Error updating service request: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text("Failed to update service request: $e"),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    customerNameController.dispose();
    customerIdController.dispose();
    routeController.dispose();
    photoUrlController.dispose();
    super.dispose();
  }


  ///service reports
  List<ServiceReport> _serviceReports = [];
  List<ServiceReport> _filterserviceReports = [];


  List<ServiceReport> get serviceReports => _serviceReports;

  List<ServiceReport> get filterserviceReports => _filterserviceReports;

  final List<String> _customerNames = [];
  final List<String> _customerIds = [];

  List<String> get customerNames => _customerNames;

  List<String> get customerIds => _customerIds;
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController customerIdController = TextEditingController();
  final TextEditingController routeController = TextEditingController();
  DateTime? selectedFromDateSalesManager;
  DateTime? selectedToDateSalesManager;
  String? selectedCustomerName;
  String? selectedCustomerId;
  String? selectedRoute;

  Future<void> selectFromDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesManager ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (pickedDate != null) {
      selectedFromDateSalesManager = pickedDate;
      print(
          'Selected From Date: ${DateFormat('dd/MM/yyyy').format(pickedDate)}');
      searchServiceReports(); // Apply filters after selecting date
      notifyListeners();
    }
  }

  void selectToDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesManager ?? DateTime.now(),
      firstDate: DateTime(2025, 5, 8), // This is causing the issue
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedToDateSalesManager = picked;
      notifyListeners(); // Or update state for Riverpod
    }
  }

  TextEditingController salesManagerHomeScreenFromDateController =
  TextEditingController();
  TextEditingController salesManagerHomeScreenToDateController =
  TextEditingController();

  DateTime? salesManagerHomeScreenSelectedFromDate;
  DateTime? salesManagerHomeScreenSelectedToDate;
  bool showDateRowHomeScreen = false;

  void toggleDateRowVisibilityHomeScreen() {
    showDateRowHomeScreen = !showDateRowHomeScreen;
    if (!showDateRowHomeScreen) {
      salesManagerHomeScreenSelectedFromDate = null;
      salesManagerHomeScreenSelectedToDate = null;
      filterServiceRequests();
    }
    notifyListeners();
  }

  void salesManagerHomeScreenSelectFromDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: salesManagerHomeScreenSelectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != salesManagerHomeScreenSelectedFromDate) {
      salesManagerHomeScreenSelectedFromDate = picked;
      filterServiceRequests(); // Trigger filtering
      notifyListeners();
    }
  }

  void salesManagerHomeScreenSelectToDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: salesManagerHomeScreenSelectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != salesManagerHomeScreenSelectedToDate) {
      if (salesManagerHomeScreenSelectedFromDate != null &&
          picked.isBefore(salesManagerHomeScreenSelectedFromDate!)) {
        print("Error: To Date cannot be before From Date");
        return;
      }
      salesManagerHomeScreenSelectedToDate = picked;
      filterServiceRequests(); // Trigger filtering
      notifyListeners();
    }
  }

  void salesManagerHomeScreenUpdateFromDate(DateTime? date) {
    salesManagerHomeScreenSelectedFromDate = date;
    notifyListeners();
  }

  void salesManagerHomeScreenUpdateToDate(DateTime? date) {
    salesManagerHomeScreenSelectedToDate = date;
    notifyListeners();
  }

  void salesManagerFromDate(DateTime? date) {
    selectedFromDateSalesManager = date;
    notifyListeners();
  }

  void salesManagerToDate(DateTime? date) {
    selectedToDateSalesManager = date;
    notifyListeners();
  }

  Future<void> fetchServiceReports(String servicetechroute, String from,
      String region) async {
    _isLoading = true;
    notifyListeners();


    var query = FirebaseFirestore.instance
        .collection('SERVICE_REQUEST')
        .where('ROUTE', isEqualTo: servicetechroute);


    switch (from.toUpperCase()) {
      case 'PICKED_UP':
        query = query.where('REQUEST_STATUS', isEqualTo: 'PICKED_UP');
        break;
      case 'SERVICE_PENDING':
        query = query.where('REQUEST_STATUS', isEqualTo: 'SERVICE_PENDING');
        break;
      case 'IN_PROGRESS':
        query = query.where('REQUEST_STATUS', isEqualTo: 'IN_PROGRESS');
        break;
      case 'POSTPONED':
        query = query.where('REQUEST_STATUS', isEqualTo: 'POSTPONED');
        break;
      case 'SERVICED':
        query = query.where('REQUEST_STATUS', isEqualTo: 'SERVICED');
        break;
      case 'RETURNED FROM STORE':
        query = query.where('REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE');
        break;
      case 'COMPLETED':
        query = query.where('REQUEST_STATUS', isEqualTo: 'COMPLETED');
        break;
      case 'ALL':
      default:
        break;
    }

    final snap = await query.get();

    final allRequests = snap.docs
        .map((d) => ServiceRequestSalesMan.fromFirestore(d.data()))
        .toList();

    final nameSet = <String>{};
    final idSet = <String>{};
    final reports = <ServiceReport>[];

    for (var i = 0; i < allRequests.length; i++) {
      final r = allRequests[i];
      nameSet.add(r.customerName);
      idSet.add(r.customerId);

      reports.add(ServiceReport(
        sl: '${i + 1}',
        serialNumber: r.serviceRequestId,
        complaint: r.complaintTitle,
        complaintBrief: r.complaintDetails,
        customer: r.customerName,
        customerId: r.customerId,
        region: region,
        route: r.routeno,
        salesman: r.addedByName ?? '',
        initiationDate: DateFormat('dd/MM/yyyy').format(r.createdDate.toDate()),
        servicedDate: r.serviceDate == null
            ? ''
            : DateFormat('dd/MM/yyyy').format(r.serviceDate!.toDate()),
        returnedDate: DateFormat('dd/MM/yyyy').format(r.returnDate.toDate()),
      ));
    }

    _customerNames
      ..clear()
      ..addAll(nameSet.toList()
        ..sort());

    _customerIds
      ..clear()
      ..addAll(idSet.toList()
        ..sort());

    _serviceReports
      ..clear()
      ..addAll(reports);

    if (selectedCustomerName == null &&
        selectedCustomerId == null &&
        selectedRoute == null &&
        selectedFromDateSalesManager == null &&
        selectedToDateSalesManager == null) {
      _filterserviceReports
        ..clear()
        ..addAll(reports);
    }

    debugPrint('fetchServiceReports called: route=$servicetechroute, from=$from');
    debugPrint('Total reports: ${_serviceReports.length}');
    debugPrint('Filtered reports: ${_filterserviceReports.length}');

    _isLoading = false;
    notifyListeners();
  }
  int saleCount = 0;
  int facilityCount = 0;
  Future<void> getFiveGallonCounts(String customerId) async {
    print("fivegalloncounts");
    if (customerId.trim().isEmpty) {
      print("Error: customerId is empty");

      saleCount = 0;
      facilityCount = 0;
      notifyListeners(); // <-- notify UI of changes
      return;
    }

    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(customerId)
          .get();

      if (!snapshot.exists) {
        throw Exception("Customer not found");
      }

      Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
      Map<String, dynamic> bottleData = data['FIVE_GALLON_BOTTLE'] ?? {};

      saleCount = bottleData['DEPOSIT'] ?? 0;
      facilityCount = bottleData['FACILITY'] ?? 0;

      print("Sale Count: $saleCount");
      print("Facility Count: $facilityCount");

      notifyListeners(); // ✅ THIS IS REQUIRED

    } catch (e) {
      print("Error: $e");
      saleCount = 0;
      facilityCount = 0;
      notifyListeners(); // ✅ Also notify on error
    }
  }


  void searchServiceReports() {
    print(
        'Search inputs: customerName=$selectedCustomerName, customerId=$selectedCustomerId, '
            'route=$selectedRoute, fromDate=$selectedFromDateSalesManager, toDate=$selectedToDateSalesManager');

    final filteredReports = _serviceReports.where((report) {
      bool matchesCustomerName = selectedCustomerName == null ||
          selectedCustomerName!.isEmpty ||
          report.customer.toLowerCase().contains(
              selectedCustomerName!.toLowerCase());

      bool matchesCustomerId = selectedCustomerId == null ||
          selectedCustomerId!.isEmpty ||
          report.customerId.toLowerCase() == selectedCustomerId!.toLowerCase();

      bool matchesRoute = selectedRoute == null ||
          selectedRoute!.isEmpty ||
          report.route.toLowerCase() == selectedRoute!.toLowerCase();

      bool matchesDateRange = true;
      if (selectedFromDateSalesManager != null ||
          selectedToDateSalesManager != null) {
        DateTime? servicedDate;
        try {
          if (report.servicedDate.isNotEmpty) {
            servicedDate = DateFormat('dd/MM/yyyy').parse(report.servicedDate);
          }
        } catch (e) {
          print('Error parsing servicedDate for report ${report
              .serialNumber}: $e');
          matchesDateRange = false;
        }

        if (servicedDate != null) {
          final fromDate = selectedFromDateSalesManager != null
              ? DateTime(selectedFromDateSalesManager!.year,
              selectedFromDateSalesManager!.month,
              selectedFromDateSalesManager!.day)
              : null;
          final toDate = selectedToDateSalesManager != null
              ? DateTime(selectedToDateSalesManager!.year,
              selectedToDateSalesManager!.month,
              selectedToDateSalesManager!.day, 23, 59, 59)
              : null;
          final reportDate = DateTime(
              servicedDate.year, servicedDate.month, servicedDate.day);

          matchesDateRange =
              (fromDate == null || reportDate.isAfter(fromDate) ||
                  reportDate.isAtSameMomentAs(fromDate)) &&
                  (toDate == null || reportDate.isBefore(toDate) ||
                      reportDate.isAtSameMomentAs(toDate));
        } else {
          matchesDateRange = false;
        }
      }

      bool matches = matchesCustomerName && matchesCustomerId && matchesRoute &&
          matchesDateRange;
      print('Report: customer=${report.customer}, id=${report
          .customerId}, route=${report.route}, '
          'servicedDate=${report.servicedDate}, matches=$matches');
      return matches;
    }).toList();

    _filterserviceReports
      ..clear()
      ..addAll(filteredReports);

    print('Filtered reports count: ${_filterserviceReports.length}');
    print('Filtered reports: ${_filterserviceReports.map((r) => "${r
        .customer} (${r.servicedDate})").toList()}');
    notifyListeners();
  }


// Methods to set selected values from Autocomplete
  void setSelectedCustomerName(String? name) {
    selectedCustomerName = name;
    customerNameController.text = name ?? '';
    notifyListeners();
  }

  void setSelectedCustomerId(String? id) {
    selectedCustomerId = id;
    customerIdController.text = id ?? '';
    notifyListeners();
  }

  void setSelectedRoute(String? route) {
    selectedRoute = route;
    routeController.text = route ?? '';
    notifyListeners();
  }

// Optional: Reset filters
  void resetFilters() {
    selectedCustomerName = null;
    selectedCustomerId = null;
    selectedRoute = null;
    selectedFromDateSalesManager = null;
    selectedToDateSalesManager = null;

    // Clear the TextEditingController instances
    customerNameController.clear();
    customerIdController.clear();
    routeController.clear();

    searchServiceReports(); // Apply reset filters
    print(
        'Filters reset: customerName=$selectedCustomerName, customerId=$selectedCustomerId, '
            'route=$selectedRoute, fromDate=$selectedFromDateSalesManager, toDate=$selectedToDateSalesManager');
    notifyListeners();
  }

  List<ServiceTechNotificationModel> notificationslist = [];
  int unviewedCount = 0;

  Future<void> fetchAndSetNotifications(
      String route,
      String region,
      ) async {
    // ── query (only ONE arrayContains)
    final snap = await FirebaseFirestore.instance
        .collection('NOTIFICATIONS')
        .where('NOTIFICATION_ROUTES', arrayContains: route)
        .where('NOTIFICATION_JOB_ROLE', isEqualTo: 'Service Technician')
        .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
        .get();

    // ── map docs → model, without replacing the list reference
    notificationslist
      ..clear()
      ..addAll(
        snap.docs.map(
              (d) => ServiceTechNotificationModel.fromFirestore(d.data()),
        ),
      );

    // ── count un-viewed (field missing OR empty list OR doesn’t contain tech id)
    unviewedCount = snap.docs.where((d) {
      final data = d.data();
      if (!data.containsKey('VIEWED_BY') || data['VIEWED_BY'] == null) {
        return true; // field absent → not viewed
      }
      final viewed = List.from(data['VIEWED_BY']);
      return viewed.isEmpty; // empty array → not viewed
    }).length;

    debugPrint('Fetched ${notificationslist.length}');
    debugPrint('Un-viewed $unviewedCount');

    notifyListeners(); // 🔔 refresh UI
  }


  Future<void> markAllViewed(String techId) async {
    final batch = FirebaseFirestore.instance.batch();
    for (final n in notificationslist) {
      batch.update(
        FirebaseFirestore.instance.collection('NOTIFICATIONS').doc(n.id),
        {
          'VIEWED_BY': FieldValue.arrayUnion([techId]),
        },
      );
    }
    await batch.commit();
    unviewedCount = 0;
    notifyListeners();
  }

  final TextEditingController serviceNameController = TextEditingController();
  final TextEditingController serviceAmountController = TextEditingController();

  List<Map<String, dynamic>> serviceCharges = [];
  void addServiceChargeToUI(String name, String amount) {
    if (name.isNotEmpty && amount.isNotEmpty) {
      try {
        double parsedAmount = double.parse(amount);
        serviceCharges.add({
          'SERVICE_NAME': name,
          'SERVICE_AMOUNT': parsedAmount.toString(),
        });
        serviceNameController.clear();
        serviceAmountController.clear();
        notifyListeners();
      } catch (e) {
        // Handle invalid amount input (e.g., show error message)
        print('Invalid amount format: $e');
      }
    }
  }
  Future<void> addServiceCharge(String requestId) async {
    if (serviceCharges.isEmpty) {
      return; // Optionally notify user that no charges were added
    }

    try {
      final firestore = FirebaseFirestore.instance;

      // Prepare charges as a list of maps for Firestore
      final chargesData = serviceCharges.map((charge) => {
        'SERVICE_NAME': charge['SERVICE_NAME'],
        'SERVICE_AMOUNT': double.parse(charge['SERVICE_AMOUNT']),

      }).toList();

      // Update the SERVICE_REQUEST document with the charges field
      await firestore.collection('SERVICE_REQUEST').doc(requestId).set(
        {
          'CHARGES': chargesData,
        },
        SetOptions(merge: true), // Merge to avoid overwriting other fields
      );

      print('Successfully saved ${serviceCharges.length} charges to Firestore');

      // Clear the serviceCharges list after saving
      serviceCharges.clear();
      notifyListeners(); // Notify UI to update
    } catch (e) {
      print('Error saving to Firestore: $e');
      throw Exception('Failed to save service charges: $e');
    }
  }


  void removeServiceCharge(int index) {
    serviceCharges.removeAt(index);
    notifyListeners();
  }

  double get totalAmount {
    return serviceCharges.fold(0.0, (sum, item) {
      final amount = double.tryParse(item['SERVICE_AMOUNT'] ?? '0') ?? 0.0;
      return sum + amount;
    });
  }

List<ReturnProductTaskModel>returnProductTaskList=[];
fetchReturnProductTask(String regionId,String routeNumber) async {
  returnProductTaskList.clear();
   final querySnapshot=await db.collection("CUSTOMER_CARE_LOGS")
       .where("CALL_TYPE",isEqualTo: "PRODUCT RETURN")
       .where("REGION_ID",isEqualTo: regionId)
       .where("ROUTE_NUMBER",isEqualTo: routeNumber)
       .where("RETURN_STATUS",isEqualTo: "PENDING").get();
   if(querySnapshot.docs.isNotEmpty){
     returnProductTaskList.clear();
     for(var element in querySnapshot.docs){
       Map<String,dynamic>data=element.data();
       final productReturnModel = ReturnProductTaskModel.fromMap(data,element.id);
       returnProductTaskList.add(productReturnModel);
     }
     print("dnsdnduvuyd : ${returnProductTaskList.length}");
     notifyListeners();

   }
    
}
  
  


}

// Add this extension at the top of your file if not already present
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}