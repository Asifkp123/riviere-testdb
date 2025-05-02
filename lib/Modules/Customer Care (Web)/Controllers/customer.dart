class Customer {
  final String id;
  final String? customerName;
  final String? customerPhone;
  final String? email;
  final String? streetName;
  final String? mainRoad;
  final String? landMark;
  final String? buildingName;
  final String? floor;
  final String? roomNumber;
  final String? location;
  final String? region;

  Customer({
    required this.id,
    this.customerName,
    this.customerPhone,
    this.email,
    this.streetName,
    this.mainRoad,
    this.landMark,
    this.buildingName,
    this.floor,
    this.roomNumber,
    this.location,
    this.region,
  });

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'], // Use original for display
      customerPhone: map['CUSTOMER_PHONE'],
      email: map['EMAIL_ID'], // Use original for display
      streetName: map['STREET_NAME'], // Use original for display
      mainRoad: map['MAIN_ROAD'], // Use original for display
      landMark: map['LAND_MARK'], // Use original for display
      buildingName: map['BUILDING_NAME'], // Use original for display
      floor: map['FLOOR'],
      roomNumber: map['ROOM_NUMBER'],
      location: map['LOCATION'],
      region: map['REGION'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'CUSTOMER_ID': id,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'EMAIL_ID': email,
      'STREET_NAME': streetName,
      'MAIN_ROAD': mainRoad,
      'LAND_MARK': landMark,
      'BUILDING_NAME': buildingName,
      'FLOOR': floor,
      'ROOM_NUMBER': roomNumber,
      'LOCATION': location,
      'REGION': region,
    };
  }
}