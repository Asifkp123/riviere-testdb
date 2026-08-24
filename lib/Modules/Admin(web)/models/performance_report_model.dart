class PerformanceReportModel {
  final String region;
  final String route;
  final String staffType;
  final String staffName;
  final int addedByStaffOrReference;
  final int addedByCompany;
  final int couponCustomerCount;

  const PerformanceReportModel({
    required this.region,
    required this.route,
    required this.staffType,
    required this.staffName,
    required this.addedByStaffOrReference,
    required this.addedByCompany,
    required this.couponCustomerCount,
  });
}

// Constant Filter Options
const List<String> kPerformanceStaffTypes = [
  'All Staff Types',
  'Sales Executive',
  'Sales Manager',
  'Driver',
  'Customer Care',
  'Service Technician',
  'Store Operator',
];

const List<String> kPerformanceStaffNames = [
  'All Staff',
  'Ahmed Al-Mansoor',
  'Rashid Khan',
  'Mohammed Tariq',
  'Suresh Kumar',
  'Fatima Al-Zaabi',
  'John Doe',
  'Ali Hassan',
  'Bilal Sheikh',
  'Youssef Salem',
  'David Miller',
];

const List<String> kPerformanceProducts = [
  'All Products',
  '5 Gallon Bottle',
  '4 Gallon Bottle',
  'Table Top Dispenser',
  'Hot & Cold Dispenser',
  'Manual Water Pump',
  'Plastic Cups (200ml)',
  'Bottle Cradle',
  'Coupon Book (20 Tickets)',
  'Coupon Book (50 Tickets)',
];

// Mock Performance Dataset
const List<PerformanceReportModel> kMockPerformanceReportData = [
  PerformanceReportModel(
    region: 'Dubai',
    route: 'Route-102',
    staffType: 'Sales Executive',
    staffName: 'Ahmed Al-Mansoor',
    addedByStaffOrReference: 145,
    addedByCompany: 85,
    couponCustomerCount: 92,
  ),
  PerformanceReportModel(
    region: 'Sharjah',
    route: 'Route-105',
    staffType: 'Driver',
    staffName: 'Rashid Khan',
    addedByStaffOrReference: 120,
    addedByCompany: 64,
    couponCustomerCount: 78,
  ),
  PerformanceReportModel(
    region: 'Ajman',
    route: 'Route-108',
    staffType: 'Sales Executive',
    staffName: 'Mohammed Tariq',
    addedByStaffOrReference: 88,
    addedByCompany: 42,
    couponCustomerCount: 56,
  ),
  PerformanceReportModel(
    region: 'Dubai',
    route: 'Route-101',
    staffType: 'Driver',
    staffName: 'Suresh Kumar',
    addedByStaffOrReference: 165,
    addedByCompany: 90,
    couponCustomerCount: 110,
  ),
  PerformanceReportModel(
    region: 'Head Office',
    route: 'CC-01',
    staffType: 'Customer Care',
    staffName: 'Fatima Al-Zaabi',
    addedByStaffOrReference: 210,
    addedByCompany: 140,
    couponCustomerCount: 135,
  ),
  PerformanceReportModel(
    region: 'Dubai',
    route: 'Tech-03',
    staffType: 'Service Technician',
    staffName: 'John Doe',
    addedByStaffOrReference: 45,
    addedByCompany: 30,
    couponCustomerCount: 28,
  ),
  PerformanceReportModel(
    region: 'Abu Dhabi',
    route: 'Route-201',
    staffType: 'Sales Executive',
    staffName: 'Ali Hassan',
    addedByStaffOrReference: 175,
    addedByCompany: 95,
    couponCustomerCount: 104,
  ),
  PerformanceReportModel(
    region: 'Abu Dhabi',
    route: 'Route-204',
    staffType: 'Driver',
    staffName: 'Bilal Sheikh',
    addedByStaffOrReference: 130,
    addedByCompany: 70,
    couponCustomerCount: 82,
  ),
  PerformanceReportModel(
    region: 'Northern Emirates',
    route: 'All Routes',
    staffType: 'Sales Manager',
    staffName: 'Youssef Salem',
    addedByStaffOrReference: 430,
    addedByCompany: 260,
    couponCustomerCount: 295,
  ),
  PerformanceReportModel(
    region: 'Central Store',
    route: 'WH-01',
    staffType: 'Store Operator',
    staffName: 'David Miller',
    addedByStaffOrReference: 35,
    addedByCompany: 20,
    couponCustomerCount: 18,
  ),
];
