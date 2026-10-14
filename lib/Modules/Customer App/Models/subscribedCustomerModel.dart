import 'package:cloud_firestore/cloud_firestore.dart';

class SubscribedCustomerModel {
  final String name;
  final String phone;
  final String whatsApp;
  final String email;
  final String countryCode;
  final String whatsAppCountryCode;
  final String customerId;
  final String buildingName;
  final String buildingNumber;
  final String buildingLocation;
  final String region;
  final String regionId;
  final String location;
  final String streetName;
  final String mainRoad;
  final String landmark;
  final String route;
  final String floor;
  final String roomNumber;
  final String nextServiceDate;
  final String price;
  final String serviceDay;
  final List<dynamic> phoneNumbers;
  final String customerImage;
  final String referralCode;
  final bool isSameAsMobile;
  final String newRegistered;
  final String customerCode;
  final double latitude;
  final double longitude;

  const SubscribedCustomerModel({
    this.name = '_',
    this.phone = '_',
    this.whatsApp = '_',
    this.email = '_',
    this.countryCode = '_',
    this.whatsAppCountryCode = '_',
    this.customerId = '_',
    this.buildingName = '_',
    this.buildingNumber = '_',
    this.buildingLocation = '_',
    this.region = '_',
    this.regionId = '_',
    this.location = '_',
    this.streetName = '_',
    this.mainRoad = '_',
    this.landmark = '_',
    this.route = '_',
    this.floor = '_',
    this.roomNumber = '_',
    this.nextServiceDate = '-',
    this.price = '_',
    this.serviceDay = '_',
    this.phoneNumbers = const [],
    this.customerImage = '',
    this.referralCode = '',
    this.isSameAsMobile = false,
    this.newRegistered = 'FALSE',
    this.customerCode = '',
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory SubscribedCustomerModel.fromMap(Map<String, dynamic> map) {
    // Compute next service date from LAST_SERVICE_DATE
    String nextServiceDate = '-';
    if (map['LAST_SERVICE_DATE'] != null) {
      final DateTime lastService =
      (map['LAST_SERVICE_DATE'] as Timestamp).toDate();
      final DateTime next = lastService.add(const Duration(days: 7));
      nextServiceDate =
      '${next.day.toString().padLeft(2, '0')}/${next.month.toString().padLeft(2, '0')}/${next.year}';
    }

    final dynamic sameAsMobileVal = map['SAME_AS_MOBILE'];
    bool isSameAsMobile = false;
    if (sameAsMobileVal is bool) {
      isSameAsMobile = sameAsMobileVal;
    } else if (sameAsMobileVal is String) {
      isSameAsMobile = sameAsMobileVal.toLowerCase() == 'true' ||
          sameAsMobileVal.toUpperCase() == 'YES';
    }

    return SubscribedCustomerModel(
      name: map['CUSTOMER_NAME'] ?? '_',
      phone: map['CUSTOMER_PHONE'] ?? '_',
      whatsApp: map['WHATSAPP_NUMBER'] ?? '_',
      email: map['CUSTOMER_EMAIL'] ?? '_',
      countryCode: map['COUNTRY_CODE'] ?? '_',
      whatsAppCountryCode: map['WHATSAPP_COUNTRY_CODE'] ?? '_',
      customerId: map['CUSTOMER_ID'] ?? '_',
      buildingName: map['BUILDING_NAME'] ?? '_',
      buildingNumber: map['BUILDING_NUMBER'] ?? '_',
      buildingLocation: map['BUILDING_LOCATION'] ?? '_',
      region: map['REGION'] ?? '_',
      regionId: map['REGION_ID'] ?? '_',
      location: map['LOCATION'] ?? '_',
      streetName: map['STREET_NAME'] ?? '_',
      mainRoad: map['MAIN_ROAD'] ?? '_',
      landmark: map['LANDMARK'] ?? '_',
      route: map['ROUTE_NUMBER'] ?? '_',
      floor: map['FLOOR'] ?? '_',
      roomNumber: map['ROOM_NUMBER'] ?? '_',
      price: map['CUSTOMER_PRICE']?.toString() ?? '_',
      serviceDay: map['DELIVERY_DAY'] is List
          ? (map['DELIVERY_DAY'] as List).join(', ')
          : (map['DELIVERY_DAY']?.toString() ?? '_'),
      phoneNumbers: map['CUSTOMER_PHONE_NUMBERS'] ?? [],
      customerImage: map['CUSTOMER_IMAGE'] ?? '',
      referralCode: map['REFERRAL_CODE'] ?? '',
      nextServiceDate: nextServiceDate,
      isSameAsMobile:  isSameAsMobile,
      newRegistered: map['NEW_REGISTERED']?.toString() ?? 'FALSE',
      customerCode: map['CUSTOMER_CODE']?.toString() ?? '_',
      latitude: (map['LATITUDE'] is num)
          ? (map['LATITUDE'] as num).toDouble()
          : (double.tryParse(map['LATITUDE']?.toString() ?? '0.0') ?? 0.0),
      longitude: (map['LONGITUDE'] is num)
          ? (map['LONGITUDE'] as num).toDouble()
          : (double.tryParse(map['LONGITUDE']?.toString() ?? '0.0') ?? 0.0),
    );
  }

  /// Returns an empty/default model (useful before data loads)
  factory SubscribedCustomerModel.empty() => const SubscribedCustomerModel();

  SubscribedCustomerModel copyWith({
    String? name,
    String? phone,
    String? whatsApp,
    String? email,
    String? countryCode,
    String? whatsAppCountryCode,
    String? customerId,
    String? buildingName,
    String? buildingNumber,
    String? buildingLocation,
    String? region,
    String? regionId,
    String? location,
    String? streetName,
    String? mainRoad,
    String? landmark,
    String? route,
    String? floor,
    String? roomNumber,
    String? nextServiceDate,
    String? price,
    String? serviceDay,
    List<dynamic>? phoneNumbers,
    String? photoUrl,
    String? referralCode,
    bool? isSameAsMobile,
    String? newRegistered,
    String? customerCode,
  }) {
    return SubscribedCustomerModel(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      whatsApp: whatsApp ?? this.whatsApp,
      email: email ?? this.email,
      countryCode: countryCode ?? this.countryCode,
      whatsAppCountryCode: whatsAppCountryCode ?? this.whatsAppCountryCode,
      customerId: customerId ?? this.customerId,
      buildingName: buildingName ?? this.buildingName,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      buildingLocation: buildingLocation ?? this.buildingLocation,
      region: region ?? this.region,
      regionId: regionId ?? this.regionId,
      location: location ?? this.location,
      streetName: streetName ?? this.streetName,
      mainRoad: mainRoad ?? this.mainRoad,
      landmark: landmark ?? this.landmark,
      route: route ?? this.route,
      floor: floor ?? this.floor,
      roomNumber: roomNumber ?? this.roomNumber,
      nextServiceDate: nextServiceDate ?? this.nextServiceDate,
      price: price ?? this.price,
      serviceDay: serviceDay ?? this.serviceDay,
      phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      customerImage: photoUrl ?? this.customerImage,
      referralCode: referralCode ?? this.referralCode,
      isSameAsMobile: isSameAsMobile ?? this.isSameAsMobile,
      newRegistered: newRegistered ?? this.newRegistered,
      customerCode: customerCode ?? this.customerCode,
    );
  }
}
