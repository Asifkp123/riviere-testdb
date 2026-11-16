
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/my_functions.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../Controllers/authProviderForRiviere.dart';
import 'loginScreenForRiviere.dart';

export '../Controllers/driver_inspection_provider.dart';

/// Home destination widget for Driver and Salesman.
/// Resolves the authenticated user state and routes to the role's home screen.
class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _routeToRoleHome();
    });
  }

  Future<void> _routeToRoleHome() async {
    final prefs = await SharedPreferences.getInstance();
    final phone = prefs.getString('commonPhoneNumber') ??
        prefs.getString('phoneNumber') ??
        '';
    final role = (prefs.getString('job_role') ?? '').trim().toLowerCase();

    if (!mounted) return;

    if (phone.isNotEmpty) {
      try {
        if (role == 'salesman') {
          final salesManPro =
              Provider.of<AuthProviderForSalesMan>(context, listen: false);
          await salesManPro.userAuthorizedForSalesMan(phone, context);
          return;
        } else {
          final driverAuthPro =
              Provider.of<AuthProviderForDriver>(context, listen: false);
          await driverAuthPro.userAuthorizedForDriver(phone, 'DRIVER', context);
          return;
        }
      } catch (e) {
        debugPrint("DriverHomeScreen routing error: $e");
      }
    }

    if (!mounted) return;

    final driverId = prefs.getString('userId') ?? '';
    final driverName = prefs.getString('userName') ?? '';
    final driverPhone = prefs.getString('phoneNumber') ?? phone;
    final driverRouteNumber = prefs.getString('route') ?? '';
    final driverRegionId = prefs.getString('regionId') ?? '';
    final driverRegion = prefs.getString('region') ?? '';
    final staffDesignation = prefs.getString('job_role') ??
        (role == 'salesman' ? 'Salesman' : 'Driver');
    final userRouteId = prefs.getString('driverrouteId') ??
        prefs.getString('routeId') ??
        '';

    if (role == 'salesman') {
      pushAndRemoveUntil(
        NavBarScreenForSaleMan(
          userId: driverId,
          userName: driverName,
          userPhone: driverPhone,
          region: driverRegion,
          regionId: driverRegionId,
          route: driverRouteNumber,
          userDesignation: staffDesignation,
          routeId: userRouteId,
        ),
        context,
      );
    } else {
      pushAndRemoveUntil(
        NavBarScreen_Driver(
          userName: driverName,
          userId: driverId,
          userPhone: driverPhone,
          userRouteNumber: driverRouteNumber,
          userRegionId: driverRegionId,
          userRegion: driverRegion,
          userDesignation: staffDesignation,
          userRouteId: userRouteId,
        ),
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class DriverInspectionScreen extends StatefulWidget {
  final String driverName;
  final String? driverId;
  final String? driverPhone;
  final String? driverRouteNumber;
  final String? driverRegionId;
  final String? driverRegion;
  final String? staffDesignation;
  final String? userRouteId;
  final Future<void> Function(Map<String, dynamic> data)? onSubmit;

  const DriverInspectionScreen({
    super.key,
    this.driverName = '',
    this.driverId,
    this.driverPhone,
    this.driverRouteNumber,
    this.driverRegionId,
    this.driverRegion,
    this.staffDesignation,
    this.userRouteId,
    this.onSubmit,
  });

  @override
  State<DriverInspectionScreen> createState() =>
      _DriverInspectionScreenState();
}

class _DriverInspectionScreenState
    extends State<DriverInspectionScreen> {
  final Map<String, String> _answers = {};
  final Map<String, TextEditingController> _remarks = {};
  final TextEditingController _generalRemarksController =
      TextEditingController();

  bool _isSubmitting = false;

  final List<Map<String, dynamic>> _checklist = [
    {
      'category': 'Vehicle Exterior',
      'items': [
        'Vehicle body condition',
        'Front and rear lights',
        'Indicators and hazard lights',
        'Side and rear mirrors',
        'Windshield and wipers',
        'Tyre condition',
        'Tyre pressure',
      ],
    },
    {
      'category': 'Engine & Fluids',
      'items': [
        'Engine oil level',
        'Coolant level',
        'Brake fluid level',
        'Fuel level',
      ],
    },
    {
      'category': 'Safety & Equipment',
      'items': [
        'Brake condition',
        'Horn condition',
        'Seat belts',
        'Fire extinguisher',
        'First aid kit',
        'Vehicle registration and insurance',
      ],
    },
    {
      'category': 'Loading Area',
      'items': [
        'Bottle loading area condition',
        'Loading area cleanliness',
        'Cargo door and lock condition',
      ],
    },
  ];

  int get _totalItems {
    return _checklist.fold<int>(
      0,
      (acc, category) =>
          acc + (category['items'] as List).length,
    );
  }

  int get _completedItems => _answers.length;

  int get _notOkCount =>
      _answers.values.where((value) => value == 'Not OK').length;

  double get _progress =>
      _totalItems == 0 ? 0 : _completedItems / _totalItems;

  @override
  void dispose() {
    for (final controller in _remarks.values) {
      controller.dispose();
    }
    _generalRemarksController.dispose();
    super.dispose();
  }

  TextEditingController _getRemarkController(String item) {
    return _remarks.putIfAbsent(
      item,
      () => TextEditingController(),
    );
  }

  Future<void> _submitInspection() async {
    if (_completedItems != _totalItems) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all inspection items'),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final inspectionItems = <String, dynamic>{};

    for (final entry in _answers.entries) {
      inspectionItems[entry.key] = {
        'status': entry.value,
        'remarks': _remarks[entry.key]?.text.trim() ?? '',
      };
    }

    final uaeNow = DateTime.now().toUtc().add(const Duration(hours: 4));
    final data = {
      'driverName': widget.driverName,
      'inspectionDate': uaeNow.toIso8601String(),
      'uaeDate':
          "${uaeNow.year}-${uaeNow.month.toString().padLeft(2, '0')}-${uaeNow.day.toString().padLeft(2, '0')}",
      'items': inspectionItems,
      'generalRemarks': _generalRemarksController.text.trim(),
      'totalItems': _totalItems,
      'completedItems': _completedItems,
      'notOkCount': _notOkCount,
    };

    try {
      if (widget.onSubmit != null) {
        await widget.onSubmit!(data);
      } else {
       // await _defaultSubmit(data);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vehicle inspection submitted successfully'),
          backgroundColor: Colors.green,
        ),
      );

      await _navigateToDriverHome();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Submission failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  // Future<void> _defaultSubmit(Map<String, dynamic> data) async {
  //   try {
  //     final provider =
  //         Provider.of<DriverInspectionProvider>(context, listen: false);
  //     await provider.submitVehicleInspection(
  //       inspectionData: data,
  //       staffId: widget.driverId,
  //       staffPhone: widget.driverPhone,
  //       staffRoute: widget.driverRouteNumber,
  //       staffRegionId: widget.driverRegionId,
  //     );
  //   } catch (_) {
  //     await DriverInspectionProvider().submitVehicleInspection(
  //       inspectionData: data,
  //       staffId: widget.driverId,
  //       staffPhone: widget.driverPhone,
  //       staffRoute: widget.driverRouteNumber,
  //       staffRegionId: widget.driverRegionId,
  //     );
  //   }
  // }

  Future<void> _navigateToDriverHome() async {
    final prefs = await SharedPreferences.getInstance();
    final driverId = widget.driverId ?? prefs.getString('userId') ?? '';
    final driverName = widget.driverName.isNotEmpty
        ? widget.driverName
        : (prefs.getString('userName') ?? '');
    final driverPhone = widget.driverPhone ??
        prefs.getString('phoneNumber') ??
        prefs.getString('commonPhoneNumber') ??
        '';
    final driverRouteNumber =
        widget.driverRouteNumber ?? prefs.getString('route') ?? '';
    final driverRegionId =
        widget.driverRegionId ?? prefs.getString('regionId') ?? '';
    final driverRegion =
        widget.driverRegion ?? prefs.getString('region') ?? '';
    final staffDesignation =
        widget.staffDesignation ?? prefs.getString('job_role') ?? 'Driver';
    final userRouteId = widget.userRouteId ??
        prefs.getString('driverrouteId') ??
        prefs.getString('routeId') ??
        '';

    if (!mounted) return;

    if (driverPhone.isNotEmpty) {
      try {
        final authRiviere =
            Provider.of<AuthProviderForRiviere>(context, listen: false);
        await authRiviere.authorizeStaffByRole(driverPhone, context);
        return;
      } catch (e) {
        debugPrint("Error authorizing post-inspection: $e");
      }
    }

    if (!mounted) return;

    final isSalesman = staffDesignation.trim().toLowerCase() == 'salesman';
    if (isSalesman) {
      pushAndRemoveUntil(
        NavBarScreenForSaleMan(
          userId: driverId,
          userName: driverName,
          userPhone: driverPhone,
          region: driverRegion,
          regionId: driverRegionId,
          route: driverRouteNumber,
          userDesignation: staffDesignation,
          routeId: userRouteId,
        ),
        context,
      );
    } else {
      pushAndRemoveUntil(
        NavBarScreen_Driver(
          userName: driverName,
          userId: driverId,
          userPhone: driverPhone,
          userRouteNumber: driverRouteNumber,
          userRegionId: driverRegionId,
          userRegion: driverRegion,
          userDesignation: staffDesignation,
          userRouteId: userRouteId,
        ),
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF26345C),
        automaticallyImplyLeading: false,
        title: const Text(
          'Daily Vehicle Inspection',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF26345C)),
            tooltip: 'Logout',
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              if (context.mounted) {
                pushAndRemoveUntil(const LoginScreenForRiviere(), context);
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildDriverInfo(),
                  const SizedBox(height: 16),
                  _buildProgressCard(),
                  const SizedBox(height: 20),

                  ..._checklist.map(
                    (category) => _buildCategory(
                      category['category'],
                      List<String>.from(category['items']),
                    ),
                  ),

                  const SizedBox(height: 12),
                  _buildGeneralRemarks(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDriverInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFFE8ECF8),
            child: Icon(
              Icons.person,
              color: Color(0xFF2C3F9D),
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Driver',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Text(
                  widget.driverName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Inspection Date (UAE)',
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              Builder(
                builder: (context) {
                  final uaeNow =
                      DateTime.now().toUtc().add(const Duration(hours: 4));
                  return Text(
                    '${uaeNow.day.toString().padLeft(2, '0')}/'
                    '${uaeNow.month.toString().padLeft(2, '0')}/'
                    '${uaeNow.year}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Inspection Progress',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              Text(
                '$_completedItems / $_totalItems',
                style: const TextStyle(
                  color: Color(0xFF2C3F9D),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 9,
              backgroundColor: const Color(0xFFE8EAF0),
              color: const Color(0xFF2C3F9D),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _statusCount('Completed', '$_completedItems',
                  Colors.green),
              const Spacer(),
              _statusCount('Not OK', '$_notOkCount', Colors.red),
              const Spacer(),
              _statusCount(
                'Remaining',
                '${_totalItems - _completedItems}',
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusCount(String label, String count, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          '$label: $count',
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildCategory(String title, List<String> items) {
    final completed =
        items.where((item) => _answers.containsKey(item)).length;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
                Text(
                  '$completed/${items.length}',
                  style: const TextStyle(
                    color: Color(0xFF2C3F9D),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...items.map(_buildInspectionItem),
        ],
      ),
    );
  }

  Widget _buildInspectionItem(String item) {
    final selected = _answers[item];
    final controller = _getRemarkController(item);

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (selected != null)
                Icon(
                  selected == 'OK'
                      ? Icons.check_circle
                      : selected == 'Not OK'
                          ? Icons.warning_rounded
                          : Icons.remove_circle_outline,
                  color: selected == 'OK'
                      ? Colors.green
                      : selected == 'Not OK'
                          ? Colors.red
                          : Colors.grey,
                  size: 19,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              _statusChip(item, 'OK', Colors.green),
              _statusChip(item, 'Not OK', Colors.red),
              _statusChip(item, 'N/A', Colors.grey),
            ],
          ),
          if (selected == 'Not OK') ...[
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Enter issue remarks...',
                filled: true,
                fillColor: const Color(0xFFF5F6FA),
                contentPadding: const EdgeInsets.all(12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _statusChip(String item, String value, Color color) {
    final selected = _answers[item] == value;

    return ChoiceChip(
      label: Text(value),
      selected: selected,
      showCheckmark: false,
      selectedColor: color.withValues(alpha: 0.15),
      backgroundColor: const Color(0xFFF5F6FA),
      side: BorderSide(
        color: selected ? color : Colors.transparent,
      ),
      labelStyle: TextStyle(
        color: selected ? color : Colors.black87,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) {
        setState(() {
          _answers[item] = value;
        });
      },
    );
  }

  Widget _buildGeneralRemarks() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Additional Remarks',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _generalRemarksController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Enter additional comments...',
              filled: true,
              fillColor: const Color(0xFFF5F6FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: _isSubmitting || _completedItems != _totalItems
              ? null
              : _submitInspection,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2C3F9D),
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey.shade300,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: _isSubmitting
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  'Submit Daily Inspection',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
        ),
      ),
    );
  }
}
