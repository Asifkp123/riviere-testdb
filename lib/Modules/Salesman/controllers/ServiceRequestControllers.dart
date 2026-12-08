import 'package:riviere/Services/firestore_logger.dart';
import 'dart:async';
import 'dart:core';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart' as rtdb;
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Models/productModel.dart';
import '../../../Providers/MainProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Service Technician/Model/OutsideCoolerModel.dart';
import '../../Service Technician/controllers/serviceTech_Provider.dart';
import '../views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';

class Servicerequestcontrollers extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final rtdb.DatabaseReference mRootReference =
      rtdb.FirebaseDatabase.instance.ref();
  final ImagePicker picker = ImagePicker(); // Initialize ImagePicker
  String _selectedCategory = "Pending";

  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> imageFromGallery(
      String from, String id, BuildContext context) async {
    try {
      final pickedFile =
          await picker.pickImage(source: ImageSource.gallery, imageQuality: 15);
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

  Future<void> imageFromCamera(
      String from, String id, BuildContext context) async {
    try {
      final pickedFile =
          await picker.pickImage(source: ImageSource.camera, imageQuality: 15);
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

  final TextEditingController complaintTitleController =
      TextEditingController();
  final TextEditingController complaintDetailsController =
      TextEditingController();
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
          .child('${DateTime.now().millisecondsSinceEpoch}.jpg');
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

  String firebaseStorageImageUrl = '';
  bool isOutsideCooler = false;

  void toggleOutsideCooler(bool value) {
    isOutsideCooler = value;
    notifyListeners();
  }

  Future<void> addServiceRequestSalesman(
      BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      String customerRoute,
      String salesmanName,
      String key,
      CustomerDetailsModel customerModel) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addServiceRequestSalesman',
    );
    print("Service request started");
    final db = FirebaseFirestore.instance;

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content:
            Text("Please provide both title and details for your complaint"),
        duration: Duration(seconds: 3),
      ));
      return;
    }

    // Fetch customer data (assuming pro is a provider or global variable)
    DocumentSnapshot customerDoc;
    try {
      customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead('CUSTOMERS', 'query', 1);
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

    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

    setServiceRequestLoad(true);
    Map<String, dynamic> blobMap = {};
    try {
      String serviceRequestId = key; // Firestore auto-ID
      Blob? serviceProductImage;
      // Upload photo if it exists and URL is empty

      QuerySnapshot sparePartsSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Spare Parts")
          .get();
      session.trackRead('CUSTOMERS', 'query', sparePartsSnapshot.docs.length);

      print("Spare parts fetched: ${sparePartsSnapshot.docs.length}");

      if (_serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        try {
          // Upload to Firebase Storage
          final storageRef = firebase_storage.FirebaseStorage.instance
              .ref()
              .child('service_requests/$key/image.jpg');

          final uploadTask =
              await storageRef.putFile(_serviceRequestPhotoFile!);
          firebaseStorageImageUrl = await uploadTask.ref.getDownloadURL();

          photoUrl = firebaseStorageImageUrl;
          photoUrlController.text = firebaseStorageImageUrl;

          print("Image uploaded to Firebase Storage: $firebaseStorageImageUrl");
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
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? "Unknown";
      final userName = prefs.getString('userName') ?? "Unknown";
      final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
      final region = prefs.getString('region') ?? "Unknown";
      final regionId = prefs.getString('regionId') ?? "Unknown";
      Map<String, dynamic> serviceRequestMap = {
        "image": firebaseStorageImageUrl,
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        "REQUEST_STATUS": "PENDING", // Standardized casing
        "DATE": DateFormat('yyyy-MM-dd').format(DateTime.now()),
        "CREATED_DATE": Timestamp.now(),
        "CREATED_AT": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "MAIN_ISSUE": complaintTitle,
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "COMPLAINT_BRIEF": complaintDetails,
        "SERVICE_PHOTO": photoUrl,
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": customerPhone,
        "CUSTOMER_STATUS": customerData['CUSTOMER_STATUS'] ?? '',
        "CUSTOMER_PHONE_NUMBERS": customerData['CUSTOMER_PHONE_NUMBERS'] ?? [],
        "CUSTOMER_CATEGORY": customerType,
        "DELIVERY_DAY": customerData['DELIVERY_DAY'] ?? '',
        "ROUTE": customerRoute,
        "ROUTE_NUMBER": customerRoute,
        "REGION_ID": customerData["REGION_ID"],
        "REGION": customerData["REGION"],
        "ROOM_NUMBER": customerData['ROOM_NUMBER'] ?? '',
        "FLOOR": customerData['FLOOR'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
        "BUILDING_NUMBER": customerData['BUILDING_NUMBER'] ??
            customerData['BUILDING_NO'] ??
            '',
        "ADDED_ADMIN_TYPE": 'SALESMAN',
        "ADDED_ADMIN_NAME": salesmanName,
        "ADDED_ADMIN_ID": userId,
      };

      await db.collection("SERVICE_REQUEST").doc(key).set({
        ...serviceRequestMap,
        ...blobMap,
      }, SetOptions(merge: true));
      session.trackWrite('CUSTOMERS', 'doc', 1);

      for (var doc in sparePartsSnapshot.docs) {
        Map<String, dynamic> productData = doc.data() as Map<String, dynamic>;
        String productId = doc.id; // Product ID as document ID

        Map<String, dynamic> filteredProductData = Map.from(productData)
          ..remove("PRODUCT_PRICE");

        await db
            .collection("SERVICE_REQUEST")
            .doc(key)
            .collection("SPARE_PARTS")
            .doc(productId)
            .set(filteredProductData);
        session.trackWrite('CUSTOMERS', 'doc', 1);

        print("Spare part added: $productId");
      }

      print("All spare parts added to sub-collection.");

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUEST": FieldValue.arrayUnion([serviceRequestId])
      });
      session.trackUpdate('CUSTOMERS', 'doc', 1);

      final serviceRequest = ServiceRequestSalesMan(
        serviceRequestId: key,
        customerId: customerId,
        customerCode: customerData['CUSTOMER_CODE'] ?? '',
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
        deliveryDay: [],
        serialNumber: '',
        charges: [],
        // fiveGallonBottle: null,
        // products: null,
        // customerPhoneNumbers: null,
        // serviceProductImage: serviceProductImage!.bytes,
        serviceProductImage: photoUrl,
        postponedReason: customerData['POSTPONED_REASON'] ?? "",
        statusDate: Timestamp.now(),
        trn: customerData['TRN_NUMBER'] ?? '',
        customerMessage: '',
        acknowledgmentStatus: 'PENDING',
      );

      print("sadkjanskdjnaklsd");

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServiceScreenForPhoneOrders(
                  addedByPhone: userPhone,
                  addedById: userId,
                  addedByName: userName,
                  request: serviceRequest,
                  region: region,
                  regionId: regionId,
                )),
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
      session.end();
    }
  }

  Future<void> addServiceRequestSalesmanOutSideCooler(
      BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      String customerRoute,
      String salesmanName,
      String key,
      CustomerDetailsModel customerModel) async {
    final session = FirestoreLogger.I
        .startSession(functionName: "addServiceRequestSalesmanOutSideCooler");
    print("Service request started");
    final db = FirebaseFirestore.instance;

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content:
            Text("Please provide both title and details for your complaint"),
        duration: Duration(seconds: 3),
      ));
      return;
    }

    // Fetch customer data (assuming pro is a provider or global variable)
    DocumentSnapshot customerDoc;
    try {
      customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead('CUSTOMERS', 'query', 1);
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

    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

    setServiceRequestLoad(true);
    Map<String, dynamic> blobMap = {};
    try {
      String serviceRequestId = key; // Firestore auto-ID
      Blob? serviceProductImage;
      // Upload photo if it exists and URL is empty

      QuerySnapshot sparePartsSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Spare Parts")
          .get();
      session.trackRead('PRODUCTS', 'query', sparePartsSnapshot.docs.length);

      print("Spare parts fetched: ${sparePartsSnapshot.docs.length}");

      if (_serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        try {
          // Upload to Firebase Storage
          final storageRef = firebase_storage.FirebaseStorage.instance
              .ref()
              .child('service_requests/$key/image.jpg');

          final uploadTask =
              await storageRef.putFile(_serviceRequestPhotoFile!);
          firebaseStorageImageUrl = await uploadTask.ref.getDownloadURL();

          photoUrl = firebaseStorageImageUrl;
          photoUrlController.text = firebaseStorageImageUrl;

          print("Image uploaded to Firebase Storage: $firebaseStorageImageUrl");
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
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? "Unknown";
      final userName = prefs.getString('userName') ?? "Unknown";
      final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
      final region = prefs.getString('region') ?? "Unknown";
      final regionId = prefs.getString('regionId') ?? "Unknown";
      Map<String, dynamic> serviceRequestMap = {
        "image": firebaseStorageImageUrl,
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        // "REQUEST_STATUS": "PENDING",
        "DATE": DateFormat('yyyy-MM-dd').format(DateTime.now()),
        "CREATED_DATE": Timestamp.now(),
        "CREATED_AT": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "MAIN_ISSUE": complaintTitle,
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "COMPLAINT_BRIEF": complaintDetails,
        "SERVICE_PHOTO": photoUrl,
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": customerPhone,
        "CUSTOMER_STATUS": customerData['CUSTOMER_STATUS'] ?? '',
        "CUSTOMER_PHONE_NUMBERS": customerData['CUSTOMER_PHONE_NUMBERS'] ?? [],
        "CUSTOMER_CATEGORY": customerType,
        "DELIVERY_DAY": customerData['DELIVERY_DAY'] ?? '',
        "ROUTE": customerRoute,
        "ROUTE_NUMBER": customerRoute,
        "REGION_ID": customerData["REGION_ID"],
        "REGION": customerData["REGION"],
        "ROOM_NUMBER": customerData['ROOM_NUMBER'] ?? '',
        "FLOOR": customerData['FLOOR'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
        "BUILDING_NUMBER": customerData['BUILDING_NUMBER'] ??
            customerData['BUILDING_NO'] ??
            '',
        "ADDED_ADMIN_TYPE": 'SALESMAN',
        "ADDED_ADMIN_NAME": salesmanName,
        "ADDED_ADMIN_ID": userId,
        "OUT_SIDE_COOLER": "YES",
        "OUT_SIDE_COOLER_STATUS": "Pending",
      };

      await db.collection("SERVICE_REQUEST").doc(key).set({
        ...serviceRequestMap,
        ...blobMap,
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);

      for (var doc in sparePartsSnapshot.docs) {
        Map<String, dynamic> productData = doc.data() as Map<String, dynamic>;
        String productId = doc.id; // Product ID as document ID

        Map<String, dynamic> filteredProductData = Map.from(productData)
          ..remove("PRODUCT_PRICE");

        await db
            .collection("SERVICE_REQUEST")
            .doc(key)
            .collection("SPARE_PARTS")
            .doc(productId)
            .set(filteredProductData);
        session.trackWrite('SERVICE_REQUEST', 'subcollection', 1);

        print("Spare part added: $productId");
      }

      print("All spare parts added to sub-collection.");

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUEST": FieldValue.arrayUnion([serviceRequestId])
      });
      session.trackUpdate('CUSTOMERS', 'doc', 1);

      print("sadkjanskdjnaklsd");

      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //       builder: (context) => ServiceScreenForPhoneOrders(
      //             addedByPhone: userPhone,
      //             addedById: userId,
      //             addedByName: userName,
      //             request: serviceRequest,
      //             region: region,
      //             regionId: regionId,
      //           )),
      // );
      // back(context);
      back(context);
      // Clear form fields

      notifyListeners();
      setSubmittingRequest(false);
      isOutsideCooler = false;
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
      isOutsideCooler = false;
      // Navigator.pop(context);
      session.end();
    }
  }

  Future<void> addServiceRequestCustomer(
      BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      String customerRoute,
      String key,
      CustomerDetailsModel customerModel) async {
    final session = FirestoreLogger.I
        .startSession(functionName: "addServiceRequestCustomer");
    print("Service request started");
    final db = FirebaseFirestore.instance;

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content:
            Text("Please provide both title and details for your complaint"),
        duration: Duration(seconds: 3),
      ));
      setSubmittingRequest(false);
      return;
    }

    // Fetch customer data (assuming pro is a provider or global variable)
    DocumentSnapshot customerDoc;
    try {
      customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead('CUSTOMERS', 'query', 1);
      if (!customerDoc.exists) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Customer not found"),
          duration: Duration(seconds: 3),
        ));
        setSubmittingRequest(false);
        return;
      }
    } catch (e) {
      print("Error fetching customer: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to fetch customer data"),
        duration: Duration(seconds: 3),
      ));
      setSubmittingRequest(false);
      return;
    }

    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

    setServiceRequestLoad(true);
    Map<String, dynamic> blobMap = {};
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
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('customerId') ?? "Unknown";
      Map<String, dynamic> serviceRequestMap = {
        "image": photoUrl,
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        "REQUEST_STATUS": "PENDING", // Standardized casing
        "DATE": DateFormat('yyyy-MM-dd').format(DateTime.now()),
        "CREATED_DATE": Timestamp.now(),
        "CREATED_AT": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "MAIN_ISSUE": complaintTitle,
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "COMPLAINT_BRIEF": complaintDetails,
        "SERVICE_PHOTO": photoUrl,
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": customerPhone,
        "CUSTOMER_STATUS": customerData['CUSTOMER_STATUS'] ?? '',
        "CUSTOMER_PHONE_NUMBERS": customerData['CUSTOMER_PHONE_NUMBERS'] ?? [],
        "CUSTOMER_CATEGORY": customerType,
        "DELIVERY_DAY": customerData['DELIVERY_DAY'] ?? '',
        "ROUTE": customerRoute,
        "ROUTE_NUMBER": customerRoute,
        "REGION_ID": customerData["REGION_ID"],
        "REGION": customerData["REGION"],
        "ROOM_NUMBER": customerData['ROOM_NUMBER'] ?? '',
        "FLOOR": customerData['FLOOR'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
        "BUILDING_NUMBER": customerData['BUILDING_NUMBER'] ??
            customerData['BUILDING_NO'] ??
            '',
        "ADDED_ADMIN_TYPE": 'CUSTOMER',
        "ADDED_ADMIN_NAME": customerName,
        "ADDED_ADMIN_ID": userId,
      };

      await db.collection("SERVICE_REQUEST").doc(key).set({
        ...serviceRequestMap,
        ...blobMap,
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUEST": FieldValue.arrayUnion([serviceRequestId])
      });
      session.trackUpdate('CUSTOMERS', 'doc', 1);

      final serviceRequest = ServiceRequestSalesMan(
        serviceRequestId: key,
        customerId: customerId,
        customerCode: customerData['CUSTOMER_CODE'] ?? '',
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
        addedByName: customerName,
        roomNo: customerData['ROOM_NUMBER'] ?? '',
        whatsappnum: customerData['WHATSAPP_NUMBER'] ?? '',
        email: customerData['EMAIL'] ?? '',
        location: customerData['LOCATION'] ?? '',
        street: customerData['STREET_NAME'] ?? '',
        mainroad: customerData['MAIN_ROAD'] ?? '',
        salesmanName: customerName,
        salesexeutiveName: '', // you can fill if needed
        region: customerData['REGION'] ?? '',
        customerPrice: 0,
        deliveryDay: [],
        serialNumber: '',
        charges: [],
        // fiveGallonBottle: null,
        // products: null,
        // customerPhoneNumbers: null,
        serviceProductImage:
            firebaseStorageImageUrl.isNotEmpty ? firebaseStorageImageUrl : null,
        postponedReason: customerData['POSTPONED_REASON'] ?? "",
        statusDate: Timestamp.now(),
        trn: customerData['TRN_NUMBER'] ?? '',
        customerMessage: '',
        acknowledgmentStatus: 'PENDING',
      );

      print("sadkjanskdjnaklsd");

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
      session.end();
    }
  }

  Future<void> updateAcknowledgmentStatus(
      String requestId, String status, BuildContext context,
      {String? remarks}) async {
    final session = FirestoreLogger.I
        .startSession(functionName: "updateAcknowledgmentStatus");
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? "";
      final userName = prefs.getString('userName') ?? "";

      final srDoc = await db.collection("SERVICE_REQUEST").doc(requestId).get();
      final Map<String, dynamic> existingSrData =
          (srDoc.data() as Map<String, dynamic>?) ?? {};
      final String activeLogId = (existingSrData['ACTIVE_LOG_ID'] != null &&
              existingSrData['ACTIVE_LOG_ID'].toString().isNotEmpty)
          ? existingSrData['ACTIVE_LOG_ID'].toString()
          : requestId;

      final careDoc =
          await db.collection("CUSTOMER_CARE_LOGS").doc(requestId).get();
      final Map<String, dynamic> existingCareData =
          (careDoc.data() as Map<String, dynamic>?) ?? {};

      String smId = (existingCareData['REQUESTED_TYPE_ID'] ??
              existingSrData['REQUESTED_TYPE_ID'] ??
              existingCareData['SALES_MANAGER_ID'] ??
              existingSrData['SALES_MANAGER_ID'] ??
              '')
          .toString();

      if (smId.isEmpty) {
        if (existingCareData['ASSIGNED_TO'] == 'Sales Manager' ||
            existingSrData['ASSIGNED_TO'] == 'Sales Manager') {
          final staffList = existingCareData['ASSIGNED_STAFF_ID'] ??
              existingSrData['ASSIGNED_STAFF_ID'];
          if (staffList is List && staffList.isNotEmpty) {
            smId = staffList.first.toString();
          }
        }
      }

      final Map<String, dynamic> updateData = {
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": FieldValue.serverTimestamp(),
        "ACKNOWLEDGED_BY": userName,
        "ACKNOWLEDGED_BY_ID": userId,
        "REQUEST_STATUS": status,
        if (remarks != null && remarks.isNotEmpty) "REJECTION_REMARK": remarks,
      };

      if (status == "REJECTED") {
        updateData["CALL_TYPE_STATUS"] = "REASSIGN";
        updateData["STATUS"] = "REASSIGN";
        updateData["CALLED_STATUS"] = "Pending";
        if (smId.isNotEmpty) {
          updateData["ASSIGNED_TO"] = "Sales Manager";
          updateData["ASSIGNED_STAFF_ID"] = [smId];
          updateData["SALES_MANAGER_ID"] = smId;
        }
      }

      await db
          .collection("SERVICE_REQUEST")
          .doc(requestId)
          .set(updateData, SetOptions(merge: true));
      session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(requestId)
          .set(updateData, SetOptions(merge: true));
      session.trackUpdate('CUSTOMER_CARE_LOGS', 'doc');

      if (activeLogId != requestId) {
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(activeLogId)
            .set(updateData, SetOptions(merge: true));
      }

      await db
          .collection("CUSTOMER_LOGS")
          .doc(activeLogId)
          .set(updateData, SetOptions(merge: true));

      if (status == "REJECTED") {
        final Map<String, dynamic> pendingTaskData = {
          ...existingSrData,
          ...existingCareData,
          ...updateData,
          "DOC_ID": requestId,
          "SERVICE_REQUEST_ID": requestId,
          "ID": requestId,
          "ACTIVE_LOG_ID": activeLogId,
          "CALL_TYPE": "SERVICE_REQUEST",
          "CALLED_STATUS": "Pending",
          "CALL_TYPE_STATUS": "REASSIGN",
          "STATUS": "REASSIGN",
          if (smId.isNotEmpty) ...{
            "ASSIGNED_TO": "Sales Manager",
            "ASSIGNED_STAFF_ID": [smId],
            "SALES_MANAGER_ID": smId,
          },
        };
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(requestId)
            .set(pendingTaskData, SetOptions(merge: true));
      }

      // Update local list
      int index = _pendingserviceRequests
          .indexWhere((req) => req.serviceRequestId == requestId);
      if (index != -1) {
        final existing = _pendingserviceRequests[index];
        _pendingserviceRequests[index] = ServiceRequestSalesMan(
          serviceRequestId: existing.serviceRequestId,
          customerId: existing.customerId,
          customerCode: existing.customerCode,
          requestStatus: existing.requestStatus,
          createdDate: existing.createdDate,
          pickedupDate: existing.pickedupDate,
          serviceDate: existing.serviceDate,
          returnDate: existing.returnDate,
          inProgressDate: existing.inProgressDate,
          completedDate: existing.completedDate,
          approvalAwaitDate: existing.approvalAwaitDate,
          postponedDate: existing.postponedDate,
          serviceDateTime: existing.serviceDateTime,
          servicePendingDate: existing.servicePendingDate,
          createdDateMillis: existing.createdDateMillis,
          complaintTitle: existing.complaintTitle,
          complaintDetails: existing.complaintDetails,
          servicePhoto: existing.servicePhoto,
          customerName: existing.customerName,
          customerPhone: existing.customerPhone,
          customerType: existing.customerType,
          buildingname: existing.buildingname,
          buildingno: existing.buildingno,
          routeno: existing.routeno,
          floorno: existing.floorno,
          addedByName: existing.addedByName,
          roomNo: existing.roomNo,
          whatsappnum: existing.whatsappnum,
          email: existing.email,
          location: existing.location,
          street: existing.street,
          mainroad: existing.mainroad,
          salesmanName: existing.salesmanName,
          salesexeutiveName: existing.salesexeutiveName,
          region: existing.region,
          customerPrice: existing.customerPrice,
          deliveryDay: existing.deliveryDay,
          serialNumber: existing.serialNumber,
          charges: existing.charges,
          products: existing.products,
          customerPhoneNumbers: existing.customerPhoneNumbers,
          serviceProductImage: existing.serviceProductImage,
          postponedReason: existing.postponedReason,
          statusDate: existing.statusDate,
          trn: existing.trn,
          finishServiceBy: existing.finishServiceBy,
          spareStatus: existing.spareStatus,
          customerMessage: existing.customerMessage,
          acknowledgmentStatus: status,
        );
      }

      notifyListeners();
    } catch (e) {
      print("Error updating acknowledgment status: $e");
    } finally {
      session.end();
    }
  }

  Future<void> requestServiceRequestStatus(
      String requestId, BuildContext context) async {
    final session = FirestoreLogger.I
        .startSession(functionName: "requestServiceRequestStatus");
    try {
      await db.collection("SERVICE_REQUEST").doc(requestId).update({
        "ACKNOWLEDGMENT_STATUS": 'REQUESTED',
        "REQUEST_STATUS": 'REQUESTED',
        'OUT_SIDE_COOLER_STATUS': 'Pending',
      });
      session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

      // Update local list
      _pendingserviceRequests
          .removeWhere((req) => req.serviceRequestId == requestId);

      notifyListeners();
    } catch (e) {
      print("Error updating acknowledgment status: $e");
    } finally {
      session.end();
    }
  }

  void clearRequestControllers() {
    complaintTitleController.clear();
    complaintDetailsController.clear();
    photoUrlController.clear();
    _serviceRequestPhotoFile = null;
    serviceRequestPhotoNetwork = "";
    setServiceRequestLoad(false);
    setSubmittingRequest(false);
    notifyListeners();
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
  List<ServiceRequestSalesMan> allServiceRequestsList = [];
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
      _returnedRequestsCount +
      _completedRequestsCount +
      _awaitingCustomerApprovalCount;

  int get totalFacilityCount =>
      _pendingServiceRequestsFacilityCount +
      _pickedupserviceRequestsFacilityCount +
      _servicePendingRequestsFacilityCount +
      _inprogressserviceRequestsFacilityCount +
      _postponedserviceRequestsFacilityCount +
      _serviceRequestsFacilityCount +
      _returnedRequestsFacilityCount +
      _completedRequestsFacilityCount;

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

  List<ServiceRequestSalesMan> get serviceRequests => _serviceRequests;

  List<ServiceRequestSalesMan> get returnedRequests => _returnedRequests;

  List<ServiceRequestSalesMan> get allserviceRequests => _allserviceRequests;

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
  int totalServiceProductsCount = 0;
  int totalPendingCount = 0;
  int totalServicedCount = 0;

  // Future<void> fetchServiceRequestCount(String serviceTechRoute, String regionId,) async {
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     // Reset counts
  //     totalServicedCount = 0;
  //     totalPendingCount = 0;
  //     totalServiceProductsCount = 0;
  //
  //     // Base query for the region
  //     var baseQuery = FirebaseFirestore.instance
  //         .collection('SERVICE_REQUEST')
  //         .where('REGION_ID', isEqualTo: regionId);
  //
  //     // Run all aggregation queries in parallel using Future.wait
  //     final results = await Future.wait([
  //       // Pending requests
  //       baseQuery
  //           .where("REQUEST_STATUS", whereIn: ['PICKED_UP','IN_PROGRESS', 'SERVICE_PENDING', 'POSTPONED'])
  //           .count()
  //           .get(),
  //       // Serviced requests
  //       baseQuery
  //           .where("REQUEST_STATUS", whereIn: ['SERVICED','RETURNED_FROM_STORE'])
  //           .count()
  //           .get(),
  //       // Total requests
  //       baseQuery.count().get(),
  //     ]);
  //
  //     // Assign results
  //     totalPendingCount = results[0].count ?? 0;
  //     totalServicedCount = results[1].count ?? 0;
  //     totalServiceProductsCount = results[2].count ?? 0;
  //
  //     debugPrint('Counts -> Pending: $totalPendingCount, Serviced: $totalServicedCount, Total: $totalServiceProductsCount');
  //   } catch (e) {
  //     debugPrint('Error fetching service request counts: $e');
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

// Add these as class members
  StreamSubscription<QuerySnapshot>? _pendingSubscription;
  StreamSubscription<QuerySnapshot>? _servicedSubscription;
  StreamSubscription<QuerySnapshot>? _totalSubscription;

  Future<void> fetchServiceRequestCount(
      String serviceTechRoute, String regionId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Cancel existing subscriptions if any
      await _cancelSubscriptions();

      // Reset counts
      totalServicedCount = 0;
      totalPendingCount = 0;
      totalServiceProductsCount = 0;

      // Base query for the region
      var baseQuery = FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .where("REQUEST_STATUS", whereIn: [
            'IN_PROGRESS',
            'SERVICE_PENDING',
            'POSTPONED',
            'SERVICED',
            'RETURNED_FROM_STORE'
          ])
          .where('REGION_ID', isEqualTo: regionId)
          .limit(100);

      // Subscribe to all requests in real-time and calculate pending/serviced counts in Dart client-side
      _totalSubscription = baseQuery.snapshots().listen((snapshot) {
        int pending = 0;
        int serviced = 0;

        for (var doc in snapshot.docs) {
          final data = doc.data();
          final status = data['REQUEST_STATUS'] ?? '';
          if (['PICKED_UP', 'IN_PROGRESS', 'SERVICE_PENDING', 'POSTPONED']
              .contains(status)) {
            pending++;
          } else if (['SERVICED', 'RETURNED_FROM_STORE'].contains(status)) {
            serviced++;
          }
        }

        totalPendingCount = pending;
        totalServicedCount = serviced;
        totalServiceProductsCount = snapshot.size;

        notifyListeners();
        debugPrint(
            'Counts updated -> Pending: $totalPendingCount, Serviced: $totalServicedCount, Total: $totalServiceProductsCount');
      }, onError: (e) {
        debugPrint('Error in consolidated count stream: $e');
      });
    } catch (e) {
      debugPrint('Error setting up service request count stream: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

// Helper method to cancel subscriptions
  Future<void> _cancelSubscriptions() async {
    await _pendingSubscription?.cancel();
    await _servicedSubscription?.cancel();
    await _totalSubscription?.cancel();

    _pendingSubscription = null;
    _servicedSubscription = null;
    _totalSubscription = null;
  }

  List<String> allRoutes = ["All"];
  List<String> routeNumbers = ["All"];
  List<String> routeNumber = ["Select Route"];

  Future<void> getRouteNumbers(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbers',
    );
    print(region + "ddddddddddd");
    if (region.trim().isEmpty) {
      debugPrint("⚠️ Skipping route fetch: empty region");
      return;
    }

    final snapshot = await db
        .collection('ROUTES')
        .where('REGION_NAME', isEqualTo: region.trim())
        .get();
    session.trackRead('ROUTES', 'query', snapshot.docs.length);

    final routes = <String>{};
    for (final doc in snapshot.docs) {
      final no = doc.data()['ROUTE_NO'];
      if (no != null) routes.add(no.toString());
    }

    routeNumbers
      ..clear()
      ..addAll(['All', ...routes.toList()..sort()]);

    debugPrint('✅ routeNumbers = $routeNumbers');
    notifyListeners();
    session.end();
  }

  Future<void> pickUpServiceRequest(
    String requestId,
    String serialNumber,
    ServiceProductModel products,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'pickUpServiceRequest',
    );
    print("Picking up service request: $requestId with serial: $serialNumber");
    // Update local list
    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'PICKED_UP';
      allServiceRequests
          .removeAt(index); // faster than removeWhere since index known
      notifyListeners();
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    // Update SERVICE_REQUEST document
    await db.collection('SERVICE_REQUEST').doc(requestId).set({
      'SALE_TYPE': products.plans,
      'REQUEST_STATUS': 'PICKED_UP',
      'SERIAL_NUMBER': serialNumber,
      'PRODUCTS': products.toMap(),
      'PICKED_UP_TIMESTAMP': FieldValue.serverTimestamp(),
      'PICKED_UP_ID': userId,
      'PICKED_UP_BY': userName,
      'PICKED_UP_PHONE': userPhone,
      'STATUS_DATE': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc', 1);

    // Update SERIAL_NUMBER collection
    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNumber)
        .limit(1) // optimization, we only need first match
        .get();
    session.trackRead('SERIAL_NUMBER', 'query', querySnapshot.docs.length);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        "STATUS": "PICKED_UP",
        "STATUS_DATE": FieldValue.serverTimestamp(),
        "PICKED_UP_TIMESTAMP": FieldValue.serverTimestamp(),
        'PICKED_UP_ID': userId,
        'PICKED_UP_BY': userName,
        'PICKED_UP_PHONE': userPhone,
      }, SetOptions(merge: true));
      session.trackWrite('SERIAL_NUMBER', 'doc', 1);
    }
    session.end();
  }

  addExtraAgreementFromServiceRequest(
      BuildContext context,
      String customerId,
      String userID,
      String userName,
      String userPhone,
      String serviceRequestId) async {
    // Fetch customer details from CUSTOMERS collection
    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(customerId).get();

    if (!customerDoc.exists) {
      print("Customer with ID $customerId not found.");
      return; // Exit if customer does not exist
    }

    // Extract customer data
    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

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
    serviceAgreementMap["ADDED_BY_DATE_MILLIS"] =
        DateTime.now().millisecondsSinceEpoch;
    serviceAgreementMap["CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE"] =
        customerData["CUSTOMER_PHONE"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE_NUMBERS"] =
        customerData["CUSTOMER_PHONE_NUMBERS"] ?? '';
    serviceAgreementMap["EMAIL_ID"] = customerData["EMAIL_ID"] ?? '';
    serviceAgreementMap["BACHELOR"] = customerData["BACHELOR"] ?? '';
    serviceAgreementMap["WHATSAPP_NUMBER"] =
        customerData["WHATSAPP_NUMBER"] ?? '';
    serviceAgreementMap["REGION"] = customerData["REGION"] ?? '';
    serviceAgreementMap["REGION_ID"] = customerData["REGION_ID"] ?? '';
    serviceAgreementMap["ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? '';
    serviceAgreementMap["STREET_NAME"] = customerData["STREET_NAME"] ?? '';
    serviceAgreementMap["MAIN_ROAD"] = customerData["MAIN_ROAD"] ?? '';
    serviceAgreementMap["LAND_MARK"] = customerData["LAND_MARK"] ?? '';
    serviceAgreementMap["BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? '';
    serviceAgreementMap["BUILDING_NUMBER"] =
        customerData["BUILDING_NUMBER"] ?? '';
    serviceAgreementMap["BUILDING_ID"] = customerData["BUILDING_ID"] ?? '';
    serviceAgreementMap["SECTION"] = customerData["SECTION"] ?? '';
    serviceAgreementMap["REQUIRED_BOTTLES"] =
        customerData["REQUIRED_BOTTLES"] ?? '';
    serviceAgreementMap["FLOOR"] = customerData["FLOOR"] ?? '';
    serviceAgreementMap["ROOM_NUMBER"] = customerData["ROOM_NUMBER"] ?? '';
    serviceAgreementMap["REMARKS"] = customerData["REMARKS"] ?? '';
    serviceAgreementMap["DELIVERY_DAY"] = customerData["DELIVERY_DAY"] ?? '';
    serviceAgreementMap["LOCATION"] = customerData["LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_PRICE"] =
        customerData["CUSTOMER_PRICE"] ?? '';
    serviceAgreementMap["LATITUDE"] = customerData["LATITUDE"] ?? '';
    serviceAgreementMap["LONGITUDE"] = customerData["LONGITUDE"] ?? '';
    serviceAgreementMap["BUILDING_LOCATION"] =
        customerData["BUILDING_LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_CATEGORY"] =
        customerData["CUSTOMER_CATEGORY"] ?? '';
    serviceAgreementMap["SERVICE_REQUESTID"] = serviceRequestId;
    serviceAgreementMap["AGREEMENT_TYPE"] = 'EXTRA';
    serviceAgreementMap["AGREEMENT_ID"] = ('EX$customerId');
    if (customerData.containsKey("ORDERED_PRODUCTS")) {
      serviceAgreementMap["ORDERED_PRODUCTS"] =
          customerData["ORDERED_PRODUCTS"] ?? {};
    }
    if (customerData.containsKey("FIVE_GALLON_BOTTLE")) {
      serviceAgreementMap["FIVE_GALLON_BOTTLE"] =
          customerData["FIVE_GALLON_BOTTLE"] ?? {};
    }
    if (customerData.containsKey("PRODUCTS")) {
      serviceAgreementMap["PRODUCTS"] = customerData["PRODUCTS"] ?? {};
    }
    String refName = (customerData["REFERAL_BY_NAME"] ?? "").toString().trim();
    if (refName.isEmpty) {
      refName = (customerData["ADDED_BY_NAME"] ?? "").toString().trim();
    }
    String refStaffType =
        (customerData["REFERAL_BY_STAFF_TYPE"] ?? "").toString().trim();
    if (refStaffType.isEmpty) {
      refStaffType = (customerData["ADDED_ADMIN_TYPE"] ?? "").toString().trim();
    }
    serviceAgreementMap["REFERAL_BY_NAME"] = refName;
    serviceAgreementMap["REFERAL_BY_STAFF_TYPE"] = refStaffType;

    print('customerId is snackbar $customerId');
    await db
        .collection("SERVICE_AGREEMENTS")
        .doc('EX$customerId')
        .set(serviceAgreementMap, SetOptions(merge: true));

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
    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(customerId).get();

    if (!customerDoc.exists) {
      print("Customer with ID $customerId not found.");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Customer with ID $customerId not found.")),
      );
      return; // Exit if customer does not exist
    }

    // Extract customer data
    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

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
    serviceAgreementMap["ADDED_BY_DATE_MILLIS"] =
        DateTime.now().millisecondsSinceEpoch;
    serviceAgreementMap["CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE"] =
        customerData["CUSTOMER_PHONE"] ?? '';
    serviceAgreementMap["CUSTOMER_PHONE_NUMBERS"] =
        customerData["CUSTOMER_PHONE_NUMBERS"] ?? '';
    serviceAgreementMap["EMAIL_ID"] = customerData["EMAIL_ID"] ?? '';
    serviceAgreementMap["BACHELOR"] = customerData["BACHELOR"] ?? '';
    serviceAgreementMap["WHATSAPP_NUMBER"] =
        customerData["WHATSAPP_NUMBER"] ?? '';
    serviceAgreementMap["REGION"] = customerData["REGION"] ?? '';
    serviceAgreementMap["REGION_ID"] = customerData["REGION_ID"] ?? '';
    serviceAgreementMap["ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? '';
    serviceAgreementMap["STREET_NAME"] = customerData["STREET_NAME"] ?? '';
    serviceAgreementMap["MAIN_ROAD"] = customerData["MAIN_ROAD"] ?? '';
    serviceAgreementMap["LAND_MARK"] = customerData["LAND_MARK"] ?? '';
    serviceAgreementMap["BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? '';
    serviceAgreementMap["BUILDING_NUMBER"] =
        customerData["BUILDING_NUMBER"] ?? '';
    serviceAgreementMap["BUILDING_ID"] = customerData["BUILDING_ID"] ?? '';
    serviceAgreementMap["SECTION"] = customerData["SECTION"] ?? '';
    serviceAgreementMap["REQUIRED_BOTTLES"] =
        customerData["REQUIRED_BOTTLES"] ?? '';
    serviceAgreementMap["FLOOR"] = customerData["FLOOR"] ?? '';
    serviceAgreementMap["ROOM_NUMBER"] = customerData["ROOM_NUMBER"] ?? '';
    serviceAgreementMap["REMARKS"] = customerData["REMARKS"] ?? '';
    serviceAgreementMap["DELIVERY_DAY"] = customerData["DELIVERY_DAY"] ?? '';
    serviceAgreementMap["LOCATION"] = customerData["LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_PRICE"] =
        customerData["CUSTOMER_PRICE"] ?? '';
    serviceAgreementMap["LATITUDE"] = customerData["LATITUDE"] ?? '';
    serviceAgreementMap["LONGITUDE"] = customerData["LONGITUDE"] ?? '';
    serviceAgreementMap["BUILDING_LOCATION"] =
        customerData["BUILDING_LOCATION"] ?? '';
    serviceAgreementMap["CUSTOMER_CATEGORY"] =
        customerData["CUSTOMER_CATEGORY"] ?? '';
    serviceAgreementMap["SERVICE_REQUESTID"] = serviceRequestId;
    serviceAgreementMap["AGREEMENT_TYPE"] = 'RETURN';
    serviceAgreementMap["AGREEMENT_ID"] = 'Rt$customerId';
    serviceAgreementMap["SERVICE_PICK_UP"] = "NO";
    serviceAgreementMap["SERVICE_PICK_UP_DATE"] = DateTime.now();

    if (customerData.containsKey("ORDERED_PRODUCTS")) {
      serviceAgreementMap["ORDERED_PRODUCTS"] =
          customerData["ORDERED_PRODUCTS"] ?? {};
    }
    if (customerData.containsKey("FIVE_GALLON_BOTTLE")) {
      // serviceAgreementMap["FIVE_GALLON_BOTTLE"] = customerData["FIVE_GALLON_BOTTLE"] ?? {};
    }
    if (customerData.containsKey("PRODUCTS")) {
      serviceAgreementMap["PRODUCTS"] = customerData["PRODUCTS"] ?? {};
    }
    String returnRefName =
        (customerData["REFERAL_BY_NAME"] ?? "").toString().trim();
    if (returnRefName.isEmpty) {
      returnRefName = (customerData["ADDED_BY_NAME"] ?? "").toString().trim();
    }
    String returnRefStaffType =
        (customerData["REFERAL_BY_STAFF_TYPE"] ?? "").toString().trim();
    if (returnRefStaffType.isEmpty) {
      returnRefStaffType =
          (customerData["ADDED_ADMIN_TYPE"] ?? "").toString().trim();
    }
    serviceAgreementMap["REFERAL_BY_NAME"] = returnRefName;
    serviceAgreementMap["REFERAL_BY_STAFF_TYPE"] = returnRefStaffType;

    print('customerId is snackbar $customerId');
    try {
      // await db.collection("SERVICE_AGREEMENTS").doc('Rt$customerId').set(serviceAgreementMap, SetOptions(merge: true));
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'standByServiceRequest',
    );
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'STAND_BY',
      'STAND_BY_TIMESTAMP': FieldValue.serverTimestamp(), // optional
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
    session.end();
  }

  Future<void> returnedServiceRequest(String requestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'returnedServiceRequest',
    );
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURN_PRODUCT_STANDBY',
      'RETURN_PRODUCT_STANDBY_TIMESTAMP':
          FieldValue.serverTimestamp(), // optional
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
    session.end();
  }

  Future<void> pendingServicedRequest(
      String requestId, String serialNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'pendingServicedRequest',
    );
    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'SERVICE_PENDING';
      allServiceRequests[index].statusDate = Timestamp.now();
      allServiceRequests
          .removeAt(index); // faster than removeWhere since index known
      notifyListeners();
    }
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'SERVICE_PENDING',
      'PENDING_USER_ID': userId,
      'PENDING_USER_NAME': userName,
      'PENDING_USER_PHONE': userPhone,
      'PENDING_TIMESTAMP': FieldValue.serverTimestamp(),
      'STATUS_DATE': FieldValue.serverTimestamp(),
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

    final querySnapShot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNumber)
        .get();
    session.trackRead('SERIAL_NUMBER', 'query', querySnapShot.docs.length);
    if (querySnapShot.docs.isNotEmpty) {
      db.collection("SERIAL_NUMBER").doc(querySnapShot.docs.first.id).set({
        "STATUS": "SERVICE_PENDING",
        'PENDING_TIMESTAMP': FieldValue.serverTimestamp()
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);
    }
    _pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _pendingServiceRequestsCount = _pendingserviceRequests.length;

    notifyListeners();
    session.end();
  }

  Future<void> inProgressRequest(
    String requestId,
    String serialNumber,
    DateTime eta,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'inProgressRequest',
    );
    // ── Update local list ──
    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'IN_PROGRESS';
      allServiceRequests[index].inProgressDate = Timestamp.fromDate(eta);
      allServiceRequests[index].serviceDate = Timestamp.fromDate(eta);
      allServiceRequests[index].statusDate = Timestamp.fromDate(eta);
      allServiceRequests.removeWhere((r) => r.serviceRequestId == requestId);
      notifyListeners();
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    final technicianRegionId = prefs.getString('regionId') ?? '';

    // ── Update SERVICE_REQUEST document ──
    await db.collection('SERVICE_REQUEST').doc(requestId).set({
      'REQUEST_STATUS': 'IN_PROGRESS',
      'IN_PROGRESS_USER_ID': userId,
      'IN_PROGRESS_USER_NAME': userName,
      'IN_PROGRESS_USER_PHONE': userPhone,
      'INPROGRESS_TIMESTAMP': FieldValue.serverTimestamp(),
      'ESTIMATED_SERVICE_DATE_TIME': Timestamp.fromDate(eta),
      'STATUS_DATE': Timestamp.fromDate(eta),
      'SERVICE_AMOUNT': serviceAmountController.text.trim(),
      'AMOUNT_DESCRIPTION': serviceDescriptionController.text.trim(),
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc', 1);
    print("✅ SERVICE_REQUEST updated to IN_PROGRESS: $requestId");

    // ── Update SERIAL_NUMBER collection ──
    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNumber)
        .limit(1)
        .get();
    session.trackRead('SERIAL_NUMBER', 'query', querySnapshot.docs.length);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        "STATUS": "IN_PROGRESS",
        "INPROGRESS_TIMESTAMP": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite('SERIAL_NUMBER', 'doc', 1);
      print("✅ SERIAL_NUMBER updated: $docId");
    }

    // ── SPARE_PARTS sub-collection → SPARE_SALE add + stock deduct ──
    print("🔍 Checking SPARE_PARTS sub-collection for requestId: $requestId");

    final sparePartsSnapshot = await db
        .collection("SERVICE_REQUEST")
        .doc(requestId)
        .collection("SPARE_PARTS")
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', sparePartsSnapshot.size);

    print("🔍 SPARE_PARTS docs found: ${sparePartsSnapshot.docs.length}");

    // Collect spare parts used in this request for stock deduction
    final List<Map<String, dynamic>> usedSpareParts = [];

    for (final sparePartDoc in sparePartsSnapshot.docs) {
      final sparePartId = sparePartDoc.id;
      final sparePartData = sparePartDoc.data();

      print("──────────────────────────────────────");
      print("📦 SPARE_PARTS doc: $sparePartId");
      print("   data: $sparePartData");

      // ── Fetch SPARE_SALE sub-collection inside this SPARE_PARTS doc ──
      final spareSaleSnapshot = await db
          .collection("SERVICE_REQUEST")
          .doc(requestId)
          .collection("SPARE_PARTS")
          .doc(sparePartId)
          .collection("SPARE_SALE")
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', spareSaleSnapshot.size);

      print("   SPARE_SALE docs found: ${spareSaleSnapshot.docs.length}");

      // ── Calculate total quantity from all SPARE_SALE docs ──
      int totalQty = 0;
      for (final spareSaleDoc in spareSaleSnapshot.docs) {
        final saleData = spareSaleDoc.data();
        final qty = (saleData['QUANTITY'] ?? 0) as int;
        totalQty += qty;

        print("   📄 SPARE_SALE doc: ${spareSaleDoc.id}");
        print("      PRODUCT_ID  : ${saleData['PRODUCT_ID']}");
        print("      PRODUCT_NAME: ${saleData['PRODUCT_NAME']}");
        print("      QUANTITY    : $qty");
      }

      if (totalQty > 0) {
        print(
            "   ✅ Total QUANTITY for $sparePartId: $totalQty → deducting stock");

        usedSpareParts.add({
          'PRODUCT_ID': sparePartId,
          'PRODUCT_NAME': sparePartData['PRODUCT_NAME'] ?? '',
          'QUANTITY': totalQty,
        });
      } else {
        print("   ⚠️ No SPARE_SALE found or quantity is 0 for: $sparePartId");
      }

      print("──────────────────────────────────────");
    }

    // ── Deduct stock for used spare parts ──
    // if (usedSpareParts.isNotEmpty) {
    //   print("🔧 Deducting stock for ${usedSpareParts.length} spare parts...");
    //   await _deductSparePartsStock(
    //     spareParts: usedSpareParts,
    //     technicianRegionId: technicianRegionId,
    //     currentRequestId: requestId,
    //   );
    //   print("✅ Stock deduction complete.");
    // } else {
    //   print("ℹ️ No spare parts to deduct stock for.");
    // }

    notifyListeners();
    session.end();
  }

  // bool isSparePartsRequested = false;

  // void setSparePartsRequested(bool value) {
  //   isSparePartsRequested = value;
  //   notifyListeners();
  // }
  bool _isSparePartsRejected = false;
  Future<String> checkSparePartsStatus(String requestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkSparePartsStatus',
    );
    try {
      // Reset flags before fetching to avoid showing old data
      _isSparePartsRequested = false;
      _isSparePartsRejected = false;
      _isSparePartsApproved = false;

      final doc = await FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .doc(requestId)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', 1);

      final spareStatus = doc.data()?['SPARE_STATUS'] ?? '';
      print("Fetched Status from DB: $spareStatus");

      // ✅ Set the "Requested" flag if any spare process has started
      if (spareStatus == 'Pending' ||
          spareStatus == 'Approved' ||
          spareStatus == 'Rejected') {
        _isSparePartsRequested = true;
      }

      // ✅ Specifically set the Rejected flag
      if (spareStatus == 'Rejected') {
        _isSparePartsRejected = true;
      }

      if (spareStatus == 'Approved') {
        _isSparePartsApproved = true;
      }

      notifyListeners(); // 📢 This triggers the UI rebuild
      return spareStatus;
    } catch (e) {
      print("❌ Error: $e");
      return '';
    } finally {
      session.end();
    }
  }

  Future<void> requestForSpareParts(String requestId, DateTime eta,
      List<MapEntry<techProductModel, int>> selectedSpareParts,
      {String serviceAmount = '', String amountDescription = ''}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'requestForSpareParts',
    );
    print("🚀 START: requestForSpareParts | ID: $requestId");

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";

    final existingDoc =
        await db.collection('SERVICE_REQUEST').doc(requestId).get();
    session.trackRead('SERVICE_REQUEST', 'query', 1);
    final existingList =
        existingDoc.data()?['SPARE_PARTS_LIST'] as List<dynamic>? ?? [];

    // 1. Convert current selection to a map for easy lookup
    final selectedMap = {
      for (var entry in selectedSpareParts)
        entry.key.productId.toString(): {
          'qty': entry.value,
          'name': entry.key.productName,
          'price': entry.key.price,
        }
    };

    final processedPreserved = existingList.map((e) {
      final item = Map<String, dynamic>.from(e as Map);
      final pid = (item['PRODUCT_ID'] ?? '').toString();

      if (selectedMap.containsKey(pid)) {
        final oldQty = item['REQUESTED_QUANTITY'] as int? ?? 0;
        final newQtyFromUI = selectedMap[pid]!['qty'] as int;

        print(
            "🔄 Adding Qty for $pid: $oldQty + $newQtyFromUI = ${oldQty + newQtyFromUI}");

        return {
          ...item,
          'REQUESTED_QUANTITY': oldQty + newQtyFromUI,
          'SPARE_STATUS': 'Pending',
          if ((item['PRICE'] == null || item['PRICE'] == 0) &&
              (selectedMap[pid]!['price'] as double? ?? 0.0) > 0)
            'PRICE': selectedMap[pid]!['price'],
        };
      }
      return item;
    }).toList();

    final existingIds =
        processedPreserved.map((e) => e['PRODUCT_ID'].toString()).toSet();

    final newParts = selectedSpareParts
        .where((entry) => !existingIds.contains(entry.key.productId.toString()))
        .map((entry) => {
              'PRODUCT_ID': entry.key.productId.toString(),
              'PRODUCT_NAME': entry.key.productName,
              'REQUESTED_QUANTITY': entry.value,
              'SPARE_STATUS': 'Pending',
              'PRICE': entry.key.price,
            })
        .toList();

    final finalList = [...processedPreserved, ...newParts];

    final effectiveAmount = serviceAmount.trim().isNotEmpty
        ? serviceAmount.trim()
        : serviceAmountController.text.trim();
    final effectiveDesc = amountDescription.trim().isNotEmpty
        ? amountDescription.trim()
        : serviceDescriptionController.text.trim();

    final hasPending =
        finalList.any((item) => item['SPARE_STATUS'] == 'Pending') ||
            effectiveAmount.isNotEmpty;

    await db.collection('SERVICE_REQUEST').doc(requestId).set({
      'SPARE_STATUS': hasPending ? 'Pending' : 'Approved',
      'SPARE_REQUESTED_BY': userName,
      'SPARE_REQUESTED_BY_ID': userId,
      'SPARE_REQUEST_DATE': Timestamp.fromDate(eta),
      'SPARE_PARTS_LIST': finalList,
      if (effectiveAmount.isNotEmpty) 'SERVICE_AMOUNT': effectiveAmount,
      if (effectiveDesc.isNotEmpty) 'AMOUNT_DESCRIPTION': effectiveDesc,
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc', 1);

    print(
        "✅ SUCCESS: 5+3 logic applied. Final Status: ${hasPending ? 'Pending' : 'Approved'}");

    _isSparePartsRequested = true;
    notifyListeners();
    session.end();
  }

  Future<void> awaitApprovalRequest(String requestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'awaitApprovalRequest',
    );
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'APPROVAL WAITING',
      'APPROVALREQUEST_TIME': FieldValue.serverTimestamp(),
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

    _servicePendingRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _servicePendingRequestsCount = _servicePendingRequests.length;

    // ── Spare Parts Stock Deduction ──
    final prefs = await SharedPreferences.getInstance();
    final technicianRegionId = prefs.getString('regionId') ?? '';

    final sparePartsSnapshot = await db
        .collection("SERVICE_REQUEST")
        .doc(requestId)
        .collection("SPARE_PARTS")
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', sparePartsSnapshot.size);

    final List<Map<String, dynamic>> usedSpareParts = [];

    for (final sparePartDoc in sparePartsSnapshot.docs) {
      final sparePartId = sparePartDoc.id;
      final sparePartData = sparePartDoc.data();

      final spareSaleSnapshot = await db
          .collection("SERVICE_REQUEST")
          .doc(requestId)
          .collection("SPARE_PARTS")
          .doc(sparePartId)
          .collection("SPARE_SALE")
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', spareSaleSnapshot.size);

      int totalQty = 0;
      for (final spareSaleDoc in spareSaleSnapshot.docs) {
        totalQty += (spareSaleDoc.data()['QUANTITY'] ?? 0) as int;
      }

      if (totalQty > 0) {
        usedSpareParts.add({
          'PRODUCT_ID': sparePartId,
          'PRODUCT_NAME': sparePartData['PRODUCT_NAME'] ?? '',
          'QUANTITY': totalQty,
        });
      }
    }

    if (usedSpareParts.isNotEmpty) {
      await ServiceTechProvider().deductSparePartsStock(
        spareParts: usedSpareParts,
        technicianRegionId: technicianRegionId,
        currentRequestId: requestId,
      );
      print("✅ Stock deducted from awaitApprovalRequest");
    }

    notifyListeners();
    session.end();
  }

  Future<void> postponedRequest(
    String requestId,
    DateTime eta,
    String reason,
    String serialNumber,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'postponedRequest',
    );
    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'POSTPONED';
      allServiceRequests[index].postponedDate = Timestamp.fromDate(eta);
      allServiceRequests.removeWhere((r) => r.serviceRequestId == requestId);
      notifyListeners();
    }
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    // Update SERVICE_REQUEST document
    await db.collection('SERVICE_REQUEST').doc(requestId).set({
      'REQUEST_STATUS': 'POSTPONED',
      'POSTPONED_REASON': reason,
      'POSTPONED_USER_ID': userId,
      'POSTPONED_USER_NAME': userName,
      'POSTPONED_USER_PHONE': userPhone,
      'POSTPONED_DATE_TIME':
          FieldValue.serverTimestamp(), // record when it was postponed
      'POSTPONED_TIME': Timestamp.fromDate(eta), // actual postponed ETA
      'STATUS_DATE': Timestamp.fromDate(eta), // actual postponed ETA
      // 'ESTIMATED_SERVICE_TIME': Timestamp.fromDate(eta), // optional if needed later
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc', 1);

    // Update SERIAL_NUMBER collection
    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNumber)
        .limit(1) // optimization: only need one
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        "STATUS": "POSTPONED",
        "POSTPONED_TIME": Timestamp.fromDate(eta),
        "STATUS_DATE": Timestamp.fromDate(eta),
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc');
    }
    session.end();
  }

  Future<void> servicedRequest(
    String requestId,
    String serialNo,
    String amount, // ✅
    String description,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'servicedRequest',
    );
    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'SERVICED';
      allServiceRequests[index].statusDate = Timestamp.now();
      allServiceRequests.removeWhere((r) => r.serviceRequestId == requestId);
      notifyListeners();
    }
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    final technicianRegionId = prefs.getString('regionId') ?? '';

    final Map<String, dynamic> updateData = {
      'REQUEST_STATUS': 'SERVICED',
      'SERVICED_USER_ID': userId,
      'SERVICED_USER_NAME': userName,
      'SERVICED_USER_PHONE': userPhone,
      'SERVICE_TIME': FieldValue.serverTimestamp(),
      'STATUS_DATE': FieldValue.serverTimestamp(),
    };

    if (amount.trim().isNotEmpty) {
      updateData['SERVICE_AMOUNT'] = amount.trim();
    }
    if (description.trim().isNotEmpty) {
      updateData['AMOUNT_DESCRIPTION'] = description.trim();
    }
    await db
        .collection('SERVICE_REQUEST')
        .doc(requestId)
        .set(updateData, SetOptions(merge: true));
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);
    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNo)
        .limit(1) // optimization: only need one
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        'REQUEST_STATUS': 'SERVICED',
        'SERVICE_TIME': FieldValue.serverTimestamp(),
        'STATUS_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc');
    }
    final sparePartsSnapshot = await db
        .collection("SERVICE_REQUEST")
        .doc(requestId)
        .collection("SPARE_PARTS")
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', sparePartsSnapshot.size);

    final List<Map<String, dynamic>> usedSpareParts = [];

    for (final sparePartDoc in sparePartsSnapshot.docs) {
      final sparePartId = sparePartDoc.id;
      final sparePartData = sparePartDoc.data();

      final spareSaleSnapshot = await db
          .collection("SERVICE_REQUEST")
          .doc(requestId)
          .collection("SPARE_PARTS")
          .doc(sparePartId)
          .collection("SPARE_SALE")
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', spareSaleSnapshot.size);

      int totalQty = 0;
      for (final spareSaleDoc in spareSaleSnapshot.docs) {
        final qty = (spareSaleDoc.data()['QUANTITY'] ?? 0) as int;
        totalQty += qty;
      }

      if (totalQty > 0) {
        usedSpareParts.add({
          'PRODUCT_ID': sparePartId,
          'PRODUCT_NAME': sparePartData['PRODUCT_NAME'] ?? '',
          'QUANTITY': totalQty,
        });
      }
    }

    // if (usedSpareParts.isNotEmpty) {
    //   await _deductSparePartsStock(
    //     spareParts: usedSpareParts,
    //     technicianRegionId: technicianRegionId,
    //     currentRequestId: requestId,
    //   );
    // }

    notifyListeners();
    session.end();
  }

  Future<void> returnedFromStore(String requestId, String serialNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'returnedFromStore',
    );
    print("Returning request $requestId with serial $serialNo");
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURNED_FROM_STORE',
      'RETURNED_USER_ID': userId,
      'RETURNED_USER_NAME': userName,
      'RETURNED_USER_PHONE': userPhone,
      'RETURNED_TIME': FieldValue.serverTimestamp(),
      'STATUS_DATE': FieldValue.serverTimestamp(),
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNo)
        .limit(1) // optimization: only need one
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        "STATUS": "RETURNED_FROM_STORE",
        'RETURNED_TIME': FieldValue.serverTimestamp(),
        'STATUS_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);
    }
    final serviceRequestDoc =
        await db.collection('SERVICE_REQUEST').doc(requestId).get();
    session.trackRead('SERVICE_REQUEST', 'query', 1);

    if (serviceRequestDoc.exists) {
      final serviceData = serviceRequestDoc.data() as Map<String, dynamic>;
      final String routeNumber = serviceData['ROUTE_NUMBER'] ?? '';
      final String regionId = serviceData['REGION_ID'] ?? '';
      final String customerId = serviceData['CUSTOMER_ID'] ?? '';
      final String customerName = serviceData['CUSTOMER_NAME'] ?? '';

      final String servicedProductId = '1771058873499';
      final String servicedProductName = 'Serviced Hot and Cool Dispenser';
      final String servicedProductCategory = 'Accessories';
      final String productCategoryId = '1739006945144';
      final int quantity = 1;
      Timestamp getUAETimestamp() {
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
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final billId = 'SR_$transferId';
      final Map<String, dynamic> serviceReturnData = {
        'BILL_ID': billId,
        'TRANSFER_ID': transferId,
        'TRANSFER_TYPE': 'SERVICE_RETURN',
        'ROUTE_NUMBER': routeNumber,
        'REGION_ID': regionId,
        'ADDED_BY_ID': userId,
        'ADDED_BY_NAME': userName,
        'ADDED_BY_PHONE': userPhone,
        'ADDED_BY_DESIGNATION': 'SERVICE TECHNICIAN',
        'ADDED_BY_DATE': addedDate,
        'SERVICE_REQUEST_ID': requestId,
        'SERIAL_NUMBER': serialNo,
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'OTHER_PRODUCTS': [
          {
            'productId': servicedProductId,
            'productName': servicedProductName,
            'productCategory': servicedProductCategory,
            'productCategory_id': productCategoryId,
            'quantity': quantity,
          }
        ],
      };

      await db.collection('STOCK_TRANSFER').doc(billId).set(serviceReturnData);
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);
      await db.collection('BILLS').doc(billId).set(serviceReturnData);
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);
    }

    pendingserviceRequests.removeWhere((r) => r.serviceRequestId == requestId);

    notifyListeners();
    session.end();
  }

  int quantity = 1;

  late final int damageQty = quantity;

  Future<void> submitDamagedRequest(
    String requestId,
    String serialNumber,
    String damageReason,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'submitDamagedRequest',
    );
    print("=== submitDamagedRequest START ===");
    print("requestId: $requestId");
    print("serialNumber: $serialNumber");
    print("damageReason: $damageReason");

    final index =
        allServiceRequests.indexWhere((e) => e.serviceRequestId == requestId);
    if (index != -1) {
      allServiceRequests[index].requestStatus = 'DAMAGE';
      allServiceRequests.removeWhere((r) => r.serviceRequestId == requestId);
      notifyListeners();
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? "Unknown";
    final userName = prefs.getString('userName') ?? "Unknown";
    final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
    print("userId: $userId | userName: $userName | userPhone: $userPhone");

    final now = FieldValue.serverTimestamp();

    // ─── 1. Update SERVICE_REQUEST ───────────────────────────────
    print("--- 1. Updating SERVICE_REQUEST doc: $requestId ---");
    await db.collection('SERVICE_REQUEST').doc(requestId).set({
      'REQUEST_STATUS': 'DAMAGE',
      'DAMAGE_USER_ID': userId,
      'DAMAGE_USER_NAME': userName,
      'DAMAGE_USER_PHONE': userPhone,
      'DAMAGE_TIME': now,
      'DAMAGE_DATE': now,
      'STATUS_DATE': now,
      'DAMAGE_REASON': damageReason,
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc', 1);
    print("SERVICE_REQUEST/$requestId updated ✅");

    // ─── 2. Update SERIAL_NUMBER ─────────────────────────────────
    print("--- 2. Fetching SERIAL_NUMBER for: $serialNumber ---");
    final querySnapshot = await db
        .collection("SERIAL_NUMBER")
        .where("SERIAL_NUMBER", isEqualTo: serialNumber)
        .limit(1)
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;
      print("SERIAL_NUMBER doc found: $docId");
      await db.collection("SERIAL_NUMBER").doc(docId).set({
        "STATUS": "DAMAGE",
        'DAMAGE_TIME': now,
        'DAMAGE_DATE': now,
        'STATUS_DATE': now,
        'DAMAGE_REASON': damageReason,
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc', 1);
      print("SERIAL_NUMBER/$docId updated ✅");
    } else {
      print("SERIAL_NUMBER not found for: $serialNumber ❌");
    }

    // ─── 3. STOCK_TRANSFER + BILLS ───────────────────────────────
    print("--- 3. Fetching SERVICE_REQUEST doc for bill data ---");
    final serviceRequestDoc =
        await db.collection('SERVICE_REQUEST').doc(requestId).get();
    session.trackRead('SERVICE_REQUEST', 'query', 1);

    if (serviceRequestDoc.exists) {
      final serviceData = serviceRequestDoc.data() as Map<String, dynamic>;
      // final String routeNumber = serviceData['ROUTE_NUMBER'] ?? '';
      final String regionId = serviceData['REGION_ID'] ?? '';
      final String customerId = serviceData['CUSTOMER_ID'] ?? '';
      final String customerName = serviceData['CUSTOMER_NAME'] ?? '';
      print("routeNumber: $routeNumber | regionId: $regionId");
      print("customerId: $customerId | customerName: $customerName");

      const String damagedProductId = '1771058711948';
      const String damagedProductName = 'Damaged Hot and Cool Dispenser';
      const String damagedProductCategory = 'Accessories';
      const String productCategoryId = '1739006945144';
      const int quantity = 1;

      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final billId = 'SR_$transferId';
      print("Generated billId: $billId | transferId: $transferId");

      final Map<String, dynamic> damageData = {
        'BILL_ID': billId,
        'TRANSFER_ID': transferId,
        'TRANSFER_TYPE': 'DAMAGE',
        'ROUTE_NUMBER': '',
        'REGION_ID': regionId,
        'ADDED_BY_ID': userId,
        'ADDED_BY_NAME': userName,
        'ADDED_BY_PHONE': userPhone,
        'ADDED_BY_DESIGNATION': 'SERVICE TECHNICIAN',
        'ADDED_BY_DATE': now,
        'SERVICE_REQUEST_ID': requestId,
        'SERIAL_NUMBER': serialNumber,
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'DAMAGE_REASON': damageReason,
        'OTHER_PRODUCTS': [
          {
            'productId': damagedProductId,
            'productName': damagedProductName,
            'productCategory': damagedProductCategory,
            'productCategory_id': productCategoryId,
            'quantity': quantity,
          }
        ],
      };

      print("--- Saving STOCK_TRANSFER/$billId ---");
      await db.collection('STOCK_TRANSFER').doc(billId).set(damageData);
      session.trackWrite('STOCK_TRANSFER', 'doc', 1);
      print("STOCK_TRANSFER/$billId saved ✅");

      print("--- Saving BILLS/$billId ---");
      await db.collection('BILLS').doc(billId).set(damageData);
      session.trackWrite('BILLS', 'doc', 1);
      print("BILLS/$billId saved ✅");

      // ─── 4. STOCK calculation ─────────────────────────────────
      print("--- 4. Fetching STOCKS for regionId: $regionId ---");
      final stockQuery = await db
          .collection('STOCKS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .limit(1)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', stockQuery.size);

      if (stockQuery.docs.isNotEmpty) {
        final stockDocId = stockQuery.docs.first.id;
        print("STOCKS doc found: $stockDocId");

        final now2 = DateTime.now();
        final startDate = Timestamp.fromDate(
            DateTime(now2.year, now2.month, now2.day, 0, 0, 0));
        final endDate = Timestamp.fromDate(
            DateTime(now2.year, now2.month, now2.day, 23, 59, 59));

        print(
            "--- Fetching today's DAMAGE bills for routeNumber: $routeNumber ---");
        final damageBillsSnapshot = await db
            .collection('BILLS')
            .where('TRANSFER_TYPE', isEqualTo: 'DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead('SERVICE_REQUEST', 'query', damageBillsSnapshot.size);
        print("Today's DAMAGE bills count: ${damageBillsSnapshot.docs.length}");

        final Map<String, int> damageProducts = {};
        for (final doc in damageBillsSnapshot.docs) {
          print("Processing BILLS doc: ${doc.id}");
          final data = doc.data() as Map<String, dynamic>;
          final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
          if (otherProducts != null) {
            for (final productData in otherProducts) {
              final productMap = productData as Map<String, dynamic>;
              final String productId = productMap['productId'] ?? '';
              final int qty = productMap['quantity'] ?? 0;
              if (productId.isNotEmpty) {
                damageProducts[productId] =
                    (damageProducts[productId] ?? 0) + qty;
                print("productId: $productId | qty: $qty");
              }
            }
          }
        }
        print("damageProducts total map: $damageProducts");

        if (damageProducts.isNotEmpty) {
          final batch = db.batch();
          final productIds = damageProducts.keys.toList();

          for (final productId in productIds) {
            print(
                "--- Fetching STOCKS/$stockDocId/PRODUCTS for productId: $productId ---");
            final productQuery = await db
                .collection('STOCKS')
                .doc(stockDocId)
                .collection('PRODUCTS')
                .where('PRODUCT_ID', isEqualTo: damagedProductId)
                .get();
            session.trackRead('SERVICE_REQUEST', 'query', productQuery.size);

            if (productQuery.docs.isNotEmpty) {
              final productDoc = productQuery.docs.first;

              final currentStock = (productDoc.data()['STOCK'] ?? 0) as int;

              final newStock = currentStock + damageQty;

              print(
                  "productId: $damagedProductId | currentStock: $currentStock | damageQty: $damageQty | newStock: $newStock");

              await productDoc.reference.update({
                'STOCK': newStock,
                'LAST_UPDATE': Timestamp.now(),
              });
              session.trackUpdate('SERVICE_REQUEST', 'doc', 1);

              print("STOCK updated correctly ✅");
            } else {
              print("STOCKS PRODUCT not found for productId: $productId ❌");
            }
          }

          await batch.commit();
          print("STOCK batch commit ✅");
        } else {
          print("No damageProducts to update ❌");
        }
      } else {
        print("STOCKS doc not found for routeNumber: $routeNumber ❌");
      }
    } else {
      print("SERVICE_REQUEST doc not found: $requestId ❌");
    }

    print("=== submitDamagedRequest END ===");
    notifyListeners();
    session.end();
  }

  Future<void> returnRequest(
    String requestId,
    DateTime eta,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'returnRequest',
    );
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'RETURNED FROM STORE',
      'ESTIMATED_RETURN_TIME': Timestamp.fromDate(eta),
    });
    session.trackUpdate('SERVICE_REQUEST', 'doc');

    _returnedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _returnedRequestsCount = _returnedRequests.length;

    notifyListeners();
    session.end();
  }

  Future<void> completedRequest(
    String requestId,
    DateTime eta,
  ) async {
    await db.collection('SERVICE_REQUEST').doc(requestId).update({
      'REQUEST_STATUS': 'COMPLETED',
      'COMPLETED_TIME': Timestamp.fromDate(eta),
    });
    final session = FirestoreLogger.I.startSession(
      functionName: 'completedRequest',
    );
    session.trackUpdate('SERVICE_REQUEST', 'doc');

    _completedRequests.removeWhere((r) => r.serviceRequestId == requestId);
    _completedRequestsCount = _completedRequests.length;

    notifyListeners();
    session.end();
  }

  bool isAccessoryGeneratedServiceRequest = false;

  void notifyAgreementPdfServiceRequest(bool value) {
    isAccessoryGeneratedServiceRequest = value;
    notifyListeners();
  }

  void updateAgreementGeneratedStatusSR(List<ProductModel> accessoriesList) {
    bool hasSelectedAccessory =
        accessoriesList.any((product) => product.isSelected);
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
    // filterServiceRequests();
    notifyListeners();
  }

  void filterServiceRequests(String text) {
    if (text.isEmpty) {
      allServiceRequests = List.from(allServiceRequestsList);
    } else {
      allServiceRequests = allServiceRequestsList
          .where(
              (e) => e.serialNumber.toLowerCase().contains(text.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  String getStatusDates(String status) {
    switch (status) {
      case "All":
        return "CREATED_DATE";
      case "PICKED_UP":
        return "PICKED_UP_TIMESTAMP";
      case "SERVICE_PENDING":
        return "PICKED_UP_TIMESTAMP";
      case "IN_PROGRESS":
        return "ESTIMATED_SERVICE_DATE_TIME";
      case "POSTPONED":
        return "POSTPONED_TIME";
      case "SERVICED":
        return "SERVICE_TIME";
      default:
        return ""; // or throw Exception("Unknown status");
    }
  }

  static bool isTaskAssignedToSalesManager(Map<String, dynamic> data) {
    final String assignedTo =
        (data['ASSIGNED_TO'] ?? '').toString().trim().toLowerCase();
    final String smAssignedTo = (data['SALESMANAGER_ASSIGNED_TO'] ?? '')
        .toString()
        .trim()
        .toLowerCase();

    // If explicitly assigned to Route, it belongs to the Route / Salesman
    if (assignedTo == 'route' || smAssignedTo == 'route') {
      return false;
    }

    // If explicitly assigned to Sales Manager
    if (assignedTo == 'sales manager' ||
        assignedTo == 'salesmanager' ||
        smAssignedTo == 'sales manager' ||
        smAssignedTo == 'salesmanager') {
      return true;
    }

    // If assignedTo is not specified, check ROLE fallback
    final String role = (data['ROLE'] ?? '').toString().trim().toLowerCase();
    if (assignedTo.isEmpty &&
        (role == 'sales manager' || role == 'salesmanager')) {
      final String assignedRoute =
          (data['ASSIGNED_ROUTE'] ?? data['ROUTE_NUMBER'] ?? '')
              .toString()
              .trim();
      return assignedRoute.isEmpty;
    }

    return false;
  }

  Future<void> fetchAllServiceRequests(String regionId, String status,
      String category, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllServiceRequests',
    );
    try {
      print(
          "Fetching service requests for region: $regionId, status: $status, category: $category, startDate: $startDate, endDate: $endDate");
      _isLoading = true;
      _error = null;
      notifyListeners();

      allServiceRequests.clear();
      allServiceRequestsList.clear();

      Query query = db
          .collection('SERVICE_REQUEST')
          .where('REGION_ID', isEqualTo: regionId)
          .where('SALE_TYPE', isEqualTo: category);

      // Add conditions based on status
      if (status != "All") {
        query = query.where('REQUEST_STATUS', isEqualTo: status);
      }

      // Add date filters only for specific statuses
      if (status == "SERVICED" || status == "RETURNED_FROM_STORE") {
        query = query
            .where('STATUS_DATE', isGreaterThanOrEqualTo: startDate)
            .where('STATUS_DATE', isLessThanOrEqualTo: endDate);
      }

      // Execute query
      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        allServiceRequests.clear();
        allServiceRequestsList.clear();

        for (var element in querySnapshot.docs) {
          final data = element.data() as Map<String, dynamic>;
          if (isTaskAssignedToSalesManager(data)) {
            continue;
          }
          allServiceRequestsList
              .add(ServiceRequestSalesMan.fromFirestore(data));
        }

        allServiceRequests = allServiceRequestsList;
        if (status == "All") {
          allServiceRequests.sort((a, b) {
            const targetStatus = "PICKED_UP";
            final bool isaPickedup = a.requestStatus == targetStatus;
            final bool isbPickedup = b.requestStatus == targetStatus;
            if (isaPickedup && !isbPickedup) return -1;
            if (!isaPickedup && isbPickedup) return 1;
            return b.createdDate.compareTo(a.createdDate);
          });
        } else {
          allServiceRequests.sort((a, b) {
            return b.statusDate.compareTo(a.statusDate);
          });
        }

        notifyListeners();
      } else {
        print("No service requests found.");
      }
    } catch (e) {
      print('Error fetching service requests: $e');
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchPendingServiceRequests(
      String servicetechroute, String regionId,
      {DateTime? filterDate}) async {
    print("${servicetechroute} ddddddddddkhvjjhvhgvh");
    final DateTime targetDate = filterDate ?? DateTime.now();
    final String todayDate = DateFormat('yyyy-MM-dd').format(targetDate);
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPendingServiceRequests',
    );
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', whereIn: ['PENDING', 'RESCHEDULED'])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: servicetechroute)
          .where('DATE', isEqualTo: todayDate)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

      _pendingserviceRequests = querySnapshot.docs
          .where((doc) {
            final data = doc.data();
            return !isTaskAssignedToSalesManager(data);
          })
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _pendingserviceRequests
          .sort((a, b) => a.createdDate.compareTo(b.createdDate));
      _pendingServiceRequestsCount = _pendingserviceRequests.length;
      // filterServiceRequests();
      _isLoading = false;

      notifyListeners();
      print(
          "Fetched ${_pendingserviceRequests.length} pending service requests for addedById: ");
    } catch (e) {
      print('Error fetching service requests: $e');
      _pendingServiceRequestsCount = 0; // Reset count on error
      _pendingserviceRequests = [];
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchRescheduledServiceRequests(
      String servicetechroute, String regionId,
      {DateTime? filterDate}) async {
    print("Fetching rescheduled service requests for route $servicetechroute");
    final DateTime targetDate = filterDate ?? DateTime.now();
    final String targetDateStr = DateFormat('yyyy-MM-dd').format(targetDate);
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRescheduledServiceRequests',
    );
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'RESCHEDULED')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: servicetechroute)
          .where('DATE', isEqualTo: targetDateStr)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

      _pendingserviceRequests = querySnapshot.docs
          .where((doc) {
            final data = doc.data();
            return !isTaskAssignedToSalesManager(data);
          })
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _pendingserviceRequests
          .sort((a, b) => a.createdDate.compareTo(b.createdDate));
      _pendingServiceRequestsCount = _pendingserviceRequests.length;
      _isLoading = false;
      notifyListeners();
      print(
          "Fetched ${_pendingserviceRequests.length} rescheduled service requests for date $targetDateStr");
    } catch (e) {
      print('Error fetching rescheduled service requests: $e');
      _pendingServiceRequestsCount = 0;
      _pendingserviceRequests = [];
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void clearPendingServiceRequests() {
    _pendingserviceRequests = [];
    _pendingServiceRequestsCount = 0;
    notifyListeners();
  }

  void clearApprovedServiceRequests() {
    _approvedserviceRequests = [];
    _completedRequestsCount = 0;
    notifyListeners();
  }

  Future<void> fetchServicedRequests(
      String servicetechroute, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchServicedRequests',
    );
    print(servicetechroute + "ddddddddddjhjhjhj");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE_NUMBER', isEqualTo: servicetechroute)
          .where('REGION_ID', isEqualTo: servicetechroute)
          .where('REQUEST_STATUS', isEqualTo: 'RETURNED_FROM_STORE')
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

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
        session.trackRead('CUSTOMERS', 'query', customerSnapshot.size);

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
                saleCustomerIds
                    .add(customerId); // Track customers with Facility products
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
      // filterServiceRequests();
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_serviceRequests.length} sale service requests for route: $servicetechroute");
      print(
          "Fetched ${saleProducts.length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchReturnRequests(String servicetechroute) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchReturnRequests',
    );
    print(servicetechroute + "ddddddddddjbkhjbj");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute)
          .where('REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE')
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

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
        session.trackRead('CUSTOMERS', 'query', customerSnapshot.size);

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
                saleCustomerIds
                    .add(customerId); // Track customers with Facility products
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
      // filterServiceRequests();
      _returnedRequestsCount = _returnedRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_returnedRequests.length} sale service requests for route: $servicetechroute");
      print(
          "Fetched ${saleProducts.length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchReturnedFacilityServiceRequests(
      String servicetechroute) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchReturnedFacilityServiceRequests',
    );
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute)
          .where('REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE')
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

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
        session.trackRead('CUSTOMERS', 'query', customerSnapshot.size);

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
                facilityCustomerIds
                    .add(customerId); // Track customers with Facility products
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
      // filterServiceRequests();
      _returnedRequestsFacilityCount = _returnedfacilityRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_returnedfacilityRequests.length} facility service requests for route: $servicetechroute");
      print(
          "Fetched ${facilityProducts.length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchApprovedServiceRequests(
      String servicetechoute, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchApprovedServiceRequests',
    );
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final db = FirebaseFirestore.instance;
      final results = await Future.wait([
        db
            .collection('SERVICE_REQUEST')
            .where('ROUTE_NUMBER', isEqualTo: servicetechoute)
            .where('REGION_ID', isEqualTo: regionId)
            .where('REQUEST_STATUS', isEqualTo: 'RETURNED_FROM_STORE')
            .where("RETURNED_TIME",
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where("RETURNED_TIME", isLessThan: Timestamp.fromDate(endOfDay))
            .get(),
        db
            .collection('SERVICE_REQUEST')
            .where('ROUTE_NUMBER', isEqualTo: servicetechoute)
            .where('REGION_ID', isEqualTo: regionId)
            .where('REQUEST_STATUS', isEqualTo: 'SERVICED')
            .where("STATUS_DATE",
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where("STATUS_DATE", isLessThan: Timestamp.fromDate(endOfDay))
            .get(),
      ]);
      final seenIds = <String>{};
      final allDocs = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
      for (final snap in results) {
        session.trackRead('SERVICE_REQUEST', 'query', snap.size);
        for (final doc in snap.docs) {
          if (seenIds.add(doc.id)) {
            allDocs.add(doc);
          }
        }
      }

      _approvedserviceRequests = allDocs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();
      _approvedserviceRequests
          .sort((a, b) => a.createdDate.compareTo(b.createdDate));

      _completedRequestsCount = _approvedserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_approvedserviceRequests.length} sale service requests for route: $servicetechoute");
      print(
          "Fetched ${_salesProducts.length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchApprovedFacilityServiceRequests(
      String servicetechroute) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchApprovedFacilityServiceRequests',
    );
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechroute)
          .where('REQUEST_STATUS', isEqualTo: 'COMPLETED')
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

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
      List<String> facilityCustomerIds = [];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();
        session.trackRead('CUSTOMERS', 'query', customerSnapshot.size);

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
                facilityCustomerIds
                    .add(customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      _completedfacilityRequests = _completedfacilityRequests
          .where((request) => facilityCustomerIds.contains(request.customerId))
          .toList();

      _facilityProducts = facilityProducts;
      // filterServiceRequests();
      _completedRequestsFacilityCount = _completedfacilityRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_completedfacilityRequests.length} facility service requests for route: $servicetechroute");
      print(
          "Fetched ${facilityProducts.length} facility products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomerApprovalServiceRequests(
      String servicetechoute) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerApprovalServiceRequests',
    );
    print("ddddddddd");
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection('SERVICE_REQUEST')
          .where('ROUTE', isEqualTo: servicetechoute)
          .where('REQUEST_STATUS', isEqualTo: 'APPROVAL WAITING')
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', querySnapshot.size);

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
      List<String> saleCustomerIds = [];
      for (String customerId in customerIds) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();
        session.trackRead('CUSTOMERS', 'query', customerSnapshot.size);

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
                saleCustomerIds
                    .add(customerId); // Track customers with Facility products
              }
            });
          }
        }
      }

      // _approvalwaitingserviceRequests = _approvalwaitingserviceRequests
      //     .where((request) => saleCustomerIds.contains(request.customerId))
      //     .toList();
      _salesProducts = saleProducts;
      // filterServiceRequests();
      _awaitingCustomerApprovalCount = _approvalwaitingserviceRequests.length;
      _isLoading = false;
      notifyListeners();

      print(
          "Fetched ${_approvalwaitingserviceRequests.length} sale approvallllservice requests for route: $servicetechoute");
      print(
          "Fetched ${_salesProducts.length} sale products with Five Gallon Bottle for customers.");
    } catch (e) {
      print('Error fetching service requests or products: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> updateServiceRequestStatus(
    BuildContext context,
    String serviceRequestId,
    String status,
    String remarks,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateServiceRequestStatus',
    );
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      final srDoc = await FirebaseFirestore.instance
          .collection("SERVICE_REQUEST")
          .doc(serviceRequestId)
          .get();
      final Map<String, dynamic> existingSrData = srDoc.data() ?? {};
      final String activeLogId = (existingSrData['ACTIVE_LOG_ID'] != null &&
              existingSrData['ACTIVE_LOG_ID'].toString().isNotEmpty)
          ? existingSrData['ACTIVE_LOG_ID'].toString()
          : serviceRequestId;

      final Map<String, dynamic> srUpdateData = {
        "REQUEST_STATUS": status,
        "SERVICE_REMARKS": remarks,
        "UPDATED_AT": Timestamp.now(),
        if (status == "SERVICED") "STATUS_DATE": FieldValue.serverTimestamp(),
      };

      await FirebaseFirestore.instance
          .collection("SERVICE_REQUEST")
          .doc(serviceRequestId)
          .update(srUpdateData);
      session.trackUpdate('SERVICE_REQUEST', 'doc');

      if (status == "SERVICED") {
        final Map<String, dynamic> logUpdateData = {
          ...srUpdateData,
          "CUSTOMER_STATUS": "COMPLETED",
          "STATUS": "COMPLETED",
          "CALL_TYPE_STATUS": "COMPLETED",
          "COMPLETED_DATE": FieldValue.serverTimestamp(),
        };

        await FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_LOGS")
            .doc(serviceRequestId)
            .set(logUpdateData, SetOptions(merge: true));
        session.trackUpdate('CUSTOMER_CARE_LOGS', 'doc');

        if (activeLogId != serviceRequestId) {
          await FirebaseFirestore.instance
              .collection("CUSTOMER_CARE_LOGS")
              .doc(activeLogId)
              .set(logUpdateData, SetOptions(merge: true));
          session.trackUpdate('CUSTOMER_CARE_LOGS', 'doc');
        }

        await FirebaseFirestore.instance
            .collection("CUSTOMER_LOGS")
            .doc(activeLogId)
            .set(logUpdateData, SetOptions(merge: true));
        session.trackUpdate('CUSTOMER_LOGS', 'doc');

        try {
          await FirebaseFirestore.instance
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(serviceRequestId)
              .update(logUpdateData);
          session.trackUpdate('CUSTOMER_CARE_PENDING_TASKS', 'doc');
        } catch (_) {}

        if (activeLogId != serviceRequestId) {
          try {
            await FirebaseFirestore.instance
                .collection("CUSTOMER_CARE_PENDING_TASKS")
                .doc(activeLogId)
                .update(logUpdateData);
            session.trackUpdate('CUSTOMER_CARE_PENDING_TASKS', 'doc');
          } catch (_) {}
        }

        _pendingserviceRequests
            .removeWhere((r) => r.serviceRequestId == serviceRequestId);
        _pendingServiceRequestsCount = _pendingserviceRequests.length;
        notifyListeners();
      }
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
    } finally {
      session.end();
    }
  }

  @override
  void dispose() {
    _cancelSubscriptions();
    customerNameController.dispose();
    customerIdController.dispose();
    routeController.dispose();
    photoUrlController.dispose();
    _sub?.cancel();
    super.dispose();
  }

  ///service reports
  List<ServiceReport> _serviceReports = [];
  List<ServiceReport> _filterserviceReports = [];

  // List<ServiceReport> get serviceReports => _serviceReports;
  //
  // List<ServiceReport> get filterserviceReports => _filterserviceReports;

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
  clearDateControllers() {
    selectedFromDateSalesManager = DateTime.now();
    selectedToDateSalesManager = DateTime.now();
    notifyListeners();
  }

  TextEditingController salesManagerHomeScreenFromDateController =
      TextEditingController();
  TextEditingController salesManagerHomeScreenToDateController =
      TextEditingController();

  DateTime? salesManagerHomeScreenSelectedFromDate;
  DateTime? salesManagerHomeScreenSelectedToDate;
  bool showDateRowHomeScreen = false;

  hideDateFilter() {
    showDateRowHomeScreen = false;
    notifyListeners();
  }

  void toggleDateRowVisibilityHomeScreen() {
    showDateRowHomeScreen = !showDateRowHomeScreen;
    if (!showDateRowHomeScreen) {
      salesManagerHomeScreenSelectedFromDate = null;
      salesManagerHomeScreenSelectedToDate = null;
      // filterServiceRequests();
    }
    notifyListeners();
  }

  setHomeFromDate(DateTime pickedDate) {
    salesManagerHomeScreenSelectedFromDate = pickedDate;
    notifyListeners();
  }

  setHomeToDate(DateTime pickedDate) {
    salesManagerHomeScreenSelectedToDate = pickedDate;
    notifyListeners();
  }

  void salesManagerHomeScreenSelectFromDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: salesManagerHomeScreenSelectedFromDate ?? DateTime.now(),
      lastDate: DateTime.now(),
      firstDate: DateTime(2025),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != salesManagerHomeScreenSelectedFromDate) {
      salesManagerHomeScreenSelectedFromDate = picked;
      // filterServiceRequests(); // Trigger filtering
      notifyListeners();
    }
  }

  void salesManagerHomeScreenSelectToDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: salesManagerHomeScreenSelectedToDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != salesManagerHomeScreenSelectedToDate) {
      if (salesManagerHomeScreenSelectedFromDate != null &&
          picked.isBefore(salesManagerHomeScreenSelectedFromDate!)) {
        print("Error: To Date cannot be before From Date");
        return;
      }
      salesManagerHomeScreenSelectedToDate = picked;
      // filterServiceRequests(); // Trigger filtering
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

  // Future<void> fetchServiceReports(String servicetechroute, String from,
  //     String region) async {
  //   _isLoading = true;
  //   notifyListeners();
  //
  //
  //   var query = FirebaseFirestore.instance
  //       .collection('SERVICE_REQUEST')
  //       .where('ROUTE', isEqualTo: servicetechroute);
  //
  //
  //   switch (from.toUpperCase()) {
  //     case 'PICKED_UP':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'PICKED_UP');
  //       break;
  //     case 'SERVICE_PENDING':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'SERVICE_PENDING');
  //       break;
  //     case 'IN_PROGRESS':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'IN_PROGRESS');
  //       break;
  //     case 'POSTPONED':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'POSTPONED');
  //       break;
  //     case 'SERVICED':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'SERVICED');
  //       break;
  //     case 'RETURNED FROM STORE':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'RETURNED FROM STORE');
  //       break;
  //     case 'COMPLETED':
  //       query = query.where('REQUEST_STATUS', isEqualTo: 'COMPLETED');
  //       break;
  //     case 'ALL':
  //     default:
  //       break;
  //   }
  //
  //   final snap = await query.get();
  //
  //   final allRequests = snap.docs
  //       .map((d) => ServiceRequestSalesMan.fromFirestore(d.data()))
  //       .toList();
  //
  //   final nameSet = <String>{};
  //   final idSet = <String>{};
  //   final reports = <ServiceReport>[];
  //
  //   for (var i = 0; i < allRequests.length; i++) {
  //     final r = allRequests[i];
  //     nameSet.add(r.customerName);
  //     idSet.add(r.customerId);
  //
  //     reports.add(ServiceReport(
  //       sl: '${i + 1}',
  //       serialNumber: r.serviceRequestId,
  //       complaint: r.complaintTitle,
  //       complaintBrief: r.complaintDetails,
  //       customer: r.customerName,
  //       customerId: r.customerId,
  //       region: region,
  //       route: r.routeno,
  //       salesman: r.addedByName ?? '',
  //       initiationDate: DateFormat('dd/MM/yyyy').format(r.createdDate.toDate()),
  //       servicedDate: r.serviceDate == null
  //           ? ''
  //           : DateFormat('dd/MM/yyyy').format(r.serviceDate!.toDate()),
  //       returnedDate: DateFormat('dd/MM/yyyy').format(r.returnDate.toDate()),
  //     ));
  //   }
  //
  //   _customerNames
  //     ..clear()
  //     ..addAll(nameSet.toList()
  //       ..sort());
  //
  //   _customerIds
  //     ..clear()
  //     ..addAll(idSet.toList()
  //       ..sort());
  //
  //   _serviceReports
  //     ..clear()
  //     ..addAll(reports);
  //
  //   if (selectedCustomerName == null &&
  //       selectedCustomerId == null &&
  //       selectedRoute == null &&
  //       selectedFromDateSalesManager == null &&
  //       selectedToDateSalesManager == null) {
  //     _filterserviceReports
  //       ..clear()
  //       ..addAll(reports);
  //   }
  //
  //   debugPrint('fetchServiceReports called: route=$servicetechroute, from=$from');
  //   debugPrint('Total reports: ${_serviceReports.length}');
  //   debugPrint('Filtered reports: ${_filterserviceReports.length}');
  //
  //   _isLoading = false;
  //   notifyListeners();
  // }

  List<ServiceReport> serviceReportList = [];
  List<ServiceReport> filterServiceReports = [];

  bool serviceReportLoader = false;

  isLoadingServiceReport(bool value) {
    serviceReportLoader = value;
    notifyListeners();
  }

  Future<void> fetchServiceReports(
      String regionId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchServiceReports',
    );
    isLoadingServiceReport(true);
    serviceReportList.clear(); // Clear the list at the start
    filterServiceReports.clear(); // Clear the list at the start
    print("regionId $regionId");
    final reportQuery = await db
        .collection("SERVICE_REQUEST")
        .where("REGION_ID", isEqualTo: regionId)
        .where("REQUEST_STATUS", whereIn: ["SERVICED", "RETURNED_FROM_STORE"])
        .where("STATUS_DATE", isGreaterThanOrEqualTo: startDate)
        .where("STATUS_DATE", isLessThanOrEqualTo: endDate)
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', 1);

    if (reportQuery.docs.isNotEmpty) {
      serviceReportList.clear(); // Clear the list at the start
      filterServiceReports.clear();
      for (var doc in reportQuery.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        final reportModel = ServiceReport.fromMap(data);
        serviceReportList.add(reportModel);
      }
      filterServiceReports = serviceReportList;
      isLoadingServiceReport(false);
      notifyListeners();
    } else {
      isLoadingServiceReport(false);
    }
    session.end();
  }

  int saleCount = 0;
  int facilityCount = 0;
  Future<void> getFiveGallonCounts(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getFiveGallonCounts',
    );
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
      session.trackRead('CUSTOMERS', 'query', 1);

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
    } finally {
      session.end();
    }
  }

  void searchServiceReports(String text) {
    filterServiceReports = serviceReportList
        .where((element) =>
            element.serialNumber.toLowerCase().contains(text.toLowerCase()) ||
            element.customer.toLowerCase().contains(text.toLowerCase()) ||
            element.customerId.toLowerCase().contains(text.toLowerCase()))
        .toList();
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
    // Apply reset filters
    print(
        'Filters reset: customerName=$selectedCustomerName, customerId=$selectedCustomerId, '
        'route=$selectedRoute, fromDate=$selectedFromDateSalesManager, toDate=$selectedToDateSalesManager');
    notifyListeners();
  }

  List<ServiceTechNotificationModel> notificationslist = [];
  int unviewedCount = 0;
  StreamSubscription? _sub;

  void listenToNotifications(String techId, String regionId) {
    final rid = regionId.trim();
    if (rid.isEmpty) return;
    _sub?.cancel();
    _sub = db
        .collection('NOTIFICATIONS')
        .where('NOTIFICATION_JOB_ROLE', arrayContains: 'Service Technician')
        .limit(100)
        .snapshots()
        .listen((snap) {
      // Filter regionId in Dart
      final filteredDocs = snap.docs.where((d) {
        final regions =
            List<String>.from(d.data()['NOTIFICATION_REGION_ID'] ?? []);
        return regions.contains(rid);
      }).toList();

      notificationslist = filteredDocs
          .map((d) => ServiceTechNotificationModel.fromFirestore({
                'id': d.id,
                ...d.data(),
              }))
          .toList();

      notificationslist.sort((a, b) => b.addedDate.millisecondsSinceEpoch
          .compareTo(a.addedDate.millisecondsSinceEpoch));

      unviewedCount = filteredDocs.where((d) {
        final data = d.data();
        if (!data.containsKey('VIEWED_BY') || data['VIEWED_BY'] == null)
          return true;
        final viewed = List<String>.from(data['VIEWED_BY']);
        return viewed.isEmpty || !viewed.contains(techId);
      }).length;

      notifyListeners();
    });
  }

  Future<void> markAllViewed(String techId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markAllViewed',
    );
    final batch = FirebaseFirestore.instance.batch();
    for (var n in notificationslist) {
      final ref =
          FirebaseFirestore.instance.collection('NOTIFICATIONS').doc(n.id);
      batch.update(ref, {
        'VIEWED_BY': FieldValue.arrayUnion([techId]),
      });
      session.trackUpdate('NOTIFICATIONS', 'doc');
    }
    await batch.commit();
    session.end();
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'addServiceCharge',
    );
    if (serviceCharges.isEmpty) {
      return; // Optionally notify user that no charges were added
    }

    try {
      final firestore = FirebaseFirestore.instance;

      // Prepare charges as a list of maps for Firestore
      final chargesData = serviceCharges
          .map((charge) => {
                'SERVICE_NAME': charge['SERVICE_NAME'],
                'SERVICE_AMOUNT': double.parse(charge['SERVICE_AMOUNT']),
              })
          .toList();

      // Update the SERVICE_REQUEST document with the charges field
      await firestore.collection('SERVICE_REQUEST').doc(requestId).set(
        {
          'CHARGES': chargesData,
        },
        SetOptions(merge: true), // Merge to avoid overwriting other fields
      );
      session.trackWrite('SERVICE_REQUEST', 'doc');

      print('Successfully saved ${serviceCharges.length} charges to Firestore');

      // Clear the serviceCharges list after saving
      serviceCharges.clear();
      notifyListeners(); // Notify UI to update
    } catch (e) {
      print('Error saving to Firestore: $e');
      throw Exception('Failed to save service charges: $e');
    } finally {
      session.end();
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

  List<ReturnProductTaskModel> returnProductTaskList = [];
  fetchReturnProductTask(String regionId, String routeNumber) async {
    returnProductTaskList.clear();
    final querySnapshot = await db
        .collection("CUSTOMER_CARE_LOGS")
        .where("CALL_TYPE", isEqualTo: "PRODUCT RETURN")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("RETURN_STATUS", isEqualTo: "PENDING")
        .get();
    if (querySnapshot.docs.isNotEmpty) {
      returnProductTaskList.clear();
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> data = element.data();
        final productReturnModel =
            ReturnProductTaskModel.fromMap(data, element.id);
        returnProductTaskList.add(productReturnModel);
      }
      print("dnsdnduvuyd : ${returnProductTaskList.length}");
      notifyListeners();
    }
  }

  TextEditingController pickedUpProductSerialCt = TextEditingController();

  clearSerialNumber() {
    pickedUpProductSerialCt.clear();
    notifyListeners();
  }

  Future<ServiceProductModel?> checkServiceProductIfExists(
      String serialNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkServiceProductIfExists',
    );
    final querySnapshot = await db
        .collection("SERIAL_NUMBER") // 👈 change to your real collection name
        .where("SERIAL_NUMBER", isEqualTo: serialNumber.trim())
        .where("STATUS",
            isEqualTo: 'PICKED_UP') // only if STATUS exists for products
        .limit(1)
        .get();
    session.trackRead('SERIAL_NUMBER', 'query', 1);
    session.end();

    if (querySnapshot.docs.isNotEmpty) {
      final data = querySnapshot.docs.first.data();
      return ServiceProductModel.fromMap(data);
    } else {
      return null;
    }
  }

  bool isProductSerialNumberEqual(String serialNumber, String scannedId) {
    return serialNumber == scannedId;
  }

  Future<ServiceRequestSalesMan?> scanGetProductData(
      String serialNumber) async {
    print("serial number $serialNumber");
    final session = FirestoreLogger.I.startSession(
      functionName: 'scanGetProductData',
    );
    try {
      final querySnapshot = await db
          .collection("SERVICE_REQUEST")
          .where("SERIAL_NUMBER",
              isEqualTo:
                  serialNumber.trim()) // only if STATUS exists for products
          .where("REQUEST_STATUS",
              isEqualTo: "PICKED_UP") // only if STATUS exists for products
          .limit(1)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', 1);

      if (querySnapshot.docs.isEmpty) {
        return null; // no serial found
      }

      // get the serial doc data
      final serialDoc = querySnapshot.docs.first;
      final serialData = serialDoc.data();
      return ServiceRequestSalesMan.fromFirestore(serialData);
    } catch (e) {
      print("Error fetching service product: $e");
      return null;
    } finally {
      session.end();
    }
  }

  /// update agrements status ............

  Future<bool> updateServicePickupStatus(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateServicePickupStatus',
    );
    try {
      final now = DateTime.now();
      final todayStart = DateTime(now.year, now.month, now.day);
      final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      final querySnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('AGREEMENT_TYPE', isEqualTo: 'RETURN')
          .where('SERVICE_PICK_UP', isEqualTo: 'NO')
          .where('SERVICE_PICK_UP_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('SERVICE_PICK_UP_DATE',
              isLessThanOrEqualTo: Timestamp.fromDate(todayEnd))
          .get();
      session.trackRead('SERVICE_AGREEMENTS', 'query', querySnapshot.size);

      if (querySnapshot.docs.isEmpty) {
        print(' No matching agreement found for customerId: $customerId');
        return false;
      }
      final agreementDoc = querySnapshot.docs.first;

      await agreementDoc.reference.set({
        'SERVICE_PICK_UP': 'YES',
      }, SetOptions(merge: true));
      session.trackWrite('SERVICE_AGREEMENTS', 'doc');

      print('SERVICE_PICK_UP updated to YES for agreement: ${agreementDoc.id}');
      return true;
    } catch (e) {
      print('Error updating service pickup status: $e');
      return false;
    } finally {
      session.end();
    }
  }

  Future<void> updateFinishServiceByDate(
      String requestId, DateTime selectedDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateFinishServiceByDate',
    );
    try {
      await db.collection("SERVICE_REQUEST").doc(requestId).update({
        "FINISH_SERVICE_BY": Timestamp.fromDate(selectedDate),
      });
      session.trackUpdate('SERVICE_REQUEST', 'doc');
      print("Finish service date updated successfully");
    } catch (e) {
      print("Error updating finish service date: $e");
    } finally {
      session.end();
    }
  }

  bool isLoadingDamageReport = false;
  bool isLoadingMoreDamageReport = false;
  List<ServiceReport> damageReportList = [];
  List<ServiceReport> filterDamageReports = [];

  DocumentSnapshot? damageReportLastDocument;
  bool damageReportHasMore = true;
  final int damageReportPageSize = 25;
  DateTime? _damageStartDate;
  DateTime? _damageEndDate;
  String? _damageRegionId;

  Future<void> fetchDamageReport(
      String regionId, DateTime startDate, DateTime endDate) async {
    isLoadingDamageReport = true;
    damageReportList.clear();
    filterDamageReports.clear();
    damageReportLastDocument = null;
    damageReportHasMore = true;

    _damageRegionId = regionId;
    _damageStartDate = startDate;
    _damageEndDate = endDate;

    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageReport',
    );

    try {
      final reportQuery = await db
          .collection("SERVICE_REQUEST")
          .where("REGION_ID", isEqualTo: regionId)
          .where("REQUEST_STATUS", whereIn: ["DAMAGE"])
          .where("CREATED_AT", isGreaterThanOrEqualTo: startDate)
          .where("CREATED_AT", isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .limit(damageReportPageSize)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', reportQuery.size);

      if (reportQuery.docs.isNotEmpty) {
        for (var doc in reportQuery.docs) {
          final data = doc.data() as Map<String, dynamic>;
          damageReportList.add(ServiceReport.fromMap(data));
        }
        filterDamageReports = List.from(damageReportList);
        damageReportLastDocument = reportQuery.docs.last;

        damageReportHasMore = reportQuery.docs.length == damageReportPageSize;
      } else {
        damageReportHasMore = false;
      }
    } catch (e) {
      print("❌ fetchDamageReport Error: $e");
    } finally {
      isLoadingDamageReport = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> loadMoreDamageReports() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadMoreDamageReports',
    );
    if (isLoadingMoreDamageReport || !damageReportHasMore) return;
    if (damageReportLastDocument == null) return;

    isLoadingMoreDamageReport = true;
    notifyListeners();

    try {
      final reportQuery = await db
          .collection("SERVICE_REQUEST")
          .where("REGION_ID", isEqualTo: _damageRegionId)
          .where("REQUEST_STATUS", whereIn: ["DAMAGE"])
          .where("CREATED_AT", isGreaterThanOrEqualTo: _damageStartDate)
          .where("CREATED_AT", isLessThanOrEqualTo: _damageEndDate)
          .orderBy("CREATED_AT", descending: true)
          .limit(damageReportPageSize)
          .startAfterDocument(damageReportLastDocument!)
          .get();
      session.trackRead('SERVICE_REQUEST', 'query', reportQuery.size);

      if (reportQuery.docs.isNotEmpty) {
        for (var doc in reportQuery.docs) {
          final data = doc.data() as Map<String, dynamic>;
          damageReportList.add(ServiceReport.fromMap(data));
        }
        filterDamageReports = List.from(damageReportList);
        damageReportLastDocument = reportQuery.docs.last;
        damageReportHasMore = reportQuery.docs.length == damageReportPageSize;
      } else {
        damageReportHasMore = false;
      }
    } catch (e) {
      print("❌ loadMoreDamageReports Error: $e");
    } finally {
      isLoadingMoreDamageReport = false;
      notifyListeners();
      session.end();
    }
  }

  void searchDamageReports(String text) {
    if (text.isEmpty) {
      filterDamageReports = List.from(damageReportList);
    } else {
      filterDamageReports = damageReportList
          .where((element) =>
              element.serialNumber.toLowerCase().contains(text.toLowerCase()) ||
              element.customer.toLowerCase().contains(text.toLowerCase()) ||
              element.route.toLowerCase().contains(text.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

// Add this field
  bool _isSparePartsApproved = false;
  bool get isSparePartsApproved => _isSparePartsApproved;

  void setSparePartsApproved(bool value) {
    _isSparePartsApproved = value;
    notifyListeners();
  }

  bool _isSparePartsRequested = false;
  bool get isSparePartsRequested => _isSparePartsRequested; // ← ADD THIS

  void setIsSparePartsRequested(bool value) {
    _isSparePartsRequested = value;
    notifyListeners();
  }

  // ── Current Service Request ID ──
  String _currentServiceRequestId = '';

  String get currentServiceRequestId => _currentServiceRequestId;

  void setCurrentServiceRequestId(String id) {
    _currentServiceRequestId = id;
    notifyListeners();
  }

  // ── Spare Parts Rejected ──
  bool _spareStatusRejected = false;

  bool get isSparePartsFullyRejected => _spareStatusRejected;

  void setSparePartsRejected(bool value) {
    _spareStatusRejected = value;
    notifyListeners();
  }

  void setSparePartsRequested(bool val) {
    _isSparePartsRequested = val;
    notifyListeners();
  }

// void setSparePartsApproved(bool val) {
//   _isSparePartsApproved = val;
//   notifyListeners();
// }

  void setSparePartsFullyRejected(bool val) {
    _spareStatusRejected = val;
    notifyListeners();
  }

  // final TextEditingController serviceAmountController = TextEditingController();
  final TextEditingController serviceDescriptionController =
      TextEditingController();

  /// new outside cooler request..................

  List<OutsideCoolerRequestModel> pendingList = [];
  List<OutsideCoolerRequestModel> approvedList = [];
  List<OutsideCoolerRequestModel> rejectedList = [];

  bool isLoadingPending = false;
  bool isLoadingApproved = false;
  bool isLoadingRejected = false;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> fetchPending() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPending',
    );
    isLoadingPending = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final regionId = prefs.getString('regionId') ?? '';
    print("fetching pending requests");
    print(regionId);
    final snapshot = await _firestore
        .collection('SERVICE_REQUEST')
        .where('REGION_ID', isEqualTo: regionId)
        .where('OUT_SIDE_COOLER_STATUS', isEqualTo: 'Pending')
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', snapshot.size);

    pendingList = snapshot.docs
        .map((doc) => OutsideCoolerRequestModel.fromMap(doc.data(), doc.id))
        .toList();

    isLoadingPending = false;
    notifyListeners();
    session.end();
  }

  Future<void> fetchApproved() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchApproved',
    );
    isLoadingApproved = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final regionId = prefs.getString('regionId') ?? '';

    final snapshot = await _firestore
        .collection('SERVICE_REQUEST')
        .where('REGION_ID', isEqualTo: regionId)
        .where('OUT_SIDE_COOLER_STATUS', isEqualTo: 'Approved')
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', snapshot.size);

    approvedList = snapshot.docs
        .map((doc) => OutsideCoolerRequestModel.fromMap(doc.data(), doc.id))
        .toList();

    isLoadingApproved = false;
    notifyListeners();
    session.end();
  }

  Future<void> fetchRejected() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRejected',
    );
    isLoadingRejected = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final regionId = prefs.getString('regionId') ?? '';

    final snapshot = await _firestore
        .collection('SERVICE_REQUEST')
        .where('REGION_ID', isEqualTo: regionId)
        .where('OUT_SIDE_COOLER_STATUS', isEqualTo: 'Rejected')
        .get();
    session.trackRead('SERVICE_REQUEST', 'query', snapshot.size);

    rejectedList = snapshot.docs
        .map((doc) => OutsideCoolerRequestModel.fromMap(doc.data(), doc.id))
        .toList();

    isLoadingRejected = false;
    notifyListeners();
    session.end();
  }

  Future<void> approveRequest(String serviceRequestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'approveRequest',
    );
    print("Approving request: $serviceRequestId");
    await _firestore.collection('SERVICE_REQUEST').doc(serviceRequestId).set({
      'OUT_SIDE_COOLER_STATUS': 'Approved',
      'ACKNOWLEDGMENT_STATUS': 'ACCEPTED',
      'ACKNOWLEDGED_AT': FieldValue.serverTimestamp(),
      'REQUEST_STATUS': 'PENDING',
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc');

    pendingList
        .removeWhere((item) => item.serviceRequestId == serviceRequestId);
    notifyListeners();
    session.end();
  }

  Future<void> rejectRequest(String serviceRequestId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'rejectRequest',
    );
    await _firestore.collection('SERVICE_REQUEST').doc(serviceRequestId).set({
      'OUT_SIDE_COOLER_STATUS': 'Rejected',
    }, SetOptions(merge: true));
    session.trackWrite('SERVICE_REQUEST', 'doc');

    pendingList
        .removeWhere((item) => item.serviceRequestId == serviceRequestId);
    notifyListeners();
    session.end();
  }
}

// bool _isSparePartsRequested = false;
// bool get isSparePartsRequested => _isSparePartsRequested;

// Add this extension at the top of your file if not already present
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}
