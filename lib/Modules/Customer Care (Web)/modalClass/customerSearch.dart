// class CustomerSearch{
//   String custId;
//   String customerName;
//   String customerPhone;
//   CustomerSearch(this.custId,this.customerName,this.customerPhone);
// }

class CustomerSearch {
  final String custId;
  final String customerName;
  final String customerPhone;
  final String customerRegion;
  final String customerLocation;
  final String buildingName;
  final String buildingNumber;
  final String routeNumber;
  final String floorNumber;
  final String roomNumber;
  final List<dynamic>  deliveryDay;
  final String? customerCode;

  CustomerSearch(
      this.custId,
      this.customerName,
      this.customerPhone,
      this.customerRegion,
      this.customerLocation,
      this.buildingName,
      this.buildingNumber,
      this.routeNumber,
      this.floorNumber,
      this.roomNumber,
      this.deliveryDay,
      this.customerCode,
      );

  // Add these methods for JSON conversion
  Map<String, dynamic> toJson() => {
    'custId': custId,
    'customerName': customerName,
    'customerPhone': customerPhone,
    'customerRegion':customerRegion,
    'customerLocation':customerLocation,
    'buildingName':buildingName,
    'buildingNumber':buildingNumber,
    'routeNumber':routeNumber,
    'floorNumber':floorNumber,
    'roomNumber':roomNumber,
    'deliveryDate':deliveryDay,
    'customerCode':customerCode,
  };

  factory CustomerSearch.fromJson(Map<String, dynamic> json) => CustomerSearch(
    json['custId'],
    json['customerName'],
    json['customerPhone'],
    json['customerRegion'],
    json['customerLocation'],
    json['buildingName'],
    json['buildingNumber'],
    json['routeNumber'],
    json['floorNumber'],
    json['roomNumber'],
    json['deliveryDate'],
    json['customerCode'],
  );
}
