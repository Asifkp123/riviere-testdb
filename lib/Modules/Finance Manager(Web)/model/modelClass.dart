class RegionModelForFc {
  String regionId;
  String regionName;
  bool isSelected;

  RegionModelForFc(this.regionId, this.regionName, this.isSelected);


  factory RegionModelForFc.fromMap(Map<String, dynamic> map) {
    return RegionModelForFc(
      map['REGION_ID'] ?? '',
      map['REGION_NAME'] ?? '',
      map['isSelected'] ?? false,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'regionId': regionId,
      'regionName': regionName,
      'isSelected': isSelected,
    };
  }
}