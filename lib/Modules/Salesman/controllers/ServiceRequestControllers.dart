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

  Future<void> imageFromGallery(String from, String id, BuildContext context) async {
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 15);
      if (pickedFile != null) {
        setServiceRequestPhotoFile(File(pickedFile.path)); // Set local file and notify UI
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

  Future<void> imageFromCamera(String from, String id, BuildContext context) async {
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.camera, imageQuality: 15);
      if (pickedFile != null) {
        setServiceRequestPhotoFile(File(pickedFile.path)); // Set local file and notify UI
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
      setServiceRequestPhotoFile(File(response.file!.path)); // Set retrieved file
    }
  }

  final TextEditingController complaintTitleController = TextEditingController();
  final TextEditingController complaintDetailsController = TextEditingController();
  final TextEditingController photoUrlController = TextEditingController();
  File? _serviceRequestPhotoFile;
  String serviceRequestPhotoNetwork = '';
  bool _isLoading = false;
  bool _isUploading = false;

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

  Future<void> addServiceRequestSalesman(
      BuildContext context,
      String customerId,
      String customerName,
      String customerPhone,
      String customerType,
      ) async {
    print("Service request started");
    final db = FirebaseFirestore.instance;

    String complaintTitle = complaintTitleController.text.trim();
    String complaintDetails = complaintDetailsController.text.trim();
    String photoUrl = photoUrlController.text.trim();

    // Validate inputs
    if (complaintTitle.isEmpty || complaintDetails.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Please provide both title and details for your complaint"),
        duration: Duration(milliseconds: 3000),
      ));
      return;
    }

    setServiceRequestLoad(true);

    try {
      String serviceRequestId = DateTime.now().millisecondsSinceEpoch.toString();

      // Upload photo if it exists and URL is empty
      if (_serviceRequestPhotoFile != null && photoUrl.isEmpty) {
        await uploadServiceRequestPhoto(_serviceRequestPhotoFile!);
        photoUrl = photoUrlController.text.trim();
      }

      Map<String, dynamic> serviceRequestMap = {
        "SERVICE_REQUEST_ID": serviceRequestId,
        "CUSTOMER_ID": customerId,
        "REQUEST_STATUS": "PENDING",
        "CREATED_DATE": Timestamp.now(),
        "CREATED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "COMPLAINT_TITLE": complaintTitle,
        "COMPLAINT_DETAILS": complaintDetails,
        "SERVICE_PHOTO": photoUrl,
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": customerPhone,
        "CUSTOMER_TYPE": customerType,
      };

      await db
          .collection("SERVICE_REQUESTS")
          .doc(serviceRequestId)
          .set(serviceRequestMap, SetOptions(merge: true));

      await db.collection("CUSTOMERS").doc(customerId).update({
        "SERVICE_REQUESTS": FieldValue.arrayUnion([serviceRequestId])
      });

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.green,
        content: Text("Service request submitted successfully!"),
        duration: Duration(milliseconds: 3000),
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.red,
        content: Text("Failed to submit service request. Please try again."),
        duration: Duration(milliseconds: 3000),
      ));
    } finally {
      setServiceRequestLoad(false);
    }
  }

  List<ServiceRequestSalesMan> _serviceRequests = [];


  List<ServiceRequestSalesMan> get serviceRequests => _serviceRequests;


  // Fetch service requests from Firestore
  Future<void> fetchServiceRequests() async {
    try {
      _isLoading = true;
      notifyListeners();

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db.collection('SERVICE_REQUESTS').get();

      _serviceRequests = querySnapshot.docs
          .map((doc) => ServiceRequestSalesMan.fromFirestore(doc.data()))
          .toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error fetching service requests: $e');
      _isLoading = false;
      notifyListeners();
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

