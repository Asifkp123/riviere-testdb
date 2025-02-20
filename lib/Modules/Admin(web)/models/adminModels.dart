class RegionModel{
  String regionId;
  String regionName;
  RegionModel(this.regionId,this.regionName);
}

class BuildingsDetails{
  String buildingId;
  String buldingRegion;
  String buldingRegionId;
  String buildingName;
  String buildingNumber;
  double buildingLatitude;
  double buildingLongitude;
  String buildingStreetName;
  BuildingsDetails(
      this.buildingId,
      this.buldingRegion,
      this.buldingRegionId,
      this.buildingName,
      this.buildingNumber,
      this.buildingLatitude,
      this.buildingLongitude,
      this.buildingStreetName,
      );
}

class StaffDetailsClass {
   String staffJobRole;
   String staffId;
   String staffRegion;
   String staffRegionId;
   String staffEmployeeId;
   String staffEmiratesId;
   String staffName;
   String staffImage;
   String staffPhoneNumber;
   String staffWhatsappNumber;
   List<String> staffRoute;
   List<String> staffRouteId;
   String activeCustomer;
   bool isDeactivated = false;

  // Constructor
  StaffDetailsClass(
     this.staffJobRole,
     this.staffId,
     this.staffRegion,
     this.staffRegionId,
     this.staffEmployeeId,
     this.staffEmiratesId,
     this.staffName,
     this.staffImage,
     this.staffPhoneNumber,
     this.staffWhatsappNumber,
     this.staffRoute,
     this.staffRouteId,
     this.activeCustomer,
      {this.isDeactivated = false}

  );
  }


class RouteDetails {
  String routeId;
  String routeNo;
  String region;
  String routeName;
  String addedBy;
  DateTime addedDate;

  RouteDetails(
    this.routeId,
    this.routeNo,
    this.region,
    this.routeName,
    this.addedBy,
    this.addedDate,
  );
}

class CustomerTypeModel {
  String custId;
  String custName;
  CustomerTypeModel(this.custId,this.custName);
}

class SupplierModel {
  String supplierId;
  String SupplierName;
  SupplierModel(this.supplierId,this.SupplierName);
}
// Product categories class.....
class ProductCategoriesClass {
  String productCategoryId;
  String productCategoryName;

  ProductCategoriesClass(
      this.productCategoryId,
      this.productCategoryName,
      );
}

// product get Class
class ProductClass {
  String productId;
  String productName;
  String productCategoryName;
  String productCategoryId;
  String productImage;
  String productDescription;
  String productAddedBy;
  final dynamic addedTime;
  String productAddedByName;

  ProductClass(
      this.productId,
      this.productName,
      this.productCategoryName,
      this.productCategoryId,
      this.productImage,
      this.productDescription,
      this.productAddedBy,
      this.addedTime,
      this.productAddedByName,

      );
}

// location vase product Price Class

class LocationPrice {
  String offPrice;
  String price;
  String offerPrice;

  LocationPrice(this.offPrice, this.price, this.offerPrice);
}
class LocationPrices {
  final LocationPrice dubai;
  final LocationPrice abuDhabi;
  final LocationPrice alAin;
  final LocationPrice sharjah;
  final LocationPrice ajman;

  LocationPrices({
    required this.dubai,
    required this.abuDhabi,
    required this.alAin,
    required this.sharjah,
    required this.ajman,
  });
}
class JobRollModel {
  String jobRollId;
  String jobRollTitle;
  JobRollModel(this.jobRollId, this.jobRollTitle);
}

class LocationsModel{
  String locationId;
  String locationName;
  String regionName;
  String routeNo;
  LocationsModel(this.locationId,this.locationName,this.regionName,this.routeNo);
}

class ComplaintModel{
  String complaintId;
  String complaintName;
  ComplaintModel(this.complaintId,this.complaintName);
}
class OfferModel{
  String offerId;
  String regionName;
  String offerImage;
  OfferModel(this.offerId,this.regionName,this.offerImage);
}

// notification class
class NotificationClass {
  String notificationId;
  String notificationTitle;
  String notificationDescription;
  String notificationAddedBy;
  String notificationAddedTime;
  String notificationJobRole;
  List<String> notificationRegionId;
  List<String> notificationRegionName;
  List<String> notificationRouteId;
  List<String> notificationRouteName;

  // Constructor
  NotificationClass(
      this.notificationId,
      this.notificationTitle,
      this.notificationDescription,
      this.notificationAddedBy,
      this.notificationAddedTime,
      this.notificationJobRole,
      this.notificationRegionId,
      this.notificationRegionName,
      this.notificationRouteId,
      this.notificationRouteName,
      );
}


// Future <void> addOffer(BuildContext context, String from, String oldId) async {
//   try {
//     isLoadingOffer = true;
//     notifyListeners();
//
//     if (_selectedOfferRegion.isEmpty) {
//       throw Exception('Please select a region first');
//     }
//
//     String downloadUrl = "";
//     String id = from == "NEW" ? DateTime.now().microsecondsSinceEpoch.toString() : oldId;
//     HashMap<String,dynamic>offerMap = HashMap();
//     offerMap["OFFER_ID"] = id;
//     offerMap["ADDED_DATE"] = DateTime.now();
//     offerMap["OFFER_REGION"] = _selectedOfferRegion;
//     offerMap["ADDED_BY"] = "";
//
//     // **1. Compress the image before uploading**
//     if (offerImage != null) {
//       try {
//         Uint8List compressedImage = await compressImage(offerImage!);
//         String time = DateTime.now().millisecondsSinceEpoch.toString();
//         Reference reference = FirebaseStorage.instance.ref().child('Images/offers/$time');
//
//         await reference.putData(
//           compressedImage,
//           SettableMetadata(contentType: 'image/jpeg'),
//         );
//
//         downloadUrl = await reference.getDownloadURL();
//         offerMap["OFFER_IMAGE"] = downloadUrl;
//       } catch (e) {
//         throw Exception('Failed to upload image: $e');
//       }
//     } else if (editOfferImage.isNotEmpty) {
//       offerMap["OFFER_IMAGE"] = editOfferImage;
//     } else {
//       throw Exception('Please select an image');
//     }
//
//     // **2. Use batch write for faster execution**
//     WriteBatch batch = db.batch();
//     batch.set(db.collection("OFFERS").doc(id), offerMap, SetOptions(merge: true));
//
//     await batch.commit(); // Perform all writes in a single operation
//
//     // Show SnackBar after successful operation
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor: Colors.green,
//         content: Text_Widget(text:
//         from == "NEW" ? "Successfully added offer" : "Successfully updated offer",fontSize: 14,fontweight: FontWeight.w400,
//             color: Colors.white),
//       ),
//
//     );
//     back(context);
//
//     if (from == "NEW") {
//       OfferModel newOffer = OfferModel(id, _selectedOfferRegion, downloadUrl);
//       offerModelList.insert(0, newOffer);
//     }
//     if(from=="EDIT"){
//       HashMap<String, Object> logmap = HashMap();
//       logmap["EDITED_BY"] = "";
//       logmap["EDITED_TIME"] = DateTime.now();
//       db
//           .collection("OFFERS")
//           .doc(oldId)
//           .collection("LOGS")
//           .doc(id)
//           .set(logmap, SetOptions(merge: true));
//     }
//     await getAllOffers();
//
//     _selectedOfferRegion = '';
//     offerImage = null;
//     editOfferImage = "";
//
//     isLoadingOffer = false;
//     notifyListeners();
//   } catch (e) {
//     isLoadingOffer = false;
//     notifyListeners();
//
//     //Show error message
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor: Colors.red,
//         content: Text_Widget(text:
//         'Failed to add offer: $e',fontSize:15,color: Colors.white,fontweight: FontWeight.w400,),
//
//       ),
//     );
//   }
// }
//
// void addComplaintCategory(BuildContext context, String from, String oldId) {
//   String id = oldId;
//   HashMap<String, Object> complaint = HashMap();
//   if (from == "NEW") {
//     id = DateTime.now().microsecondsSinceEpoch.toString();
//     complaint["COMPLAINT_ID"] = "C" + id;
//     complaint["ADDED_DATE"] = DateTime.now();
//   }
//
//   complaint["COMPLAINT"] = complaintNameController.text;
//   complaint["ADDED_BY"] = "";
//   db
//       .collection("COMPLAINT_CATEGORY")
//       .doc(id)
//       .set(complaint, SetOptions(merge: true));
//
//   if (from == "NEW") {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Text("Successfully Added"),
//       backgroundColor: Colors.green,
//     ));
//   } else {
//     HashMap<String, Object> logmap = HashMap();
//     logmap["EDITED_BY"] = "";
//     logmap["EDITED_TIME"] = DateTime.now();
//     db
//         .collection("COMPLAINT_CATEGORY")
//         .doc(oldId)
//         .collection("LOGS")
//         .doc(id)
//         .set(logmap, SetOptions(merge: true));
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Text("Edited successfully"),
//       backgroundColor: Colors.green,
//     ));
//   }
//   getComplaintCategory();
//   notifyListeners();
// }
