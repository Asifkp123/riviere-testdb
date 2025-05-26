import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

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

  Future<void> addServiceRequestSalesman(BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      String customerRoute,) async {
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
    String key = DateTime
        .now()
        .microsecondsSinceEpoch
        .toString();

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

    try {
      String serviceRequestId = key; // Firestore auto-ID

      // Upload photo if it exists and URL is empty
      if (_serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        try {
          await uploadServiceRequestPhoto(_serviceRequestPhotoFile!);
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
        "ROOM_NUMBER": customerData['ROOM_NUMBER'] ?? '',
        "FLOOR": customerData['FLOOR'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
        "ADDED_ADMIN_TYPE": 'SALESMAN'
      };

      await db
          .collection("SERVICE_REQUEST")
          .doc(key)
          .set(serviceRequestMap, SetOptions(merge: true));

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUESTS": FieldValue.arrayUnion([serviceRequestId])
      });

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.green,
        content: Text("Service request submitted successfully!"),
        duration: Duration(seconds: 3),
      ));

      // Clear form fields
      complaintTitleController.clear();
      complaintDetailsController.clear();
      photoUrlController.clear();
      _serviceRequestPhotoFile = null;
      serviceRequestPhotoNetwork = "";
      notifyListeners();

      // Pop dialog on success
      Navigator.pop(context);
    } catch (e, stackTrace) {
      print("Error submitting service request: $e");
      print("Stack trace: $stackTrace");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to submit service request: ${e.toString()}"),
        duration: const Duration(seconds: 3),
      ));
    } finally {
      setServiceRequestLoad(false);
    }
  }

  List<ServiceRequestSalesMan> _pendingserviceRequests = [];
  List<ServiceRequestSalesMan> _approvedserviceRequests = [];
  List<ServiceRequestSalesMan> _pickedupserviceRequests = [];
  List<ServiceRequestSalesMan> _servicePendingRequests = [];
  List<ServiceRequestSalesMan> _inprogressserviceRequests= [];
  List<ServiceRequestSalesMan> _postponedserviceRequests= [];
  List<ServiceRequestSalesMan> _serviceRequests= [];
  List<ServiceRequestSalesMan> _returnedRequests= [];
  List<ServiceRequestSalesMan> _completedRequests= [];
  List<ServiceRequestSalesMan> _allserviceRequests= [];


  String? _error;
  int _pendingServiceRequestsCount = 0;
  int _pickedupserviceRequestsCount = 0;
  int _servicePendingRequestsCount = 0;
  int _inprogressserviceRequestsCount = 0;
  int _postponedserviceRequestsCount = 0;
  int _serviceRequestsCount = 0;
  int _returnedRequestsCount = 0;
  int _completedRequestsCount = 0;

  int get totalRequestsCount =>
      _pendingServiceRequestsCount +
          _pickedupserviceRequestsCount +
          _servicePendingRequestsCount +
          _inprogressserviceRequestsCount +
          _postponedserviceRequestsCount +
          _serviceRequestsCount +
          _returnedRequestsCount+_completedRequestsCount;
  int get pendingServiceRequestsCount => _pendingServiceRequestsCount;
  int get pickedupserviceRequestsCount => _pickedupserviceRequestsCount;
  int get servicePendingRequestsCount => _servicePendingRequestsCount;
  int get inprogressserviceRequestsCount => _inprogressserviceRequestsCount;
  int get postponedserviceRequestsCount => _postponedserviceRequestsCount;
  int get serviceRequestsCount => _serviceRequestsCount;
  int get returnedRequestsCount => _returnedRequestsCount;
  int get completedRequestsCount => _completedRequestsCount;
  List<ServiceRequestSalesMan> get pendingserviceRequests =>
      _pendingserviceRequests;

  List<ServiceRequestSalesMan> get approvedserviceRequests =>
      _approvedserviceRequests;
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

  String? get error => _error;

  Future<void> fetchPendingServiceRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', whereIn: ['PENDING', 'SERVICED','RETURNED FROM STORE'])
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();


      _pendingserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _pendingServiceRequestsCount = _pendingserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_pendingserviceRequests
          .length} pending service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _pendingServiceRequestsCount = 0; // Reset count on error
      _pendingserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> pickUpServiceRequest(String requestId) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'PICKED_UP',
      'PICKED_UP_TIMESTAMP': FieldValue.serverTimestamp(), // optional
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

      'ESTIMATED_SERVICE_TIME': Timestamp.fromDate(eta),
    });


    _servicePendingRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _servicePendingRequestsCount = _servicePendingRequests.length;

    notifyListeners();
  }
  Future<void> postponedRequest(String requestId, DateTime eta,String reason) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'POSTPONED',
      'POSTPONED_REASON':reason,
      'ESTIMATED_SERVICE_TIME': Timestamp.fromDate(eta),
    });


    _postponedserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _postponedserviceRequestsCount = _postponedserviceRequests.length;

    notifyListeners();
  }
  Future<void> servicedRequest(String requestId,String reason) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'SERVICED',
      'REMARK':reason,

    });


    _serviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _serviceRequestsCount = _serviceRequests.length;

    notifyListeners();
  }
  Future<void> returnRequest(String requestId,) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURNED FROM STORE',

    });


    _returnedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _returnedRequestsCount = _returnedRequests.length;

    notifyListeners();
  }
  Future<void> completedRequest(String requestId,) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'COMPLETED',

    });


    _completedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _completedRequestsCount = _completedRequests.length;

    notifyListeners();
  }
  Future<void> fetchPickUpServiceRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'PICKED_UP')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();

      _pickedupserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _pickedupserviceRequestsCount = _pickedupserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_pickedupserviceRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _pickedupserviceRequestsCount = 0; // Reset count on error
      _pickedupserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchServicePendingRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'SERVICE_PENDING')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();

      _servicePendingRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _servicePendingRequestsCount = _servicePendingRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_servicePendingRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _servicePendingRequestsCount = 0; // Reset count on error
      _servicePendingRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchInProgressServiceRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'IN_PROGRESS')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();

      _inprogressserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _inprogressserviceRequestsCount = _inprogressserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_inprogressserviceRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _inprogressserviceRequestsCount = 0; // Reset count on error
      _inprogressserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchPostponedServiceRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'POSTPONED')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();

      _postponedserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _postponedserviceRequestsCount = _postponedserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_postponedserviceRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _postponedserviceRequestsCount = 0; // Reset count on error
      _postponedserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchServicedRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'SERVICED')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();

      _serviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _serviceRequestsCount = _serviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_inprogressserviceRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _serviceRequestsCount = 0; // Reset count on error
      _serviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchReturnRequests(String salesmanroute) async {
    print(salesmanroute + "dddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE')
          .where('ROUTE', isEqualTo: salesmanroute)
          .get();


      _returnedRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _returnedRequestsCount = _returnedRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_returnedRequests
          .length} picked service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _returnedRequestsCount = 0; // Reset count on error
      _returnedRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchApprovedServiceRequests(String salesmanroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'COMPLETED').where(
          'ROUTE', isEqualTo: salesmanroute)

          .get();

      _approvedserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _completedRequestsCount = _approvedserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print("Fetched ${_approvedserviceRequests
          .length} pending service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchAllServiceRequests(String salesmanroute) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST').where(
          'ROUTE', isEqualTo: salesmanroute)

          .get();

      _allserviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      _isLoading = false;
      notifyListeners();
      print("Fetched ${_allserviceRequests
          .length} pending service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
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
    complaintTitleController.dispose();
    complaintDetailsController.dispose();
    photoUrlController.dispose();
    super.dispose();
  }
}

