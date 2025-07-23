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
  final String? customer_category;
  final String? customer_status;
  final String? route_number;
  final String? weekly_consumption;
  final String? custWhatsppNumber;
  final String? deliveryDay;
  final String? building_numbert;
  final double? customer_price;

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
    this.customer_category,
    this.customer_status,
    this.route_number,
    this.weekly_consumption,
    this.custWhatsppNumber,
    this.deliveryDay,
    this.building_numbert,
    this.customer_price,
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
      customer_category: map['CUSTOMER_CATEGORY'],
      customer_status: map['CUSTOMER_STATUS'],
      route_number: map['ROUTE_NUMBER'],
      weekly_consumption: map['WEEKLY_CONSUMPTION'],
      custWhatsppNumber: map['WHATSAPP_NUMBER'],
      deliveryDay: map['DELIVERY_DAY'],
      building_numbert: map['BUILDING_NUMBER'],
      // customer_price: map['CUSTOMER_PRICE'],
      customer_price: map['CUSTOMER_PRICE'] is String
          ? double.tryParse(map['CUSTOMER_PRICE']) ?? 0.0
          : (map['CUSTOMER_PRICE'] as double?),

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
      'CUSTOMER_CATEGORY': customer_category,
      "CUSTOMER_STATUS":customer_status,
      "ROUTE_NUMBER":route_number,
      "WEEKLY_CONSUMPTION":weekly_consumption,
      "CUSTOMER_WHATSAP":custWhatsppNumber,
      "DELIVERY_DAY":deliveryDay,
      "BUILDING_NUMBER": building_numbert,
      "CUSTOMER_PRICE": customer_price,

    };
  }
}