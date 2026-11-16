import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/my_functions.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../fleet_manager/checklist/models/fleet_checklist_model.dart';
import '../../fleet_manager/checklist/services/fleet_manager_checklist_service.dart';
import '../Models/driver_inspection_model.dart';
import 'loginScreenForRiviere.dart';

export '../Controllers/driver_inspection_provider.dart';
export '../Models/driver_inspection_model.dart';

class DriverInspectionScreen extends StatefulWidget {
  final String driverName;
  final String? driverId;
  final String? driverPhone;
  final String? driverRouteNumber;
  final String? driverRegionId;
  final String? driverRegion;
  final String? staffDesignation;
  final String? userRouteId;
  final String? vehicleNumber;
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
    this.vehicleNumber,
    this.onSubmit,
  });

  @override
  State<DriverInspectionScreen> createState() => _DriverInspectionScreenState();
}

// Aliases for compatibility
// ignore: camel_case_types
typedef driver_inspection_screen = DriverInspectionScreen;
typedef DriverHomeScreen = DriverInspectionScreen;

class _DriverInspectionScreenState extends State<DriverInspectionScreen> {
  // Step 0: Start Inspection Card (matches UI image)
  // Step 1: Inspection Checklist
  int _currentStep = 0;

  final TextEditingController _vehiclePlateController =
      TextEditingController();
  final TextEditingController _driverNameController = TextEditingController();

  final Map<String, String> _itemStatus = {}; // 'Pass' or 'Fail'
  final Map<String, TextEditingController> _defectNotes = {};
  final Map<String, XFile> _defectPhotos = {};

  final ImagePicker _imagePicker = ImagePicker();
  final FleetManagerChecklistService _checklistService =
      FleetManagerChecklistService();

  List<FleetChecklistModel> _checklistItems = [];
  bool _isLoadingChecklist = true;
  String? _checklistError;

  bool _isSubmitting = false;

  DateTime get _uaeNow =>
      DateTime.now().toUtc().add(const Duration(hours: 4));

  String get _todayUaeDate => DateFormat('dd/MM/yyyy').format(_uaeNow);

  String get _displayDate => DateFormat('EEEE, dd/MM/yyyy').format(_uaeNow);

  String get _dayOfWeek => DateFormat('EEEE').format(_uaeNow);

  @override
  void initState() {
    super.initState();
    _initPrefilledData();
    _fetchChecklistItems();
  }

  Future<void> _initPrefilledData() async {
    final prefs = await SharedPreferences.getInstance();
    final prefilledName = widget.driverName.isNotEmpty
        ? widget.driverName
        : (prefs.getString('userName') ?? '');
    final prefilledVehicle = widget.vehicleNumber ??
        prefs.getString('vehicle_number') ??
        prefs.getString('VEHICLE_NUMBER') ??
        '';

    if (_driverNameController.text.isEmpty && prefilledName.isNotEmpty) {
      _driverNameController.text = prefilledName;
    }
    if (_vehiclePlateController.text.isEmpty && prefilledVehicle.isNotEmpty) {
      _vehiclePlateController.text = prefilledVehicle;
    }

    if (mounted) setState(() {});
  }

  Future<void> _fetchChecklistItems() async {
    setState(() {
      _isLoadingChecklist = true;
      _checklistError = null;
    });

    try {
      final items = await _checklistService.fetchChecklist();
      items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      if (mounted) {
        setState(() {
          _checklistItems = items;
          _isLoadingChecklist = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching FLEET_CHECKLIST items: $e");
      if (mounted) {
        setState(() {
          _checklistError = e.toString();
          _isLoadingChecklist = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _vehiclePlateController.dispose();
    _driverNameController.dispose();
    for (final controller in _defectNotes.values) {
      controller.dispose();
    }
    super.dispose();
  }

  TextEditingController _getNoteController(String itemId) {
    return _defectNotes.putIfAbsent(
      itemId,
      () => TextEditingController(),
    );
  }

  int get _totalCount => _checklistItems.length;

  int get _answeredCount => _itemStatus.length;

  int get _passedCount =>
      _itemStatus.values.where((v) => v == 'Pass').length;

  int get _failedCount =>
      _itemStatus.values.where((v) => v == 'Fail').length;

  void _onStartInspectionTapped() {
    final plate = _vehiclePlateController.text.trim();
    final name = _driverNameController.text.trim();

    if (plate.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your vehicle plate number to begin'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter driver name'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _currentStep = 1;
    });
  }

  Future<void> _pickDefectPhoto(String itemId) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Add Defect Photo',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: Color(0xFF0066FF)),
                  title: const Text('Take a Photo'),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final photo = await _imagePicker.pickImage(
                      source: ImageSource.camera,
                      maxWidth: 1200,
                      maxHeight: 1200,
                      imageQuality: 80,
                    );
                    if (photo != null) {
                      setState(() {
                        _defectPhotos[itemId] = photo;
                      });
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library, color: Color(0xFF0066FF)),
                  title: const Text('Choose from Gallery'),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final photo = await _imagePicker.pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 1200,
                      maxHeight: 1200,
                      imageQuality: 80,
                    );
                    if (photo != null) {
                      setState(() {
                        _defectPhotos[itemId] = photo;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _submitInspection() async {
    if (_isSubmitting) return; // Prevent duplicate submissions

    if (_checklistItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No checklist items found to submit'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validate that every checklist item has a selection (Pass or Fail)
    final unanswered = _checklistItems
        .where((item) => !_itemStatus.containsKey(item.itemId))
        .toList();

    if (unanswered.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please complete all inspection items (${unanswered.length} remaining)',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final uniqueId = DateTime.now().millisecondsSinceEpoch.toString();

      final staffId = widget.driverId ?? prefs.getString('userId') ?? '';
      final driverName = _driverNameController.text.trim();
      final vehiclePlate = _vehiclePlateController.text.trim();
      final route = widget.driverRouteNumber ?? prefs.getString('route') ?? '';
      final routeId = widget.userRouteId ??
          prefs.getString('driverrouteId') ??
          prefs.getString('routeId') ??
          '';
      final region = widget.driverRegion ?? prefs.getString('region') ?? '';

      final nowTimestamp = Timestamp.now();
      final List<FleetCheckItem> checkItems = [];

      for (final item in _checklistItems) {
        final status = _itemStatus[item.itemId] ?? 'Pass';
        final note = _defectNotes[item.itemId]?.text.trim() ?? '';
        String photoUrl = '';

        if (status == 'Fail' && _defectPhotos.containsKey(item.itemId)) {
          final xFile = _defectPhotos[item.itemId]!;
          try {
            final storageRef = FirebaseStorage.instance
                .ref()
                .child('DAILY_ROUTE_INSPECTION')
                .child(uniqueId)
                .child('${item.itemId}.jpg');

            final bytes = await xFile.readAsBytes();
            final uploadTask = await storageRef.putData(
              bytes,
              SettableMetadata(contentType: 'image/jpeg'),
            );
            photoUrl = await uploadTask.ref.getDownloadURL();
          } catch (e) {
            debugPrint("Error uploading photo for item ${item.itemId}: $e");
          }
        }

        checkItems.add(
          FleetCheckItem(
            itemId: item.itemId,
            title: item.title,
            status: status,
            photo: photoUrl,
            submittedTime: nowTimestamp,
            driverNote: note,
          ),
        );
      }

      final inspectionModel = DriverInspectionModel(
        id: uniqueId,
        route: route,
        routeId: routeId,
        region: region,
        day: _dayOfWeek,
        status: 'Pending',
        staffName: driverName,
        staffId: staffId,
        vehicleNumber: vehiclePlate,
        passedCount: _passedCount,
        failedCount: _failedCount,
        fleetCheckItems: checkItems,
        createdAt: nowTimestamp,
        updatedAt: nowTimestamp,
        inspectionDate: _todayUaeDate,
      );

      final inspectionPayload = inspectionModel.toMap();

      // 1. Save to DAILY_ROUTE_INSPECTION
      await FirebaseFirestore.instance
          .collection('DAILY_ROUTE_INSPECTION')
          .doc(uniqueId)
          .set(inspectionPayload);

      // 2. Update STAFF_DETAILS
      if (staffId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .doc(staffId)
            .update({
          'VEHICLE_INSPECTION': true,
          'INSPECTION_DATE': _todayUaeDate,
        });
      }

      // Persist vehicle number locally
      await prefs.setString('vehicle_number', vehiclePlate);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vehicle inspection submitted successfully'),
          backgroundColor: Colors.green,
        ),
      );

      await _navigateToDriverHome();
    } catch (e) {
      debugPrint("Error submitting inspection: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Submission failed: $e. Please retry.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _navigateToDriverHome() async {
    final prefs = await SharedPreferences.getInstance();
    final driverId = widget.driverId ?? prefs.getString('userId') ?? '';
    final driverName = _driverNameController.text.trim().isNotEmpty
        ? _driverNameController.text.trim()
        : (widget.driverName.isNotEmpty
            ? widget.driverName
            : (prefs.getString('userName') ?? ''));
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
        final driverAuthPro =
            Provider.of<AuthProviderForDriver>(context, listen: false);
        await driverAuthPro.userAuthorizedForDriver(
          driverPhone,
          'DRIVER',
          context,
        );
        return;
      } catch (e) {
        debugPrint("Error in userAuthorizedForDriver post-inspection: $e");
      }
    }

    if (!mounted) return;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0F172A),
        automaticallyImplyLeading: false,
        leading: _currentStep == 1
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF0F172A)),
                onPressed: () {
                  setState(() => _currentStep = 0);
                },
              )
            : null,
        title: Text(
          _currentStep == 0
              ? 'Daily Vehicle Checklist'
              : 'Vehicle Inspection',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF64748B)),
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
        child: _currentStep == 0
            ? _buildStartInspectionCard()
            : _buildChecklistBody(),
      ),
      bottomNavigationBar:
          _currentStep == 1 ? _buildBottomSubmitBar() : null,
    );
  }

  /// Initial step matching the provided card UI image.
  Widget _buildStartInspectionCard() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top truck icon container
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF3FE),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(
                    Icons.local_shipping_outlined,
                    color: Color(0xFF1D61E7),
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Daily Vehicle Checklist',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your vehicle plate number to begin the pre-trip inspection.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Vehicle Plate Number Field
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Vehicle Plate Number',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _vehiclePlateController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  hintText: 'e.g. ABC-1234',
                  hintStyle: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 14,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF1D61E7),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Driver Name Field
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Driver Name',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _driverNameController,
                decoration: InputDecoration(
                  hintText: 'e.g. John Smith',
                  hintStyle: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 14,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF1D61E7),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Start Inspection Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _onStartInspectionTapped,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0066FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start Inspection',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Date
              Text(
                _displayDate,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Second step: List of FLEET_CHECKLIST items ordered by SORT_ORDER.
  Widget _buildChecklistBody() {
    if (_isLoadingChecklist) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_checklistError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(
                'Failed to load checklist: $_checklistError',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF0F172A)),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _fetchChecklistItems,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0066FF),
                ),
                child: const Text('Retry', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }

    if (_checklistItems.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.fact_check_outlined,
                size: 56,
                color: Color(0xFF94A3B8),
              ),
              const SizedBox(height: 16),
              const Text(
                'No checklist items available',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please contact Fleet Manager to configure checklist items.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _fetchChecklistItems,
                child: const Text('Refresh'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        _buildInspectionHeaderCard(),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            itemCount: _checklistItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _checklistItems[index];
              return _buildChecklistItemCard(item, index);
            },
          ),
        ),
      ],
    );
  }

  /// Overview header with progress and status counts.
  Widget _buildInspectionHeaderCard() {
    final progress = _totalCount == 0 ? 0.0 : _answeredCount / _totalCount;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _vehiclePlateController.text.trim(),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D61E7),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _driverNameController.text.trim(),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ),
              Text(
                '$_answeredCount/$_totalCount',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0066FF)),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, size: 14, color: Color(0xFF16A34A)),
                    const SizedBox(width: 4),
                    Text(
                      'Passed: $_passedCount',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cancel, size: 14, color: Color(0xFFDC2626)),
                    const SizedBox(width: 4),
                    Text(
                      'Failed: $_failedCount',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Individual checklist item card.
  Widget _buildChecklistItemCard(FleetChecklistModel item, int index) {
    final status = _itemStatus[item.itemId];
    final isFailed = status == 'Fail';
    final pickedPhoto = _defectPhotos[item.itemId];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: status == null
              ? const Color(0xFFE2E8F0)
              : isFailed
                  ? const Color(0xFFFCA5A5)
                  : const Color(0xFF86EFAC),
          width: status == null ? 1 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item Number + Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1D61E7),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    if (item.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF64748B),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          // Optional Reference Photo from FLEET_CHECKLIST
          if (item.photo.isNotEmpty) ...[
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => _showImagePreviewDialog(item.photo),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Image.network(
                      item.photo,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                    Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.zoom_in, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'View Reference',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 14),

          // Pass / Fail Selection Buttons
          Row(
            children: [
              Expanded(
                child: _buildPassFailButton(
                  label: 'Pass',
                  icon: Icons.check_circle_outline,
                  isSelected: status == 'Pass',
                  activeColor: const Color(0xFF16A34A),
                  activeBgColor: const Color(0xFFDCFCE7),
                  onTap: () {
                    setState(() {
                      _itemStatus[item.itemId] = 'Pass';
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPassFailButton(
                  label: 'Fail',
                  icon: Icons.cancel_outlined,
                  isSelected: status == 'Fail',
                  activeColor: const Color(0xFFDC2626),
                  activeBgColor: const Color(0xFFFEE2E2),
                  onTap: () {
                    setState(() {
                      _itemStatus[item.itemId] = 'Fail';
                    });
                  },
                ),
              ),
            ],
          ),

          // If Fail: Allow driver to add photo and note
          if (isFailed) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFECDD3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Driver Note',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9F1239),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _getNoteController(item.itemId),
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: 'Enter reason or defect details...',
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF94A3B8),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.all(10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFFECDD3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFFECDD3)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Defect Photo Section
                  if (pickedPhoto != null) ...[
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: kIsWeb
                              ? Container(
                                  width: 60,
                                  height: 60,
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.image),
                                )
                              : Image.file(
                                  File(pickedPhoto.path),
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        const SizedBox(width: 12),
                        TextButton.icon(
                          onPressed: () => _pickDefectPhoto(item.itemId),
                          icon: const Icon(Icons.refresh, size: 16),
                          label: const Text('Retake'),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _defectPhotos.remove(item.itemId);
                            });
                          },
                        ),
                      ],
                    ),
                  ] else ...[
                    OutlinedButton.icon(
                      onPressed: () => _pickDefectPhoto(item.itemId),
                      icon: const Icon(Icons.add_a_photo, size: 16),
                      label: const Text(
                        'Add Defect Photo',
                        style: TextStyle(fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF9F1239),
                        side: const BorderSide(color: Color(0xFFFDA4AF)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPassFailButton({
    required String label,
    required IconData icon,
    required bool isSelected,
    required Color activeColor,
    required Color activeBgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? activeBgColor : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? activeColor : const Color(0xFFCBD5E1),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? activeColor : const Color(0xFF64748B),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? activeColor : const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Sticky bottom submit bar.
  Widget _buildBottomSubmitBar() {
    final allAnswered = _answeredCount == _totalCount && _totalCount > 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_answeredCount of $_totalCount items',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                  ),
                ),
                Text(
                  allAnswered ? 'All answered' : '${_totalCount - _answeredCount} remaining',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: allAnswered ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              height: 46,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitInspection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0066FF),
                  disabledBackgroundColor: const Color(0xFF93C5FD),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Row(
                        children: [
                          Icon(Icons.check, size: 18, color: Colors.white),
                          SizedBox(width: 6),
                          Text(
                            'Submit Inspection',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImagePreviewDialog(String imageUrl) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Text('Image failed to load', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
                onPressed: () => Navigator.pop(ctx),
              ),
            ],
          ),
        );
      },
    );
  }
}
