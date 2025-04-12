class StaffModel {
  final String name;
  final String phoneNumber;
  final String region;
  final String id;


  StaffModel({
    required this.name,
    required this.phoneNumber,
    required this.region,
    required this.id,
  });

  factory StaffModel.fromMap(Map<String, dynamic> map) {
    return StaffModel(
      name: map['STAFF_NAME'] ?? '',
      phoneNumber: map['STAFF_PHONE_NUMBER'] ?? '',
      region: map['STAFF_REGION'] ?? '',
      id: map['STAFF_ID'] ?? '',

    );
  }
}
