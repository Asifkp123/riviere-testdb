class Customer {
  final String id;
  final String? customerCode;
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
  final List<dynamic>? deliveryDay;
  final String? building_numbert;
  final double? customer_price;

  Customer({
    required this.id,
    this.customerCode,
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
      id: _safeString(map['CUSTOMER_ID'] ?? map['ENQUIRY_ID']),
      customerCode: _safeString(map['CUSTOMER_CODE']),
      customerName: _safeString(map['CUSTOMER_NAME']),
      customerPhone: _safeString(map['CUSTOMER_PHONE']),
      email: _safeString(map['EMAIL_ID']),
      streetName: _safeString(map['STREET_NAME']),
      mainRoad: _safeString(map['MAIN_ROAD']),
      landMark: _safeString(map['LAND_MARK']),
      buildingName: _safeString(map['BUILDING_NAME']),
      floor: _safeString(map['FLOOR']),
      roomNumber: _safeString(map['ROOM_NUMBER']),
      location: (map['BUILDING_LOCATION']?.toString().trim().isNotEmpty ?? false)
          ? map['BUILDING_LOCATION'].toString().trim()
          : (map['LOCATION']?.toString().trim().isNotEmpty ?? false)
              ? map['LOCATION'].toString().trim()
              : '-',
      region: _safeString(map['REGION']),
      customer_category: _safeString(map['CUSTOMER_CATEGORY']),
      customer_status: _safeString(map['CUSTOMER_STATUS'] ?? map['ENQUIRY_STATUS']),
      route_number: _safeString(map['ROUTE_NUMBER']),
      weekly_consumption: _safeString(map['CURRENT_WEEKLY_CONSUMPTION'] ?? map['WEEKLY_CONSUMPTION']),
      custWhatsppNumber: _safeString(map['WHATSAPP_NUMBER'] ?? map['CUSTOMER_WHATSAP']),
      deliveryDay: map['DELIVERY_DAY'] is List ? map['DELIVERY_DAY'] : (map['DELIVERY_DAY'] != null ? [map['DELIVERY_DAY']] : []),
      building_numbert: _safeString(map['BUILDING_NUMBER']),
      customer_price: map['CUSTOMER_PRICE'] is String
          ? double.tryParse(map['CUSTOMER_PRICE']) ?? 0.0
          : (map['CUSTOMER_PRICE'] as double?) ?? 0.0,
    );
  }

  /// Safely converts dynamic value to String, handling List<dynamic> and other types
  static String _safeString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is List) {
      // If it's a list, join the elements or return empty string
      return value.map((e) => e.toString()).join(', ');
    }
    return value.toString();
  }

  Map<String, dynamic> toMap() {
    return {
      'CUSTOMER_ID': id,
      'CUSTOMER_CODE': customerCode,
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
