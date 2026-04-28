class RegionDeliverySummary {
  final String regionId;
  final String regionName;
  int totalPhoneOrders;
  int completedBottles;
  int cancelledBottles;

  RegionDeliverySummary({
    required this.regionId,
    required this.regionName,
    this.totalPhoneOrders = 0,
    this.completedBottles = 0,
    this.cancelledBottles = 0,
  });
}
