class VendorModel {
  String id;
  String vendorName;
  String description;

  VendorModel({
    required this.id,
    required this.vendorName,
    required this.description,
});

  factory VendorModel.fromMap(Map<String,dynamic>map){
    return VendorModel(
        id: map["VENDOR_ID"]??"",
        vendorName: map["VENDOR_NAME"]??"",
        description: map["DESCRIPTION"]??"-"
    );
  }
}
