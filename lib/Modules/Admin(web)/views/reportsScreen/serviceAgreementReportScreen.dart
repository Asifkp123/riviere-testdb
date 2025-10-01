import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../Customer Care (Web)/modalClass/modals.dart';
import '../../controllers/admin_controllers.dart';

class ServiceAgreementReportScreen extends StatelessWidget {
  ServiceAgreementReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  // List<String> columnsForNews = [
  //   'Region',
  //   'Route',
  //   'Date&Time',
  //   'Staff',
  //   'Sales Executive',
  //   'Customer Type',
  //   'Customer Name',
  //   'Customer ID',
  //   'Phone Number',
  //   'Service Day',
  //   'DSR Bottles',
  //   'Address',
  //   'Building Name',
  //   'Building Number',
  //   'Floor',
  //   'Room Number',
  //   'Active Date',
  //   'Deposit Gallon Bottles',
  //   'Facility Gallon Bottles',
  //   'Sales Gallon Bottles',
  //   'Facility Hot&Cool Dispenser',
  //   'Facility Bottle Rack',
  //   'Facility Mini Water Dispenser',
  // ];
  // List<List<String>> rowsForNews = [
  //   [
  //     'Dubai',
  //     'Route-101',
  //     '30/09/2024 10:30 AM',
  //     'John Doe',
  //     'Jane Smith',
  //     'Residential',
  //     'Alice Johnson',
  //     'CUST001',
  //     '0501234567',
  //     'Monday',
  //     '5',
  //     '123 Main St',
  //     'Building A',
  //     '12',
  //     '10',
  //     '101',
  //     '01/01/2024',
  //     '2',
  //     '3',
  //     '4',
  //     '1',
  //     '1',
  //     '0',
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-102',
  //     '01/10/2024 11:00 AM',
  //     'Michael Brown',
  //     'Emily Davis',
  //     'Commercial',
  //     'Bob Williams',
  //     'CUST002',
  //     '0502345678',
  //     'Tuesday',
  //     '6',
  //     '456 Elm St',
  //     'Building B',
  //     '20',
  //     '5',
  //     '202',
  //     '02/01/2024',
  //     '1',
  //     '2',
  //     '3',
  //     '0',
  //     '1',
  //     '1',
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-103',
  //     '02/10/2024 09:00 AM',
  //     'Chris Green',
  //     'David Wilson',
  //     'Residential',
  //     'Charlie Harris',
  //     'CUST003',
  //     '0503456789',
  //     'Wednesday',
  //     '7',
  //     '789 Pine St',
  //     'Building C',
  //     '22',
  //     '8',
  //     '303',
  //     '03/01/2024',
  //     '3',
  //     '4',
  //     '5',
  //     '2',
  //     '0',
  //     '1',
  //   ],
  //   [
  //     'Ajman',
  //     'Route-104',
  //     '03/10/2024 08:30 AM',
  //     'Patricia White',
  //     'Daniel Martinez',
  //     'Commercial',
  //     'Diana Clark',
  //     'CUST004',
  //     '0504567890',
  //     'Thursday',
  //     '8',
  //     '101 Maple St',
  //     'Building D',
  //     '30',
  //     '12',
  //     '404',
  //     '04/01/2024',
  //     '2',
  //     '3',
  //     '4',
  //     '1',
  //     '1',
  //     '0',
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-105',
  //     '04/10/2024 12:00 PM',
  //     'Linda Lewis',
  //     'Paul Walker',
  //     'Residential',
  //     'Eve Robinson',
  //     'CUST005',
  //     '0505678901',
  //     'Friday',
  //     '9',
  //     '202 Oak St',
  //     'Building E',
  //     '40',
  //     '6',
  //     '505',
  //     '05/01/2024',
  //     '1',
  //     '2',
  //     '3',
  //     '0',
  //     '1',
  //     '1',
  //   ],
  //   [
  //     'Dubai',
  //     'Route-106',
  //     '05/10/2024 02:00 PM',
  //     'George King',
  //     'Sarah Hall',
  //     'Commercial',
  //     'Frank Wright',
  //     'CUST006',
  //     '0506789012',
  //     'Saturday',
  //     '10',
  //     '303 Birch St',
  //     'Building F',
  //     '50',
  //     '7',
  //     '606',
  //     '06/01/2024',
  //     '2',
  //     '3',
  //     '4',
  //     '1',
  //     '1',
  //     '0',
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-107',
  //     '06/10/2024 03:30 PM',
  //     'Henry Scott',
  //     'Laura Young',
  //     'Residential',
  //     'Grace Adams',
  //     'CUST007',
  //     '0507890123',
  //     'Sunday',
  //     '11',
  //     '404 Cedar St',
  //     'Building G',
  //     '20',
  //     '9',
  //     '707',
  //     '07/01/2024',
  //     '1',
  //     '2',
  //     '3',
  //     '0',
  //     '1',
  //     '1',
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-108',
  //     '07/10/2024 04:00 PM',
  //     'Irene Baker',
  //     'Kevin Nelson',
  //     'Commercial',
  //     'Hannah Carter',
  //     'CUST008',
  //     '0508901234',
  //     'Monday',
  //     '12',
  //     '505 Spruce St',
  //     'Building H',
  //     '10',
  //     '11',
  //     '808',
  //     '08/01/2024',
  //     '3',
  //     '4',
  //     '5',
  //     '2',
  //     '0',
  //     '1',
  //   ],
  //   [
  //     'Ajman',
  //     'Route-109',
  //     '08/10/2024 05:30 PM',
  //     'Jackie Perez',
  //     'Louis Turner',
  //     'Residential',
  //     'Ivy Mitchell',
  //     'CUST009',
  //     '0509012345',
  //     'Tuesday',
  //     '13',
  //     '606 Willow St',
  //     'Building I',
  //     '20',
  //     '13',
  //     '909',
  //     '09/01/2024',
  //     '2',
  //     '3',
  //     '4',
  //     '1',
  //     '1',
  //     '0',
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-110',
  //     '09/10/2024 06:00 PM',
  //     'Karen Roberts',
  //     'Mark Phillips',
  //     'Commercial',
  //     'Jackie Evans',
  //     'CUST010',
  //     '0500123456',
  //     'Wednesday',
  //     '14',
  //     '707 Fir St',
  //     'Building J',
  //     '30',
  //     '15',
  //     '1010',
  //     '10/01/2024',
  //     '1',
  //     '2',
  //     '3',
  //     '0',
  //     '1',
  //     '1',
  //   ],
  // ];
  // List<String> headingsForExtra = [
  //   'Region',
  //   'Route',
  //   'Date&Time',
  //   'Extra Bottles',
  //   'Staff',
  //   'Staff Name',
  //   'Customer Type',
  //   'Customer Name',
  //   'Customer ID',
  //   'Phone Number',
  //   'Service Day',
  //   'DSR Bottles',
  //   'Address',
  //   'Building Name',
  //   'Building Number',
  //   'Floor',
  //   'Room Number',
  //   'Active Date',
  // ];
  // List<List<String>> rowDataForExtra = [
  //   [
  //     'Dubai',
  //     'Route-101',
  //     '30/09/2024 10:30 AM',
  //     '10',
  //     'John Doe',
  //     'Jane Smith',
  //     'Residential',
  //     'Alice Johnson',
  //     'CUST001',
  //     '0501234567',
  //     'Monday',
  //     '5',
  //     '123 Main St',
  //     'Building A',
  //     '10',
  //     '10',
  //     '101',
  //     '01/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-102',
  //     '01/10/2024 11:00 AM',
  //     '8',
  //     'Michael Brown',
  //     'Emily Davis',
  //     'Commercial',
  //     'Bob Williams',
  //     'CUST002',
  //     '0502345678',
  //     'Tuesday',
  //     '6',
  //     '456 Elm St',
  //     'Building B',
  //     '10',
  //     '5',
  //     '202',
  //     '02/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-103',
  //     '02/10/2024 09:00 AM',
  //     '12',
  //     'Chris Green',
  //     'David Wilson',
  //     'Residential',
  //     'Charlie Harris',
  //     'CUST003',
  //     '0503456789',
  //     'Wednesday',
  //     '7',
  //     '789 Pine St',
  //     'Building C',
  //     '10',
  //     '8',
  //     '303',
  //     '03/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-104',
  //     '03/10/2024 08:30 AM',
  //     '15',
  //     'Patricia White',
  //     'Daniel Martinez',
  //     'Commercial',
  //     'Diana Clark',
  //     'CUST004',
  //     '0504567890',
  //     'Thursday',
  //     '8',
  //     '101 Maple St',
  //     'Building D',
  //     '10',
  //     '12',
  //     '404',
  //     '04/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-105',
  //     '04/10/2024 12:00 PM',
  //     '9',
  //     'Linda Lewis',
  //     'Paul Walker',
  //     'Residential',
  //     'Eve Robinson',
  //     'CUST005',
  //     '0505678901',
  //     'Friday',
  //     '9',
  //     '202 Oak St',
  //     'Building E',
  //     '10',
  //     '6',
  //     '505',
  //     '05/01/2024'
  //   ],
  //   [
  //     'Dubai',
  //     'Route-106',
  //     '05/10/2024 02:00 PM',
  //     '11',
  //     'George King',
  //     'Sarah Hall',
  //     'Commercial',
  //     'Frank Wright',
  //     'CUST006',
  //     '0506789012',
  //     'Saturday',
  //     '10',
  //     '303 Birch St',
  //     'Building F',
  //     '10',
  //     '7',
  //     '606',
  //     '06/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-107',
  //     '06/10/2024 03:30 PM',
  //     '7',
  //     'Henry Scott',
  //     'Laura Young',
  //     'Residential',
  //     'Grace Adams',
  //     'CUST007',
  //     '0507890123',
  //     'Sunday',
  //     '11',
  //     '404 Cedar St',
  //     'Building G',
  //     '10',
  //     '9',
  //     '707',
  //     '07/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-108',
  //     '07/10/2024 04:00 PM',
  //     '13',
  //     'Irene Baker',
  //     'Kevin Nelson',
  //     'Commercial',
  //     'Hannah Carter',
  //     'CUST008',
  //     '0508901234',
  //     'Monday',
  //     '12',
  //     '505 Spruce St',
  //     'Building H',
  //     '10',
  //     '11',
  //     '808',
  //     '08/01/2024'
  //   ],
  // ];
  // List<String> headingsForReturned = [
  //   'Region',
  //   'Route',
  //   'Date&Time',
  //   'Returned Bottles',
  //   'Remarks',
  //   'Staff',
  //   'Staff Name',
  //   'Customer Type',
  //   'Customer Name',
  //   'Customer ID',
  //   'Phone Number',
  //   'Service Day',
  //   'DSR Bottles',
  //   'Address',
  //   'Building Name',
  //   'Building Number',
  //   'Floor',
  //   'Room Number',
  //   'Active Date',
  // ];
  // List<List<String>> rowDataForReturned = [
  //   [
  //     'Dubai',
  //     'Route-101',
  //     '30/09/2024 10:30 AM',
  //     '5',
  //     'Damaged',
  //     'John Doe',
  //     'Jane Smith',
  //     'Residential',
  //     'Alice Johnson',
  //     'CUST001',
  //     '0501234567',
  //     'Monday',
  //     '5',
  //     '123 Main St',
  //     'Building A',
  //     '12',
  //     '10',
  //     '101',
  //     '01/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-102',
  //     '01/10/2024 11:00 AM',
  //     '3',
  //     'Expired',
  //     'Michael Brown',
  //     'Emily Davis',
  //     'Commercial',
  //     'Bob Williams',
  //     'CUST002',
  //     '0502345678',
  //     'Tuesday',
  //     '6',
  //     '456 Elm St',
  //     'Building B',
  //     '20',
  //     '5',
  //     '202',
  //     '02/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-103',
  //     '02/10/2024 09:00 AM',
  //     '7',
  //     'Customer Request',
  //     'Chris Green',
  //     'David Wilson',
  //     'Residential',
  //     'Charlie Harris',
  //     'CUST003',
  //     '0503456789',
  //     'Wednesday',
  //     '7',
  //     '789 Pine St',
  //     'Building C',
  //     '22',
  //     '8',
  //     '303',
  //     '03/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-104',
  //     '03/10/2024 08:30 AM',
  //     '4',
  //     'Damaged',
  //     'Patricia White',
  //     'Daniel Martinez',
  //     'Commercial',
  //     'Diana Clark',
  //     'CUST004',
  //     '0504567890',
  //     'Thursday',
  //     '8',
  //     '101 Maple St',
  //     'Building D',
  //     '30',
  //     '12',
  //     '404',
  //     '04/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-105',
  //     '04/10/2024 12:00 PM',
  //     '6',
  //     'Expired',
  //     'Linda Lewis',
  //     'Paul Walker',
  //     'Residential',
  //     'Eve Robinson',
  //     'CUST005',
  //     '0505678901',
  //     'Friday',
  //     '9',
  //     '202 Oak St',
  //     'Building E',
  //     '40',
  //     '6',
  //     '505',
  //     '05/01/2024'
  //   ],
  //   [
  //     'Dubai',
  //     'Route-106',
  //     '05/10/2024 02:00 PM',
  //     '8',
  //     'Customer Request',
  //     'George King',
  //     'Sarah Hall',
  //     'Commercial',
  //     'Frank Wright',
  //     'CUST006',
  //     '0506789012',
  //     'Saturday',
  //     '10',
  //     '303 Birch St',
  //     'Building F',
  //     '50',
  //     '7',
  //     '606',
  //     '06/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-107',
  //     '06/10/2024 03:30 PM',
  //     '2',
  //     'Damaged',
  //     'Henry Scott',
  //     'Laura Young',
  //     'Residential',
  //     'Grace Adams',
  //     'CUST007',
  //     '0507890123',
  //     'Sunday',
  //     '11',
  //     '404 Cedar St',
  //     'Building G',
  //     '20',
  //     '9',
  //     '707',
  //     '07/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-108',
  //     '07/10/2024 04:00 PM',
  //     '9',
  //     'Expired',
  //     'Irene Baker',
  //     'Kevin Nelson',
  //     'Commercial',
  //     'Hannah Carter',
  //     'CUST008',
  //     '0508901234',
  //     'Monday',
  //     '12',
  //     '505 Spruce St',
  //     'Building H',
  //     '10',
  //     '11',
  //     '808',
  //     '08/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-109',
  //     '08/10/2024 05:30 PM',
  //     '3',
  //     'Customer Request',
  //     'Jackie Perez',
  //     'Louis Turner',
  //     'Residential',
  //     'Ivy Mitchell',
  //     'CUST009',
  //     '0509012345',
  //     'Tuesday',
  //     '13',
  //     '606 Willow St',
  //     'Building I',
  //     '20',
  //     '13',
  //     '909',
  //     '09/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-110',
  //     '09/10/2024 06:00 PM',
  //     '5',
  //     'Damaged',
  //     'Karen Roberts',
  //     'Mark Phillips',
  //     'Commercial',
  //     'Jackie Evans',
  //     'CUST010',
  //     '0500123456',
  //     'Wednesday',
  //     '14',
  //     '707 Fir St',
  //     'Building J',
  //     '30',
  //     '15',
  //     '1010',
  //     '10/01/2024'
  //   ],
  // ];

  // List<String> headingsForLost = [
  //   'Region',
  //   'Route',
  //   'Date&Time',
  //   'Lost Bottles',
  //   'Damaged Status',
  //   'Remarks',
  //   'Staff',
  //   'Staff Name',
  //   'Customer Type',
  //   'Customer Name',
  //   'Customer ID',
  //   'Phone Number',
  //   'Service Day',
  //   'DSR Bottles',
  //   'Address',
  //   'Building Name',
  //   'Building Number',
  //   'Floor',
  //   'Room Number',
  //   'Active Date',
  // ];
  // List<List<String>> rowDataForLost = [
  //   [
  //     'Dubai',
  //     'Route-101',
  //     '30/09/2024 10:30 AM',
  //     '5',
  //     'Yes',
  //     'Damaged during delivery',
  //     'John Doe',
  //     'Jane Smith',
  //     'Residential',
  //     'Alice Johnson',
  //     'CUST001',
  //     '0501234567',
  //     'Monday',
  //     '5',
  //     '123 Main St',
  //     'Building A',
  //     '12',
  //     '10',
  //     '101',
  //     '01/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-102',
  //     '01/10/2024 11:00 AM',
  //     '3',
  //     'No',
  //     'Lost in transit',
  //     'Michael Brown',
  //     'Emily Davis',
  //     'Commercial',
  //     'Bob Williams',
  //     'CUST002',
  //     '0502345678',
  //     'Tuesday',
  //     '6',
  //     '456 Elm St',
  //     'Building B',
  //     '20',
  //     '5',
  //     '202',
  //     '02/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-103',
  //     '02/10/2024 09:00 AM',
  //     '7',
  //     'Yes',
  //     'Damaged during unloading',
  //     'Chris Green',
  //     'David Wilson',
  //     'Residential',
  //     'Charlie Harris',
  //     'CUST003',
  //     '0503456789',
  //     'Wednesday',
  //     '7',
  //     '789 Pine St',
  //     'Building C',
  //     '22',
  //     '8',
  //     '303',
  //     '03/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-104',
  //     '03/10/2024 08:30 AM',
  //     '4',
  //     'No',
  //     'Lost at customer site',
  //     'Patricia White',
  //     'Daniel Martinez',
  //     'Commercial',
  //     'Diana Clark',
  //     'CUST004',
  //     '0504567890',
  //     'Thursday',
  //     '8',
  //     '101 Maple St',
  //     'Building D',
  //     '30',
  //     '12',
  //     '404',
  //     '04/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-105',
  //     '04/10/2024 12:00 PM',
  //     '6',
  //     'Yes',
  //     'Damaged in warehouse',
  //     'Linda Lewis',
  //     'Paul Walker',
  //     'Residential',
  //     'Eve Robinson',
  //     'CUST005',
  //     '0505678901',
  //     'Friday',
  //     '9',
  //     '202 Oak St',
  //     'Building E',
  //     '40',
  //     '6',
  //     '505',
  //     '05/01/2024'
  //   ],
  //   [
  //     'Dubai',
  //     'Route-106',
  //     '05/10/2024 02:00 PM',
  //     '8',
  //     'No',
  //     'Lost during delivery',
  //     'George King',
  //     'Sarah Hall',
  //     'Commercial',
  //     'Frank Wright',
  //     'CUST006',
  //     '0506789012',
  //     'Saturday',
  //     '10',
  //     '303 Birch St',
  //     'Building F',
  //     '50',
  //     '7',
  //     '606',
  //     '06/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-107',
  //     '06/10/2024 03:30 PM',
  //     '2',
  //     'Yes',
  //     'Damaged during transit',
  //     'Henry Scott',
  //     'Laura Young',
  //     'Residential',
  //     'Grace Adams',
  //     'CUST007',
  //     '0507890123',
  //     'Sunday',
  //     '11',
  //     '404 Cedar St',
  //     'Building G',
  //     '20',
  //     '9',
  //     '707',
  //     '07/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-108',
  //     '07/10/2024 04:00 PM',
  //     '9',
  //     'No',
  //     'Lost at warehouse',
  //     'Irene Baker',
  //     'Kevin Nelson',
  //     'Commercial',
  //     'Hannah Carter',
  //     'CUST008',
  //     '0508901234',
  //     'Monday',
  //     '12',
  //     '505 Spruce St',
  //     'Building H',
  //     '10',
  //     '11',
  //     '808',
  //     '08/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-109',
  //     '08/10/2024 05:30 PM',
  //     '3',
  //     'Yes',
  //     'Damaged at customer site',
  //     'Jackie Perez',
  //     'Louis Turner',
  //     'Residential',
  //     'Ivy Mitchell',
  //     'CUST009',
  //     '0509012345',
  //     'Tuesday',
  //     '13',
  //     '606 Willow St',
  //     'Building I',
  //     '20',
  //     '13',
  //     '909',
  //     '09/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-110',
  //     '09/10/2024 06:00 PM',
  //     '5',
  //     'No',
  //     'Lost during unloading',
  //     'Karen Roberts',
  //     'Mark Phillips',
  //     'Commercial',
  //     'Jackie Evans',
  //     'CUST010',
  //     '0500123456',
  //     'Wednesday',
  //     '14',
  //     '707 Fir St',
  //     'Building J',
  //     '30',
  //     '15',
  //     '1010',
  //     '10/01/2024'
  //   ],
  // ];

  // List<String> headingsForCancelled = [
  //   'Region',
  //   'Route',
  //   'Date&Time',
  //   'Cancelled Bottles',
  //   'Remarks',
  //   'Deposit Return',
  //   'Staff',
  //   'Staff Name',
  //   'Customer Type',
  //   'Customer Name',
  //   'Customer ID',
  //   'Phone Number',
  //   'Service Day',
  //   'DSR Bottles',
  //   'Address',
  //   'Building Name',
  //   'Building Number',
  //   'Floor',
  //   'Room Number',
  //   'Active Date',
  // ];
  // List<List<String>> rowDataForCancel = [
  //   [
  //     'Dubai',
  //     'Route-101',
  //     '30/09/2024 10:30 AM',
  //     '5',
  //     'Customer Request',
  //     'Yes',
  //     'John Doe',
  //     'Jane Smith',
  //     'Residential',
  //     'Alice Johnson',
  //     'CUST001',
  //     '0501234567',
  //     'Monday',
  //     '5',
  //     '123 Main St',
  //     'Building A',
  //     '12',
  //     '10',
  //     '101',
  //     '01/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-102',
  //     '01/10/2024 11:00 AM',
  //     '3',
  //     'Damaged',
  //     'No',
  //     'Michael Brown',
  //     'Emily Davis',
  //     'Commercial',
  //     'Bob Williams',
  //     'CUST002',
  //     '0502345678',
  //     'Tuesday',
  //     '6',
  //     '456 Elm St',
  //     'Building B',
  //     '20',
  //     '5',
  //     '202',
  //     '02/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-103',
  //     '02/10/2024 09:00 AM',
  //     '7',
  //     'Expired',
  //     'Yes',
  //     'Chris Green',
  //     'David Wilson',
  //     'Residential',
  //     'Charlie Harris',
  //     'CUST003',
  //     '0503456789',
  //     'Wednesday',
  //     '7',
  //     '789 Pine St',
  //     'Building C',
  //     '22',
  //     '8',
  //     '303',
  //     '03/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-104',
  //     '03/10/2024 08:30 AM',
  //     '4',
  //     'Customer Request',
  //     'No',
  //     'Patricia White',
  //     'Daniel Martinez',
  //     'Commercial',
  //     'Diana Clark',
  //     'CUST004',
  //     '0504567890',
  //     'Thursday',
  //     '8',
  //     '101 Maple St',
  //     'Building D',
  //     '30',
  //     '12',
  //     '404',
  //     '04/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-105',
  //     '04/10/2024 12:00 PM',
  //     '6',
  //     'Damaged',
  //     'Yes',
  //     'Linda Lewis',
  //     'Paul Walker',
  //     'Residential',
  //     'Eve Robinson',
  //     'CUST005',
  //     '0505678901',
  //     'Friday',
  //     '9',
  //     '202 Oak St',
  //     'Building E',
  //     '40',
  //     '6',
  //     '505',
  //     '05/01/2024'
  //   ],
  //   [
  //     'Dubai',
  //     'Route-106',
  //     '05/10/2024 02:00 PM',
  //     '8',
  //     'Expired',
  //     'No',
  //     'George King',
  //     'Sarah Hall',
  //     'Commercial',
  //     'Frank Wright',
  //     'CUST006',
  //     '0506789012',
  //     'Saturday',
  //     '10',
  //     '303 Birch St',
  //     'Building F',
  //     '50',
  //     '7',
  //     '606',
  //     '06/01/2024'
  //   ],
  //   [
  //     'Abu Dhabi',
  //     'Route-107',
  //     '06/10/2024 03:30 PM',
  //     '2',
  //     'Customer Request',
  //     'Yes',
  //     'Henry Scott',
  //     'Laura Young',
  //     'Residential',
  //     'Grace Adams',
  //     'CUST007',
  //     '0507890123',
  //     'Sunday',
  //     '11',
  //     '404 Cedar St',
  //     'Building G',
  //     '20',
  //     '9',
  //     '707',
  //     '07/01/2024'
  //   ],
  //   [
  //     'Al Ain',
  //     'Route-108',
  //     '07/10/2024 04:00 PM',
  //     '9',
  //     'Damaged',
  //     'No',
  //     'Irene Baker',
  //     'Kevin Nelson',
  //     'Commercial',
  //     'Hannah Carter',
  //     'CUST008',
  //     '0508901234',
  //     'Monday',
  //     '12',
  //     '505 Spruce St',
  //     'Building H',
  //     '10',
  //     '11',
  //     '808',
  //     '08/01/2024'
  //   ],
  //   [
  //     'Ajman',
  //     'Route-109',
  //     '08/10/2024 05:30 PM',
  //     '3',
  //     'Expired',
  //     'Yes',
  //     'Jackie Perez',
  //     'Louis Turner',
  //     'Residential',
  //     'Ivy Mitchell',
  //     'CUST009',
  //     '0509012345',
  //     'Tuesday',
  //     '13',
  //     '606 Willow St',
  //     'Building I',
  //     '20',
  //     '13',
  //     '909',
  //     '09/01/2024'
  //   ],
  //   [
  //     'Sharjah',
  //     'Route-110',
  //     '09/10/2024 06:00 PM',
  //     '5',
  //     'Customer Request',
  //     'No',
  //     'Karen Roberts',
  //     'Mark Phillips',
  //     'Commercial',
  //     'Jackie Evans',
  //     'CUST010',
  //     '0500123456',
  //     'Wednesday',
  //     '14',
  //     '707 Fir St',
  //     'Building J',
  //     '30',
  //     '15',
  //     '1010',
  //     '10/01/2024'
  //   ],
  // ];

  // Widget _buildDataTable(
  //     List<String> columns, List<List<String>> rows, BuildContext context) {
  //   final paginationProvider = Provider.of<PaginationProvider>(context);
  //   final paginatedRows = paginationProvider.getPaginatedData(rows);
  //
  //   final startIndex =
  //       (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;
  //
  //   return SizedBox(
  //     width: double.infinity,
  //     child: SingleChildScrollView(
  //       scrollDirection: Axis.horizontal,
  //       child: ConstrainedBox(
  //         constraints:
  //             BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
  //         child: Theme(
  //           data: Theme.of(context).copyWith(
  //             dataTableTheme: DataTableThemeData(
  //               headingTextStyle: const TextStyle(
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w500,
  //                 color: Colors.white,
  //               ),
  //               dataTextStyle: const TextStyle(fontSize: 14),
  //               horizontalMargin: 12,
  //               columnSpacing: 20,
  //               dividerThickness: 0.5,
  //               headingRowColor: MaterialStateProperty.all(blueF3FF),
  //             ),
  //           ),
  //           child: DataTable(
  //             border: TableBorder.all(
  //               color: Colors.white,
  //               width: 1.5,
  //             ),
  //             decoration: const BoxDecoration(
  //               color: Colors.white,
  //             ),
  //             columns: [
  //               const DataColumn(
  //                 label: Text(
  //                   'SL',
  //                   style: TextStyle(
  //                       color: black1111,
  //                       fontSize: 14,
  //                       fontWeight: FontWeight.w600),
  //                 ),
  //               ),
  //               ...columns.map((column) => DataColumn(
  //                     label: Text(
  //                       column,
  //                       style: const TextStyle(
  //                           color: black1111,
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w600),
  //                     ),
  //                   )),
  //             ],
  //             rows: List.generate(
  //               paginatedRows.length,
  //               (index) => DataRow(
  //                 color: MaterialStateProperty.all(
  //                   index.isEven ? Colors.white : whiteF5F5,
  //                 ),
  //                 cells: [
  //                   DataCell(Text(
  //                     '${startIndex + index + 1}',
  //                     style: const TextStyle(
  //                         color: Color(0xFF545454),
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w600),
  //                   )),
  //                   ...paginatedRows[index].map((cell) => DataCell(Text(
  //                         cell,
  //                         style: const TextStyle(
  //                             color: Color(0xFF545454),
  //                             fontSize: 14,
  //                             fontWeight: FontWeight.w600),
  //                       ))),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
  //
  // Widget _buildPagination(List<List<String>> currentRows) {
  //   return Consumer<PaginationProvider>(
  //     builder: (context, paginationProvider, child) {
  //       int totalItems = currentRows.length;
  //       int itemsPerPage = paginationProvider.itemsPerPage;
  //       int totalPages = (totalItems / itemsPerPage).ceil();
  //       int currentPage = paginationProvider.currentPage;
  //
  //       // Don't show pagination if there's only one page
  //       if (totalPages <= 1) return const SizedBox();
  //
  //       if (totalPages <= 1) return const SizedBox();
  //
  //       return Container(
  //         padding: const EdgeInsets.symmetric(vertical: 8),
  //         decoration: const BoxDecoration(
  //           color: whiteFFFF,
  //           boxShadow: [
  //             BoxShadow(
  //               color: Color(0x1F000000),
  //               offset: Offset(0, -1),
  //               blurRadius: 16.6,
  //             ),
  //           ],
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             // Previous page button
  //             IconButton(
  //               icon: const Icon(Icons.chevron_left),
  //               onPressed: currentPage > 1
  //                   ? () => paginationProvider.previousPage()
  //                   : null,
  //               color: currentPage > 1 ? const Color(0xFF3F9DE0) : Colors.grey,
  //             ),
  //
  //             // First page
  //             if (totalPages > 0)
  //               _buildPageButton(1, currentPage, paginationProvider),
  //
  //             // Ellipsis if needed
  //             if (currentPage > 3)
  //               const Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: 8),
  //                 child: Text('...', style: TextStyle(color: Colors.grey)),
  //               ),
  //
  //             // Current page and surrounding pages
  //             for (int i = math.max(2, currentPage - 1);
  //                 i <= math.min(totalPages - 1, currentPage + 1);
  //                 i++)
  //               _buildPageButton(i, currentPage, paginationProvider),
  //
  //             // Ellipsis if needed
  //             if (currentPage < totalPages - 2)
  //               const Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: 8),
  //                 child: Text('...', style: TextStyle(color: Colors.grey)),
  //               ),
  //
  //             // Last page
  //             if (totalPages > 1)
  //               _buildPageButton(totalPages, currentPage, paginationProvider),
  //
  //             // Next page button
  //             IconButton(
  //               icon: const Icon(Icons.chevron_right),
  //               onPressed: currentPage < totalPages
  //                   ? () => paginationProvider.nextPage(totalPages)
  //                   : null,
  //               color: currentPage < totalPages
  //                   ? const Color(0xFF3F9DE0)
  //                   : Colors.grey,
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
  //
  // Widget _buildPageButton(
  //     int pageNum, int currentPage, PaginationProvider provider) {
  //   return TextButton(
  //     onPressed: () => provider.setPage(pageNum),
  //     child: Text(
  //       '$pageNum',
  //       style: TextStyle(
  //         color: currentPage == pageNum ? const Color(0xFF3F9DE0) : Colors.grey,
  //         fontWeight:
  //             currentPage == pageNum ? FontWeight.bold : FontWeight.normal,
  //       ),
  //     ),
  //   );
  // }

  // Widget _getTableForFilter(String filter, BuildContext context) {
  //   final paginationProvider =
  //       Provider.of<PaginationProvider>(context, listen: false);
  //   paginationProvider.setTableType(filter);
  //
  //   List<List<String>> currentRows;
  //   List<String> currentColumns;
  //
  //   switch (filter) {
  //     case 'New':
  //       currentColumns = columnsForNews;
  //       currentRows = rowsForNews;
  //       break;
  //     case 'Extra':
  //       currentColumns = headingsForExtra;
  //       currentRows = rowDataForExtra;
  //       break;
  //     case 'Return':
  //       currentColumns = headingsForReturned;
  //       currentRows = rowDataForReturned;
  //       break;
  //     case 'Lost':
  //       currentColumns = headingsForLost;
  //       currentRows = rowDataForLost;
  //       break;
  //     case 'Cancel':
  //       currentColumns = headingsForCancelled;
  //       currentRows = rowDataForCancel;
  //       break;
  //     default:
  //       currentColumns = columnsForNews;
  //       currentRows = rowsForNews;
  //   }
  //
  //   return Column(
  //     children: [
  //       _buildDataTable(currentColumns, currentRows, context),
  //       // if (currentRows.isNotEmpty)
  //       //   Padding(
  //       //     padding: const EdgeInsets.all(16),
  //       //     child: _buildPagination(currentRows),
  //       //   ),
  //     ],
  //   );
  // }
// Simple version - just replace your existing method

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<AdminProvider>(
            builder: (context1, filterProvider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset:
                              const Offset(0, 4), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        sidebarProvider.isReportSidebarVisible == false
                            ? Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: whiteF4F5,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: InkWell(
                                      onTap: () {
                                        sidebarProvider
                                            .toggleReportSidebarVisibility();
                                      },
                                      child: Image.asset(
                                        'assets/arrow-right-double.png',
                                        scale: 4,
                                      )),
                                ),
                              )
                            : SizedBox(),
                        SizedBox(width: 16),
                        Text_Widget(
                          text: "Service Agreement Report",
                          fontSize: 22,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  // Filter Chips

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Container(
                          width: 250,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                            // color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(
                                    0, 1), // changes position of shadow
                              ),
                            ],
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              fillColor: whiteFFFF,
                              filled: true,
                              hintText: 'Search Name,ID,Building Name',
                              prefixIcon: Padding(
                                padding: EdgeInsets.only(left: 10.0),
                                child: Icon(Icons.search),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        Expanded(
                          flex: 14,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    homeProvider.selectFromDate(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      color: Colors.white,
                                      border: Border.all(color: Colors.grey),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          homeProvider
                                              .formattedSelectedFromDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    homeProvider.selectToDate(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      color: Colors.white,
                                      border: Border.all(color: Colors.grey),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          homeProvider.formattedSelectedToDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: DropdownButtonExample(
                                      options: [
                                        'Selected Region',
                                        'All',
                                        'Dubai',
                                        'Sharjah',
                                        'Al Ain',
                                        'Ajman',
                                        'Abu Dhabi'
                                      ],
                                      initialValue: 'Selected Region',
                                    ),
                                  )),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Route",
                                      options: const [
                                        '101',
                                        '102',
                                        '103',
                                        '104',
                                        '105',
                                        '106'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    ),
                                  )),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: DropdownButtonExample(
                                      options: [
                                        'Selected Product',
                                        'All',
                                        'Pet Bottles',
                                        'Five Gallon',
                                        'Hot & Cool Dispenser',
                                        'Bottle Rack',
                                        'Manual Pump',
                                        'Tissue',
                                        'Mini Water Dispenser'
                                      ],
                                      initialValue: 'Selected Product',
                                    ),
                                  )),
                            ],
                          ),
                        ),

                        SizedBox(width: 10.0),
                        // Expanded(flex: 2, child: SizedBox()),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(27)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Search',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Container(
                                height: 50,
                                width: 50,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: Border.all(color: grey),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.replay,
                                    size: 30,
                                    color: black0000,
                                  ),
                                )),
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: blue3F9D)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/excel.png',
                                scale: 4,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16.0, bottom: 16.0, right: 16.0),
                    child: Row(
                      children: [
                        Row(
                          children: ['New', 'Extra', 'Return', 'Lost', 'Cancel']
                              .map((filter) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: InkWell(
                                onTap: () {
                                  filterProvider
                                      .setSelectedServiceAgreementFilter(
                                          filter == 'New'?'NEW':filter == 'Extra'?'EXTRA':filter == 'Return'?'RETURN'
                                              :filter == 'Lost'?'LOST':filter == 'Cancel'?'CANCEL':'NEW', context);
                                },
                                child: Container(
                                  height: 45,
                                  width: 100,
                                  padding: const EdgeInsets.only(
                                      top: 8, bottom: 8, left: 16, right: 16),
                                  decoration: BoxDecoration(
                                    color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? const Color(0xFF3F9DE0) : Colors.white
                                        :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? const Color(0xFF3F9DE0) : Colors.white
                                        :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? const Color(0xFF3F9DE0) : Colors.white
                                        :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? const Color(0xFF3F9DE0) : Colors.white
                                        :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? const Color(0xFF3F9DE0) : Colors.white
                                        :Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 6,
                                        spreadRadius: -0.25,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        filter,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? Colors.white : Colors.black
                                              :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? Colors.white : Colors.black
                                              :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? Colors.white : Colors.black
                                              :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? Colors.white : Colors.black
                                              :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? Colors.white : Colors.black
                                              :Colors.black,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: DropdownButtonExample(
                                options: [
                                  'Customer Type',
                                  'Residence Customer',
                                  'Corporate customer',
                                  'Watch Man',
                                  'Shop',
                                ],
                                initialValue: 'Customer Type',
                              ),
                            )),
                        sizedBoxWT10,
                        Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: DropdownButtonExample(
                                options: [
                                  'Service Day',
                                  'Monday',
                                  'Tuesday',
                                  'Wednesday',
                                  'Thursday',
                                  'Saturday',
                                  'Sunday',
                                ],
                                initialValue: 'Service Day',
                              ),
                            )),
                        sizedBoxWT10,
                        Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: DropdownButtonExample(
                                options: [
                                  'Sales Executive',
                                  'John Doe',
                                  'Jane Smith',
                                  'Michael Brown',
                                  'Emily Davis',
                                  'Chris Green',
                                  'David Wilson',
                                  'Patricia White',
                                  'Daniel Martinez',
                                  'Linda Lewis',
                                  'Paul Walker',
                                ],
                                initialValue: 'Sales Executive',
                              ),
                            )),
                        sizedBoxWT10,
                        Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: DropdownButtonExample(
                                options: [
                                  'Salesman',
                                  'George King',
                                  'Sarah Hall',
                                  'Henry Scott',
                                  'Laura Young',
                                  'Irene Baker',
                                  'Kevin Nelson',
                                  'Jackie Perez',
                                  'Louis Turner',
                                  'Karen Roberts',
                                  'Mark Phillips',
                                  'Jackie Evans'
                                ],
                                initialValue: 'Salesman',
                              ),
                            )),
                      ],
                    ),
                  ),

                  // Data Table
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _getTableForFilter(
                        filterProvider.selectedServiceAgreementFilter, context),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.all(16),
                  //   child: _buildPagination(filterProvider
                  //               .selectedServiceAgreementFilter ==
                  //           'New'
                  //       ? rowsForNews
                  //       : filterProvider.selectedServiceAgreementFilter ==
                  //               'Extra'
                  //           ? rowDataForExtra
                  //           : filterProvider.selectedServiceAgreementFilter ==
                  //                   'Return'
                  //               ? rowDataForReturned
                  //               : filterProvider
                  //                           .selectedServiceAgreementFilter ==
                  //                       'Lost'
                  //                   ? rowDataForLost
                  //                   : rowDataForCancel),
                  // ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          final dateProvider =
              Provider.of<AdminWebProvider>(context, listen: false);
          if (isFromDate) {
            dateProvider.setFromDate(selectedDate);
          } else {
            dateProvider.setToDate(selectedDate);
          }
        }
      },
      child: Consumer<AdminWebProvider>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('MM/dd/yyyy');
          if (isFromDate && dateProvider.fromDate != null) {
            displayText = dateFormatter.format(dateProvider.fromDate!);
          } else if (!isFromDate && dateProvider.toDate != null) {
            displayText = dateFormatter.format(dateProvider.toDate!);
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          items: [],
          onChanged: (value) {},
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: blueEDFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt600,
                  color: black1111,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: wt600,
                  color: black2129,
                ),
              )),
        ],
      ),
    );
  }
}

// ==================== NEW AGREEMENT TABLE ====================
class NewAgreementTable extends StatelessWidget {
  const NewAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
        agreementProvider.filterServiceAgreementReportList
    );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 40,
              dataRowMaxHeight: double.infinity,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
              border: TableBorder.all(color: Colors.white, width: 1.5),
              columns: const [
                DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Date&Time', style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff', style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Type',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Name',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer ID',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Phone Number',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Service Day',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('DSR Bottles',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Address',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Name',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Number',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Floor',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Room Number',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Products & Quantity',  style: TextStyle(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),

              ],
              rows: List.generate(paginatedModels.length, (index) {
                final model = paginatedModels[index];
                final dateTime = _formatDateTime(model.addedByDateMillis);

                return DataRow(
                  color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : const Color(0xFFF5F5F5)
                  ),
                  cells: [
                    DataCell(Text('${startIndex + index + 1}')),
                    DataCell(Text(model.region,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.route,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(dateTime,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedByName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerType,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerId,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerPhone,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.serviceDay,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.streetName??'',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingNumber,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(_buildProductAndQuantityCell(model)),

                  ],
                );
              }),
            ),
          ),
          const paginationWidget()
        ],
      ),
    );
  }

  String _formatDateTime(int millis) {
    if (millis == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}

Widget _buildProductAndQuantityCell(ServiceAgreementModel model) {
  final List<String> productNames = [];
  final List<String> productQuantities = [];

  /// Five Gallon (Deposit / Facility / Sales)
  if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
    productNames.add("Five Gallon - Deposit");
    productQuantities.add(model.fiveGallonBottle?['DEPOSIT'].toString() ?? "0");
  }
  if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
    productNames.add("Five Gallon - Facility");
    productQuantities.add(model.fiveGallonBottle?['FACILITY'].toString() ?? "0");
  }
  if ((model.fiveGallonBottle?['TOTAL_COUNT'] ?? 0) > 0) {
    productNames.add("Five Gallon - Sales");
    productQuantities.add(model.fiveGallonBottle?['TOTAL_COUNT'].toString() ?? "0");
  }

  /// Other Products
  if ((model.products?['HOT_COOL_DISPENSER'] ?? 0) > 0) {
    productNames.add("Hot & Cool Dispenser");
    productQuantities.add(model.products?['HOT_COOL_DISPENSER'].toString() ?? "0");
  }
  if ((model.products?['BOTTLE_RACK'] ?? 0) > 0) {
    productNames.add("Bottle Rack");
    productQuantities.add(model.products?['BOTTLE_RACK'].toString() ?? "0");
  }
  if ((model.products?['MINI_DISPENSER'] ?? 0) > 0) {
    productNames.add("Mini Dispenser");
    productQuantities.add(model.products?['MINI_DISPENSER'].toString() ?? "0");
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: productNames.isEmpty
          ? [Text("")]
          : List.generate(productNames.length, (i) {
        return Text("${productNames[i]} - ${productQuantities[i]}",
          style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600),);
      }),
    ),
  );
}


// ==================== EXTRA AGREEMENT TABLE ====================
class ExtraAgreementTable extends StatelessWidget {
  const ExtraAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator()));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
        agreementProvider.filterServiceAgreementReportList
    );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 40,
              dataRowMaxHeight: double.infinity,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
              border: TableBorder.all(color: Colors.white, width: 1.5),          columns: const [
                DataColumn(label: Text('SL', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Extra Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
              ],
              rows: List.generate(paginatedModels.length, (index) {
                final model = paginatedModels[index];
                final dateTime = _formatDateTime(model.addedByDateMillis);

                return DataRow(
                  color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  cells: [
                    DataCell(Text('${startIndex + index + 1}')),
                    DataCell(Text(model.region,style: const TextStyle(
                color: Color(0xFF545454),
                fontSize: 14,
                fontWeight: FontWeight.w600),),),
                    DataCell(Text(model.route,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(dateTime,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text((model.extraDeposit + model.extraFacility).toString())),
                    DataCell(Text(model.addedById,style: const TextStyle(
                color: Color(0xFF545454),
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedByName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerType,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerId,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerPhone,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.serviceDay,
                      style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.dsrBottle.toString(),
                      style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.streetName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingNumber,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(_buildProductAndQuantityCell(model)),
                  ],
                );
              }),
            ),
          ),
        ),
        const paginationWidget()      ],
    );
  }

  String _formatDateTime(int millis) {
    if (millis == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}

// ==================== RETURN AGREEMENT TABLE ====================
class ReturnAgreementTable extends StatelessWidget {
  const ReturnAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator()));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
        agreementProvider.filterServiceAgreementReportList
    );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 40,
              dataRowMaxHeight: double.infinity,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
              border: TableBorder.all(color: Colors.white, width: 1.5),
              columns: const [
                DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Returned Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
              ],
              rows: List.generate(paginatedModels.length, (index) {
                final model = paginatedModels[index];
                final dateTime = _formatDateTime(model.addedByDateMillis);

                return DataRow(
                  color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  cells: [
                    DataCell(Text('${startIndex + index + 1}')),
                    DataCell(Text(model.region,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.route,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(dateTime,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.remark,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedById,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedByName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerType,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerId,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerPhone,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.serviceDay,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.streetName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingNumber,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(_buildProductAndQuantityCell(model)),
                  ],
                );
              }),
            ),
          ),
        ),
        const paginationWidget()
      ],
    );
  }

  String _formatDateTime(int millis) {
    if (millis == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}

// ==================== LOST AGREEMENT TABLE ====================
class LostAgreementTable extends StatelessWidget {
  const LostAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator()));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
        agreementProvider.filterServiceAgreementReportList
    );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 40,
              dataRowMaxHeight: double.infinity,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
              border: TableBorder.all(color: Colors.white, width: 1.5),
              columns: const [
                DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Date&Time',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Lost Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Remarks',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
              ],
              rows: List.generate(paginatedModels.length, (index) {
                final model = paginatedModels[index];
                final dateTime = _formatDateTime(model.addedByDateMillis);

                return DataRow(
                  color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  cells: [
                    DataCell(Text('${startIndex + index + 1}')),
                    DataCell(Text(model.region,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.route,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(dateTime,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.remark,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedById,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedByName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerType,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerId,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerPhone,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.serviceDay,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.streetName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingNumber,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(_buildProductAndQuantityCell(model)),
                  ],
                );
              }),
            ),
          ),
        ),
        const paginationWidget()
      ],
    );
  }

  String _formatDateTime(int millis) {
    if (millis == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}

// ==================== CANCEL AGREEMENT TABLE ====================
class CancelAgreementTable extends StatelessWidget {
  const CancelAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator()));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
        agreementProvider.filterServiceAgreementReportList
    );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 40,
              dataRowMaxHeight: double.infinity,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
              border: TableBorder.all(color: Colors.white, width: 1.5),
              columns: const [
                DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Cancelled Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Staff Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
                DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
              ],
              rows: List.generate(paginatedModels.length, (index) {
                final model = paginatedModels[index];
                final dateTime = _formatDateTime(model.addedByDateMillis);

                return DataRow(
                  color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  cells: [
                    DataCell(Text('${startIndex + index + 1}')),
                    DataCell(Text(model.region,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.route,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(dateTime,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.remark,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedById,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.addedByName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerType,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerId,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.customerPhone,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.serviceDay,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.streetName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingName,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.buildingNumber,style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),)),
                    DataCell(_buildProductAndQuantityCell(model)),
                  ],
                );
              }),
            ),
          ),
        ),
        const paginationWidget()
      ],
    );
  }

  String _formatDateTime(int millis) {
    if (millis == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}

Widget _getTableForFilter(String filter, BuildContext context) {
  switch (filter) {
    case 'NEW':
      return const NewAgreementTable();
    case 'EXTRA':
      return const ExtraAgreementTable();
    case 'RETURN':
      return const ReturnAgreementTable();
    case 'LOST':
      return const LostAgreementTable();
    case 'CANCEL':
      return const CancelAgreementTable();
    default:
      return const NewAgreementTable();
  }
}



class FirestorePaginationWidget extends StatelessWidget {
  final int totalDocCount;
  final int pageSize;
  final int currentPageIndex;
  final bool isLoading;
  final String callType;
  final Function(int pageIndex, String callType) onPageSelected;
  final Function() onPreviousPage;
  final Function(String callType) onNextPage;
  final Color selectedColor;
  final Color unselectedColor;
  final Color borderColor;
  final Color textColor;
  final Color selectedTextColor;

  const FirestorePaginationWidget({
    Key? key,
    required this.totalDocCount,
    required this.pageSize,
    required this.currentPageIndex,
    required this.isLoading,
    required this.callType,
    required this.onPageSelected,
    required this.onPreviousPage,
    required this.onNextPage,
    this.selectedColor = const Color(0xFF3F9DFF),
    this.unselectedColor = Colors.white,
    this.borderColor = const Color(0xFF9B9B9B),
    this.textColor = const Color(0xFF111111),
    this.selectedTextColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalDocCount / pageSize).ceil();
    final int displayPage = currentPageIndex + 1; // Convert 0-based to 1-based for display

    print('Pagination Widget: totalDocs=$totalDocCount, pageSize=$pageSize, '
        'totalPages=$totalPages, currentIndex=$currentPageIndex, displayPage=$displayPage');

    if (totalPages <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width - 32,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button
            _buildPageButton(
              icon: Icons.chevron_left,
              onPressed: currentPageIndex > 0 && !isLoading
                  ? () {
                print('Previous button pressed, currentIndex: $currentPageIndex');
                onPreviousPage();
              }
                  : null,
            ),

            // Page Number Buttons
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
                  (index) {
                // Calculate which page numbers to show
                int startPage = displayPage > 3 ? displayPage - 2 : 1;
                if (startPage + 4 > totalPages) {
                  startPage = (totalPages - 4).clamp(1, totalPages);
                }
                final pageNumber = startPage + index;
                final pageIndex = pageNumber - 1; // Convert back to 0-based index

                return _buildPageButton(
                  text: pageNumber.toString(),
                  isSelected: pageIndex == currentPageIndex,
                  onPressed: !isLoading
                      ? () {
                    print('Selecting page: $pageNumber (index: $pageIndex)');
                    onPageSelected(pageIndex, callType);
                  }
                      : null,
                );
              },
            ),

            // Next Button
            _buildPageButton(
              icon: Icons.chevron_right,
              onPressed: currentPageIndex < totalPages - 1 && !isLoading
                  ? () {
                print('Next button pressed, currentIndex: $currentPageIndex, totalPages: $totalPages');
                onNextPage(callType);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: onPressed == null ? borderColor.withOpacity(0.3) : borderColor,
            ),
          ),
          child: Center(
            child: text != null
                ? Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? selectedTextColor : textColor,
              ),
            )
                : Icon(
              icon,
              color: onPressed == null
                  ? (isSelected ? selectedTextColor : textColor).withOpacity(0.3)
                  : (isSelected ? selectedTextColor : textColor),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Replace YourProvider with your actual provider name
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.pendingTaskDocCount,
          pageSize: provider.pendingTaskPageSize,
          currentPageIndex: provider.pendingTaskCurrentPageIndex,
          isLoading: provider.isLoadingFetchPendingTask,
          callType: provider.selectedServiceAgreementFilter,
          onPageSelected: (pageIndex, callType) {
            provider.fetchActivityAtPage(pageIndex, callType);
          },
          onPreviousPage: () {
            provider.fetchPreviousActivity();
          },
          onNextPage: (callType) {
            provider.fetchNextActivity(callType);
          },
          // Optional: Customize colors
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}