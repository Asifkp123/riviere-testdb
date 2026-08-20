class PerformanceReportModel {
  final String staffName;
  final String staffType;
  final String region;
  final String route;
  final String product;
  final int quantity;

  const PerformanceReportModel({
    required this.staffName,
    required this.staffType,
    required this.region,
    required this.route,
    required this.product,
    required this.quantity,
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
    staffName: 'Ahmed Al-Mansoor',
    staffType: 'Sales Executive',
    region: 'Dubai',
    route: 'Route-102',
    product: '5 Gallon Bottle',
    quantity: 1350,
  ),
  PerformanceReportModel(
    staffName: 'Rashid Khan',
    staffType: 'Driver',
    region: 'Sharjah',
    route: 'Route-105',
    product: '5 Gallon Bottle',
    quantity: 1480,
  ),
  PerformanceReportModel(
    staffName: 'Mohammed Tariq',
    staffType: 'Sales Executive',
    region: 'Ajman',
    route: 'Route-108',
    product: 'Hot & Cold Dispenser',
    quantity: 58,
  ),
  PerformanceReportModel(
    staffName: 'Suresh Kumar',
    staffType: 'Driver',
    region: 'Dubai',
    route: 'Route-101',
    product: '5 Gallon Bottle',
    quantity: 1190,
  ),
  PerformanceReportModel(
    staffName: 'Fatima Al-Zaabi',
    staffType: 'Customer Care',
    region: 'Head Office',
    route: 'CC-01',
    product: 'Coupon Book (20 Tickets)',
    quantity: 225,
  ),
  PerformanceReportModel(
    staffName: 'John Doe',
    staffType: 'Service Technician',
    region: 'Dubai',
    route: 'Tech-03',
    product: 'Table Top Dispenser',
    quantity: 31,
  ),
  PerformanceReportModel(
    staffName: 'Ali Hassan',
    staffType: 'Sales Executive',
    region: 'Abu Dhabi',
    route: 'Route-201',
    product: '5 Gallon Bottle',
    quantity: 1155,
  ),
  PerformanceReportModel(
    staffName: 'Bilal Sheikh',
    staffType: 'Driver',
    region: 'Abu Dhabi',
    route: 'Route-204',
    product: '4 Gallon Bottle',
    quantity: 760,
  ),
  PerformanceReportModel(
    staffName: 'Youssef Salem',
    staffType: 'Sales Manager',
    region: 'Northern Emirates',
    route: 'All Routes',
    product: 'All Products',
    quantity: 5320,
  ),
  PerformanceReportModel(
    staffName: 'David Miller',
    staffType: 'Store Operator',
    region: 'Central Store',
    route: 'WH-01',
    product: 'Plastic Cups (200ml)',
    quantity: 450,
  ),
];
