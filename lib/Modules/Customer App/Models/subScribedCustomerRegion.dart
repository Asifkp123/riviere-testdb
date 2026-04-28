

class SubscribedCustomerRegion {
  String regionId;
  String regionName;
  String regionNameInArabic;
  bool isSelected;

  SubscribedCustomerRegion(this.regionId, this.regionName,this.regionNameInArabic, this.isSelected);

  factory SubscribedCustomerRegion.fromMap(Map<String, dynamic> map) {
    return SubscribedCustomerRegion(
      map['regionId'] ?? '',
      map['regionName'] ?? '',
      map['regionNameInArabic'] ?? '',
      map['isSelected'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'regionId': regionId,
      'regionName': regionName,
      'regionNameInArabic': regionNameInArabic,
      'isSelected': isSelected,
    };
  }
}
