import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Store Operator/native_date_monitor.dart';
import '../../fleet_manager/checklist/models/fleet_checklist_model.dart';
import '../Models/driver_inspection_model.dart';
import 'widgets/checklist_item_card_widget.dart';
import 'widgets/image_preview_dialog.dart';
import 'widgets/inspection_start_card_widget.dart';
import 'widgets/inspection_summary_bar_widget.dart';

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

// Backward compatibility aliases
// ignore: camel_case_types
typedef driver_inspection_screen = DriverInspectionScreen;
typedef DriverHomeScreen = DriverInspectionScreen;

class _DriverInspectionScreenState extends State<DriverInspectionScreen>
    with WidgetsBindingObserver {
  // Step 0: Start Inspection Card
  // Step 1: Inspection Checklist
  int _currentStep = 0;

  final TextEditingController _vehiclePlateController =
      TextEditingController();
  final TextEditingController _driverNameController = TextEditingController();
  final TextEditingController _extraCommentsController =
      TextEditingController();

  final Map<String, String> _itemStatus = {}; // 'Pass' or 'Fail'
  final Map<String, TextEditingController> _defectNotes = {};
  final Map<String, XFile> _defectPhotos = {};
  final Map<String, String> _defectPhotoUrls = {};
  final Set<String> _uploadingItemIds = {};
  final Map<String, String> _uploadErrors = {};

  final ImagePicker _imagePicker = ImagePicker();

  List<FleetChecklistModel> _checklistItems = [];
  bool _isLoadingChecklist = true;
  String? _checklistError;

  bool _isSubmitting = false;
  bool _hasAttemptedSubmit = false;
  bool _isFromSalesman = false;
  final ScrollController _scrollController = ScrollController();

  DateTime get _uaeNow =>
      DateTime.now().toUtc().add(const Duration(hours: 4));

  String get _todayUaeDate => DateFormat('dd/MM/yyyy').format(_uaeNow);

  String get _displayDate => DateFormat('EEEE, dd/MM/yyyy').format(_uaeNow);

  String get _dayOfWeek => DateFormat('EEEE').format(_uaeNow);

  String? _inspectionId;

  static const Duration _timeTolerance = Duration(minutes: 2);
  bool _isTimeMismatch = false;
  bool _isCheckingTime = false;
  DateTime? _lastServerUtc;
  final Stopwatch _serverStopwatch = Stopwatch();
  Timer? _timeRevalidationTimer;

  int get _passedCount =>
      _itemStatus.values.where((status) => status == 'Pass').length;

  int get _failedCount =>
      _itemStatus.values.where((status) => status == 'Fail').length;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _validateDeviceTime();
    _initPrefilledData();
    _loadScheduledChecklistItems();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timeRevalidationTimer?.cancel();
    _vehiclePlateController.dispose();
    _driverNameController.dispose();
    _extraCommentsController.dispose();
    for (final controller in _defectNotes.values) {
      controller.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _validateDeviceTime();
    }
  }

  DateTime? get _currentServerLocalTime {
    if (_lastServerUtc == null) return null;
    return _lastServerUtc!.add(_serverStopwatch.elapsed).toLocal();
  }

  Future<DateTime?> _fetchServerUtcTime() async {
    try {
      final response = await http
          .head(Uri.parse('https://www.google.com'))
          .timeout(const Duration(seconds: 5));
      final dateHeader = response.headers['date'];
      if (dateHeader != null && dateHeader.isNotEmpty) {
        final cleaned = dateHeader
            .replaceAll(' GMT', '')
            .replaceAll(' UTC', '')
            .trim();
        return DateFormat('EEE, d MMM yyyy HH:mm:ss', 'en_US')
            .parseUtc(cleaned);
      }
    } catch (_) {
      // Fallback to Firebase RTDB serverTimeOffset below
    }

    try {
      final snap = await FirebaseDatabase.instance
          .ref('.info/serverTimeOffset')
          .get()
          .timeout(const Duration(seconds: 5));
      if (snap.exists && snap.value != null) {
        final offsetMs = (snap.value as num).toInt();
        return DateTime.fromMillisecondsSinceEpoch(
          DateTime.now().millisecondsSinceEpoch + offsetMs,
          isUtc: true,
        );
      }
    } catch (e) {
      debugPrint('Error fetching server time: $e');
    }

    return null;
  }

  bool _isWithinTolerance(DateTime serverUtc) {
    final deviceUtc = DateTime.now().toUtc();
    return deviceUtc.difference(serverUtc).abs() <= _timeTolerance;
  }

  Future<void> _validateDeviceTime() async {
    if (_isCheckingTime) return;
    _isCheckingTime = true;

    try {
      final serverUtc = await _fetchServerUtcTime();
      if (!mounted || serverUtc == null) return;

      _lastServerUtc = serverUtc;
      _serverStopwatch
        ..reset()
        ..start();

      final isValid = _isWithinTolerance(serverUtc);
      if (isValid) {
        _timeRevalidationTimer?.cancel();
        _timeRevalidationTimer = null;
        if (_isTimeMismatch) {
          setState(() {
            _isTimeMismatch = false;
          });
        }
      } else {
        _startTimeRevalidationTimer();
        setState(() {
          _isTimeMismatch = true;
        });
      }
    } finally {
      _isCheckingTime = false;
    }
  }

  void _startTimeRevalidationTimer() {
    if (_timeRevalidationTimer?.isActive ?? false) return;
    _timeRevalidationTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (!mounted) return;
      if (_lastServerUtc == null) {
        _validateDeviceTime();
        return;
      }
      final estimatedServerUtc = _lastServerUtc!.add(_serverStopwatch.elapsed);
      if (_isWithinTolerance(estimatedServerUtc)) {
        _validateDeviceTime();
      } else if (_isTimeMismatch) {
        setState(() {});
      }
    });
  }
  // prefilled data function
  Future<void> _initPrefilledData() async {
    final prefs = await SharedPreferences.getInstance();
    final smPhone = prefs.getString('SM_phoneNumber');
    if (smPhone != null && smPhone.isNotEmpty && mounted) {
      setState(() {
        _isFromSalesman = true;
      });
    }
    final prefilledName = widget.driverName.isNotEmpty
        ? widget.driverName
        : (prefs.getString('driver_name') ?? prefs.getString('userName') ?? '');
    final prefilledVehicle = widget.vehicleNumber ??
        prefs.getString('vehicle_number') ??
        '';

    if (_driverNameController.text.isEmpty && prefilledName.isNotEmpty) {
      _driverNameController.text = prefilledName;
    }
    if (_vehiclePlateController.text.isEmpty && prefilledVehicle.isNotEmpty) {
      _vehiclePlateController.text = prefilledVehicle;
    }

    if (mounted) setState(() {});
  }
  /// Fetches `INSPECTION_SCHEDULE` from Firebase Realtime Database, then loads
  /// `FLEET_CHECKLIST_ITEMS` from Firestore and filters them by `INSPECTION_FREQUENCY`
  /// for the current UAE date.
  Future<void> _loadScheduledChecklistItems() async {
    setState(() {
      _isLoadingChecklist = true;
      _checklistError = null;
    });

    try {
      String? weeklyDay;
      int? monthlyDay;
      String? monthlyHolidayDay;

      // 1. Fetch schedule configuration from Firebase Realtime Database
      final rtdb = FirebaseDatabase.instance.ref();
      final DataSnapshot snap = await rtdb
          .child('0')
          .child('INSPECTION_SCHEDULE')
          .get()
          .timeout(const Duration(seconds: 5));
      if (snap.exists && snap.value is Map) {
        final config = Map<dynamic, dynamic>.from(snap.value as Map);
        final weekly = config['WEEKLY'];
        if (weekly is Map && weekly['DAY'] != null) {
          final rawDay = weekly['DAY'].toString().trim();
          if (rawDay.isNotEmpty) weeklyDay = rawDay;
        }
        final monthly =
            config['MONTHLY'] ?? (weekly is Map ? weekly['MONTHLY'] : null);
        if (monthly is Map) {
          final rawMonthlyDay =
              int.tryParse((monthly['DAY'] ?? '').toString());
          if (rawMonthlyDay != null &&
              rawMonthlyDay >= 1 &&
              rawMonthlyDay <= 31) {
            monthlyDay = rawMonthlyDay;
          }
          if (monthly['HOLIDAY_DAY'] != null) {
            final rawHoliday = monthly['HOLIDAY_DAY'].toString().trim();
            if (rawHoliday.isNotEmpty) monthlyHolidayDay = rawHoliday;
          }
        }
      }

      // 2. Determine which frequencies are due today (UAE timezone)
      final now = _uaeNow;
      final todayWeekday = DateFormat('EEEE', 'en_US').format(now).toLowerCase();
      final bool isWeeklyDue =
          weeklyDay != null && todayWeekday == weeklyDay.toLowerCase();

      bool isMonthlyDue = false;
      if (monthlyDay != null) {
        final DateTime baseMonthlyDate =
            DateTime(now.year, now.month, monthlyDay);
        final String baseMonthlyWeekday =
            DateFormat('EEEE', 'en_US').format(baseMonthlyDate).toLowerCase();
        final DateTime effectiveMonthlyDate = (monthlyHolidayDay != null &&
                baseMonthlyWeekday == monthlyHolidayDay.toLowerCase())
            ? baseMonthlyDate.add(const Duration(days: 1))
            : baseMonthlyDate;

        isMonthlyDue = now.year == effectiveMonthlyDate.year &&
            now.month == effectiveMonthlyDate.month &&
            now.day == effectiveMonthlyDate.day;
      }

      // 3. Fetch checklist items from Firestore and filter by INSPECTION_FREQUENCY
      final snapshot = await FirebaseFirestore.instance
          .collection('FLEET_CHECKLIST_ITEMS')
          .get();

      final items = snapshot.docs
          .map((doc) => FleetChecklistModel.fromMap(doc.data(), doc.id))
          .where((item) {
        switch (item.inspectionFrequency.toLowerCase()) {
          case 'weekly':
            return isWeeklyDue;
          case 'monthly':
            return isMonthlyDue;
          case 'daily':
          default:
            return true;
        }
      }).toList();

      items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      if (mounted) {
        setState(() {
          _checklistItems = items;
          _isLoadingChecklist = false;
        });
      }
    } catch (e) {
      debugPrint("Error loading scheduled FLEET_CHECKLIST_ITEMS: $e");
      if (mounted) {
        setState(() {
          _checklistError = e.toString();
          _isLoadingChecklist = false;
        });
      }
    }
  }
  // inspection start button function
  Future<void> _onStartInspectionTapped() async {
    if (_isTimeMismatch) {
      _validateDeviceTime();
      return;
    }
    if (_lastServerUtc != null &&
        !_isWithinTolerance(_lastServerUtc!.add(_serverStopwatch.elapsed))) {
      await _validateDeviceTime();
      if (_isTimeMismatch || !mounted) return;
    }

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

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('vehicle_number', plate);
    await prefs.setString('driver_name', name);

    _inspectionId = DateTime.now().millisecondsSinceEpoch.toString();

    if (mounted) {
      setState(() {
        _currentStep = 1;
      });
    }
  }
  // faild section pick photo function
  Future<void> _pickDefectPhoto(String itemId) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: whiteFFFF,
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
                Text(
                  'Add Defect Photo',
                  style: GoogleFonts.poppins(
                    fontSize: font16,
                    fontWeight: wt600,
                    color: black1111,
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: blue4E9E),
                  title: Text(
                    'Take a Photo',
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      fontWeight: wt500,
                      color: black1111,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final photo = await _imagePicker.pickImage(
                      source: ImageSource.camera,
                      maxWidth: 1200,
                      maxHeight: 1200,
                      imageQuality: 80,
                    );
                    if (photo != null && mounted) {
                      _uploadFailureImage(itemId, photo);
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library, color: blue4E9E),
                  title: Text(
                    'Choose from Gallery',
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      fontWeight: wt500,
                      color: black1111,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final photo = await _imagePicker.pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 1200,
                      maxHeight: 1200,
                      imageQuality: 80,
                    );
                    if (photo != null && mounted) {
                      _uploadFailureImage(itemId, photo);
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

  /// Immediately uploads the selected failure image to Firebase Storage in advance.
  Future<void> _uploadFailureImage(String itemId, XFile photo) async {
    setState(() {
      _defectPhotos[itemId] = photo;
      _defectPhotoUrls.remove(itemId);
      _uploadErrors.remove(itemId);
      _uploadingItemIds.add(itemId);
    });

    _inspectionId ??= DateTime.now().millisecondsSinceEpoch.toString();
    final inspectionId = _inspectionId!;

    try {
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('DAILY_ROUTE_INSPECTION')
          .child(inspectionId)
          .child('$itemId.jpg');

      final bytes = await photo.readAsBytes();
      final uploadTask = await storageRef.putData(
        bytes,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      if (!mounted) return;

      // Verify that this photo is still the selected one for this item
      if (_defectPhotos[itemId]?.path == photo.path) {
        setState(() {
          _defectPhotoUrls[itemId] = downloadUrl;
          _uploadingItemIds.remove(itemId);
          _uploadErrors.remove(itemId);
        });
      }
    } catch (e) {
      debugPrint("Error uploading failure image for item $itemId: $e");
      if (!mounted) return;
      if (_defectPhotos[itemId]?.path == photo.path) {
        setState(() {
          _uploadingItemIds.remove(itemId);
          _uploadErrors[itemId] = e.toString();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload image: ${e.toString()}'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: () => _retryPhotoUpload(itemId),
            ),
          ),
        );
      }
    }
  }

  void _retryPhotoUpload(String itemId) {
    final photo = _defectPhotos[itemId];
    if (photo != null) {
      _uploadFailureImage(itemId, photo);
    }
  }











  
   // submit inspection to firestore in  DAILYand_ROUTE_INSPECTION  and ROUTE
  Future<void> _submitInspection() async {
    // Prevent duplicate submissions
    if (_isSubmitting) return;

    if (_isTimeMismatch) {
      _validateDeviceTime();
      return;
    }
    if (_lastServerUtc != null &&
        !_isWithinTolerance(_lastServerUtc!.add(_serverStopwatch.elapsed))) {
      await _validateDeviceTime();
      if (_isTimeMismatch || !mounted) return;
    }

    if (_checklistItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No checklist items found to submit'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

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

    // Validate that all failed items have a defect description
    final missingDescriptionIndex = _checklistItems.indexWhere((item) {
      final status = _itemStatus[item.itemId];
      if (status != 'Fail') return false;
      final note = _defectNotes[item.itemId]?.text.trim() ?? '';
      return note.isEmpty;
    });

    if (missingDescriptionIndex != -1) {
      setState(() => _hasAttemptedSubmit = true);
      final item = _checklistItems[missingDescriptionIndex];
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Defect description is required for "${item.title}"',
          ),
          backgroundColor: Colors.red,
        ),
      );
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          (missingDescriptionIndex * 240.0).clamp(
            0.0,
            _scrollController.position.maxScrollExtent,
          ),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
      return;
    }

    // Validate that image upload is completed before allowing submission
    if (_uploadingItemIds.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please wait for image upload to complete before submitting',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Validate that any attached failure images uploaded successfully
    final failedUploadItems = _checklistItems.where((item) {
      final status = _itemStatus[item.itemId];
      return status == 'Fail' &&
          _defectPhotos.containsKey(item.itemId) &&
          !_defectPhotoUrls.containsKey(item.itemId);
    }).toList();

    if (failedUploadItems.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Some defect images failed to upload. Please retry or remove them before submitting.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final prefs = await SharedPreferences.getInstance();

      final staffId = widget.driverId ?? prefs.getString('userId') ?? '';
      final driverName = _driverNameController.text.trim();
      final vehiclePlate = _vehiclePlateController.text.trim();
      String effectiveRoute = (widget.driverRouteNumber != null &&
              widget.driverRouteNumber!.trim().isNotEmpty &&
              widget.driverRouteNumber!.trim().toLowerCase() != 'null')
          ? widget.driverRouteNumber!.trim()
          : (prefs.getString('route') ??
                  prefs.getString('routeNumber') ??
                  prefs.getString('ROUTE') ??
                  prefs.getString('driverRouteNumber') ??
                  '')
              .trim();

      if (effectiveRoute.isEmpty && staffId.isNotEmpty) {
        try {
          final sDoc = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .doc(staffId)
              .get();
          if (sDoc.exists && sDoc.data() != null) {
            final sData = sDoc.data()!;
            if (sData['STAFF_ROUTE'] is List && (sData['STAFF_ROUTE'] as List).isNotEmpty) {
              effectiveRoute = (sData['STAFF_ROUTE'] as List).first.toString().trim();
            } else if (sData['STAFF_ROUTE'] != null) {
              effectiveRoute = sData['STAFF_ROUTE'].toString().trim();
            }
          }
        } catch (_) {}
      }

      if (effectiveRoute.isNotEmpty) {
        await prefs.setString('route', effectiveRoute);
      }

      final routeId = (widget.userRouteId != null &&
              widget.userRouteId!.trim().isNotEmpty)
          ? widget.userRouteId!.trim()
          : (prefs.getString('driverrouteId') ??
              prefs.getString('routeId') ??
              prefs.getString('ROUTE_ID') ??
              '');
      final region = (widget.driverRegion != null &&
              widget.driverRegion!.trim().isNotEmpty)
          ? widget.driverRegion!.trim()
          : (prefs.getString('region') ??
              prefs.getString('regionId') ??
              prefs.getString('staffRegion') ??
              '');

      final nowTimestamp = Timestamp.now();
      final List<FleetCheckItem> checkItems = [];

      for (final item in _checklistItems) {
        final status = _itemStatus[item.itemId] ?? 'Pass';
        final note = _defectNotes[item.itemId]?.text.trim() ?? '';
        // Use previously uploaded image URL directly without uploading again
        final photoUrl =
            status == 'Fail' ? (_defectPhotoUrls[item.itemId] ?? '') : '';

        checkItems.add(
          FleetCheckItem(
            itemId: item.itemId,
            title: item.title,
            status: status,
            photo: photoUrl,
            submittedTime: nowTimestamp,
            driverNote: note,
            inspectionFrequency: item.inspectionFrequency,
          ),
        );
      }

      // 1. Locate Today's Server Document:
      // Match by ROUTE (string/int) or ROUTE_ID, and today's date / CREATED_AT.
      DocumentReference? existingDocRef;

      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final endOfToday = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      // Primary Search: Directly search by ROUTE or ROUTE_ID
      if (effectiveRoute.isNotEmpty || routeId.isNotEmpty) {
        try {
          QuerySnapshot<Map<String, dynamic>>? routeSnap;

          if (effectiveRoute.isNotEmpty) {
            routeSnap = await FirebaseFirestore.instance
                .collection('DAILY_ROUTE_INSPECTION')
                .where('ROUTE', isEqualTo: effectiveRoute)
                .get();

            if (routeSnap.docs.isEmpty) {
              final rInt = int.tryParse(effectiveRoute);
              if (rInt != null) {
                routeSnap = await FirebaseFirestore.instance
                    .collection('DAILY_ROUTE_INSPECTION')
                    .where('ROUTE', isEqualTo: rInt)
                    .get();
              }
            }
          }

          if ((routeSnap == null || routeSnap.docs.isEmpty) && routeId.isNotEmpty) {
            routeSnap = await FirebaseFirestore.instance
                .collection('DAILY_ROUTE_INSPECTION')
                .where('ROUTE_ID', isEqualTo: routeId)
                .get();
          }

          if (routeSnap != null && routeSnap.docs.isNotEmpty) {
            // Sort documents by CREATED_AT descending (newest first)
            final sortedDocs = routeSnap.docs.toList()
              ..sort((a, b) {
                final aCreated = (a.data()['CREATED_AT'] as Timestamp?)?.toDate() ??
                    DateTime.fromMillisecondsSinceEpoch(0);
                final bCreated = (b.data()['CREATED_AT'] as Timestamp?)?.toDate() ??
                    DateTime.fromMillisecondsSinceEpoch(0);
                return bCreated.compareTo(aCreated);
              });

            // Priority 1: Pick the newest document that is 'Pending' (today's active inspection)
            for (final doc in sortedDocs) {
              final status = (doc.data()['STATUS'] ?? '').toString().trim().toLowerCase();
              if (status == 'pending') {
                existingDocRef = doc.reference;
                break;
              }
            }

            // Priority 2: If none are Pending (e.g., driver re-submitting/editing today), pick the newest document for today
            if (existingDocRef == null) {
              for (final doc in sortedDocs) {
                final data = doc.data();
                final createdAt = data['CREATED_AT'];
                final inspDate = data['INSPECTION_DATE']?.toString().trim();

                bool isToday = false;
                if (inspDate == _todayUaeDate) {
                  isToday = true;
                }
                if (!isToday && createdAt is Timestamp) {
                  final d = createdAt.toDate();
                  if (d.isAfter(startOfToday.subtract(const Duration(hours: 6))) &&
                      d.isBefore(endOfToday.add(const Duration(hours: 6)))) {
                    isToday = true;
                  }
                }

                if (isToday) {
                  existingDocRef = doc.reference;
                  break;
                }
              }
            }

            // Priority 3: Fallback to the latest document in sortedDocs
            existingDocRef ??= sortedDocs.first.reference;
          }
        } catch (e) {
          debugPrint('Error searching DAILY_ROUTE_INSPECTION by ROUTE: $e');
        }
      }

      // Secondary Search: Query by CREATED_AT today range if not matched by ROUTE query
      if (existingDocRef == null) {
        try {
          final querySnap = await FirebaseFirestore.instance
              .collection('DAILY_ROUTE_INSPECTION')
              .where('CREATED_AT', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
              .where('CREATED_AT', isLessThanOrEqualTo: Timestamp.fromDate(endOfToday))
              .get();

          for (final doc in querySnap.docs) {
            final data = doc.data();
            final rawRoute = data['ROUTE'];
            final docRoute = (rawRoute ?? '').toString().trim();
            final docRouteId = (data['ROUTE_ID'] ?? '').toString().trim();

            bool isMatch = false;

            // Match by ROUTE (string or int)
            if (effectiveRoute.isNotEmpty) {
              if (docRoute == effectiveRoute || docRoute.toLowerCase() == effectiveRoute.toLowerCase()) {
                isMatch = true;
              }
              final routeInt = int.tryParse(effectiveRoute);
              if (!isMatch && routeInt != null) {
                if (rawRoute is int && rawRoute == routeInt) {
                  isMatch = true;
                } else if (int.tryParse(docRoute) == routeInt) {
                  isMatch = true;
                }
              }
            }

            // Match by ROUTE_ID
            if (!isMatch && routeId.isNotEmpty && docRouteId.isNotEmpty) {
              if (docRouteId == routeId || docRouteId.toLowerCase() == routeId.toLowerCase()) {
                isMatch = true;
              }
            }

            if (isMatch) {
              existingDocRef = doc.reference;
              break;
            }
          }
        } catch (e) {
          debugPrint('Error searching DAILY_ROUTE_INSPECTION by CREATED_AT today: $e');
        }
      }

      final checkItemsList = checkItems.map((item) => item.toMap()).toList();

      final updateData = {
        'STATUS': 'Completed',
        'STAFF_NAME': driverName,
        'STAFF_ID': staffId,
        'VEHICLE_NUMBER': vehiclePlate,
        'PASSED_COUNT': _passedCount,
        'FAILED_COUNT': _failedCount,
        'FLEET_CHECKLIST_ITEMS': checkItemsList,
        'EXTRA_COMMENTS': _extraCommentsController.text.trim(),
        'UPDATED_AT': nowTimestamp,
        'SUBMITTED_TIME': nowTimestamp,
        'INSPECTION_DATE': _todayUaeDate,
        'ROUTE': effectiveRoute,
        if (routeId.isNotEmpty) 'ROUTE_ID': routeId,
        if (region.isNotEmpty) 'REGION': region,
        'DAY': _dayOfWeek,
      };

      if (existingDocRef != null) {
        debugPrint("Updating existing server doc in DAILY_ROUTE_INSPECTION: ${existingDocRef.id}");
        await existingDocRef.set(updateData, SetOptions(merge: true));
      } else {
        final newDocId = _inspectionId ?? DateTime.now().millisecondsSinceEpoch.toString();
        debugPrint("No existing server doc found, creating new doc in DAILY_ROUTE_INSPECTION with id: $newDocId");
        await FirebaseFirestore.instance
            .collection('DAILY_ROUTE_INSPECTION')
            .doc(newDocId)
            .set({
          ...updateData,
          'ID': newDocId,
          'CREATED_AT': nowTimestamp,
        }, SetOptions(merge: true));
      }

      // 2. Update ROUTES
      if (effectiveRoute.isNotEmpty) {
        try {
          var routeSnap = await FirebaseFirestore.instance
              .collection('ROUTES')
              .where('ROUTE_NO', isEqualTo: effectiveRoute)
              .get();
          if (routeSnap.docs.isEmpty) {
            final rInt = int.tryParse(effectiveRoute);
            if (rInt != null) {
              routeSnap = await FirebaseFirestore.instance
                  .collection('ROUTES')
                  .where('ROUTE_NO', isEqualTo: rInt)
                  .get();
            }
          }
          for (var doc in routeSnap.docs) {
            await doc.reference.update({
              'VEHICLE_INSPECTION': true,
              'INSPECTION_DATE': _todayUaeDate,
            });
          }
        } catch (e) {
          debugPrint('Error updating ROUTES vehicle inspection: $e');
        }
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

      if (widget.onSubmit != null) {
        await widget.onSubmit!(updateData);
      } else {
        await _navigateToDriverHome();
      }
    } catch (e) {
      debugPrint("Error submitting inspection to Firestore: $e");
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
  

  //1. userAuthorizedForDriver() – Authenticates driver, loads required data, and navigates to Driver Home.
  // 2. pushAndRemoveUntil() – Clears navigation history and prevents going back to Inspection Screen.
  // 3. Firestore .doc().set() – Saves inspection data with a unique ID to prevent duplicates.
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


  // appbar  logout  button callback to salesman app 
  void _onLogoutPressed() async {
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final smPhone = prefs.getString('SM_phoneNumber');

    if (smPhone != null && smPhone.isNotEmpty) {
      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Center(
            child: Image.asset(
              'assets/loading-ezgif.com-gif-to-webp-converter.webp',
            ),
          );
        },
      );

      try {
        final salesManAuthPro =
            Provider.of<AuthProviderForSalesMan>(context, listen: false);
        await salesManAuthPro.userAuthorizedForSalesMan(smPhone, context);
      } catch (e) {
        debugPrint("Error returning to salesman: $e");
        if (mounted && Navigator.canPop(context)) {
          Navigator.of(context).pop();
        }
      }
      return;
    }

    if (!mounted) return;
    final driverAuthPro =
        Provider.of<AuthProviderForDriver>(context, listen: false);

    driverAuthPro.logOutAlert(context);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isTimeMismatch && !_isFromSalesman && _currentStep == 0,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || _isTimeMismatch) return;
        if (_currentStep == 1) {
          setState(() => _currentStep = 0);
          return;
        }
        if (_isFromSalesman) {
          _onLogoutPressed();
          return;
        }
      },
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: const Color(0xffF8FAFC),
            appBar: AppBar(
              scrolledUnderElevation: 0,
              backgroundColor: whiteFFFF,
              elevation: 0,
              centerTitle: true,
              automaticallyImplyLeading: false,
              leading: _currentStep == 1
                  ? IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: black1111,
                        size: 20,
                      ),
                      onPressed: () => setState(() => _currentStep = 0),
                    )
                  : (_isFromSalesman
                      ? IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: black1111,
                            size: 20,
                          ),
                          onPressed: _onLogoutPressed,
                        )
                      : null),
              title: Text(
                _currentStep == 0
                    ? 'Daily Vehicle Inspection'
                    : 'Pre-Trip Checklist',
                style: GoogleFonts.poppins(
                  fontSize: font16,
                  fontWeight: wt600,
                  color: black1111,
                ),
              ),
              actions: [
                IconButton(
                  tooltip: _isFromSalesman ? 'Back to Salesman' : 'Logout',
                  icon: const Icon(
                    Icons.logout_rounded,
                    color: black1111,
                    size: 22,
                  ),
                  onPressed: _onLogoutPressed,
                ),
              ],
            ),
            body: _currentStep == 0 ? _buildStartStep() : _buildChecklistStep(),
            bottomNavigationBar: _currentStep == 1 && !_isLoadingChecklist
                ? InspectionSummaryBarWidget(
                    totalItems: _checklistItems.length,
                    passedCount: _passedCount,
                    failedCount: _failedCount,
                    isSubmitting: _isSubmitting,
                    isUploading: _uploadingItemIds.isNotEmpty,
                    onSubmit: _submitInspection,
                  )
                : null,
          ),
          if (_isTimeMismatch) _buildTimeMismatchOverlay(),
        ],
      ),
    );
  }

  Widget _buildTimeMismatchOverlay() {
    final serverLocal = _currentServerLocalTime ?? DateTime.now();
    final serverDateStr = DateFormat('dd-MM-yyyy').format(serverLocal);
    final serverTimeStr = DateFormat('hh:mm a').format(serverLocal);

    return Positioned.fill(
      child: Material(
        color: Colors.black.withValues(alpha: 0.65),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 400),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xffFEE2E2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.access_time_filled_rounded,
                        color: Color(0xffDC2626),
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Date & Time Mismatch',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: font18,
                        fontWeight: wt600,
                        color: black1111,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your device date and time do not match the server date and time.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: font13,
                        fontWeight: wt400,
                        color: grey5A5A,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xffE2E8F0)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Correct Server Date: $serverDateStr',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: font14,
                              fontWeight: wt600,
                              color: black1111,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Correct Server Time: $serverTimeStr',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: font14,
                              fontWeight: wt600,
                              color: blue4E9E,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Please correct your device date and time to continue.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: font13,
                        fontWeight: wt500,
                        color: const Color(0xffDC2626),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          NativeDateMonitor.openDateSettings();
                        },
                        icon: const Icon(
                          Icons.settings_rounded,
                          color: whiteFFFF,
                          size: 18,
                        ),
                        label: Text(
                          'Open Date Settings',
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt600,
                            color: whiteFFFF,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue4E9E,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStartStep() {
    return InspectionStartCardWidget(
      vehiclePlateController: _vehiclePlateController,
      driverNameController: _driverNameController,
      onStartInspection: _onStartInspectionTapped,
      displayDate: _displayDate,
    );
  }

  Widget _buildChecklistStep() {
    if (_isLoadingChecklist) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(blue4E9E),
        ),
      );
    }

    if (_checklistError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: Color(0xffDC2626),
              ),
              const SizedBox(height: 12),
              Text(
                'Failed to load checklist',
                style: GoogleFonts.poppins(
                  fontSize: font16,
                  fontWeight: wt600,
                  color: black1111,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _checklistError!,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: font13,
                  color: grey5A5A,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _loadScheduledChecklistItems,
                icon: const Icon(Icons.refresh, color: whiteFFFF, size: 18),
                label: Text(
                  'Retry',
                  style: GoogleFonts.poppins(
                    fontSize: font14,
                    fontWeight: wt500,
                    color: whiteFFFF,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue4E9E,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_checklistItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.checklist_rounded,
              size: 48,
              color: grey8080,
            ),
            const SizedBox(height: 12),
            Text(
              'No checklist items configured',
              style: GoogleFonts.poppins(
                fontSize: font15,
                fontWeight: wt500,
                color: grey5A5A,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: _checklistItems.length + 1,
      itemBuilder: (context, index) {
        if (index == _checklistItems.length) {
          return _buildExtraCommentsCard();
        }

        final item = _checklistItems[index];
        _defectNotes.putIfAbsent(
          item.itemId,
          () => TextEditingController(),
        );

        final isFail = _itemStatus[item.itemId] == 'Fail';
        final noteText = _defectNotes[item.itemId]?.text.trim() ?? '';
        final noteError = (_hasAttemptedSubmit && isFail && noteText.isEmpty)
            ? 'Defect description is required'
            : null;

        return ChecklistItemCardWidget(
          item: item,
          index: index,
          status: _itemStatus[item.itemId],
          onStatusChanged: (newStatus) {
            setState(() {
              _itemStatus[item.itemId] = newStatus;
            });
          },
          defectNoteController: _defectNotes[item.itemId]!,
          noteError: noteError,
          onNoteChanged: (val) {
            if (_hasAttemptedSubmit) {
              setState(() {});
            }
          },
          defectPhoto: _defectPhotos[item.itemId],
          isUploadingPhoto: _uploadingItemIds.contains(item.itemId),
          isPhotoUploaded: _defectPhotoUrls.containsKey(item.itemId),
          uploadError: _uploadErrors[item.itemId],
          onAddPhoto: () => _pickDefectPhoto(item.itemId),
          onRemovePhoto: () {
            setState(() {
              _defectPhotos.remove(item.itemId);
              _defectPhotoUrls.remove(item.itemId);
              _uploadingItemIds.remove(item.itemId);
              _uploadErrors.remove(item.itemId);
            });
          },
          onRetryPhoto: () => _retryPhotoUpload(item.itemId),
          onViewPhoto: (photoUrl) {
            ImagePreviewDialog.show(context, photoUrl);
          },
        );
      },
    );
  }

  Widget _buildExtraCommentsCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffE2E8F0),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: Color(0xffF1F5F9),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 14,
                    color: Color(0xff334155),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Additional Comments',
                      style: GoogleFonts.poppins(
                        fontSize: font14,
                        fontWeight: wt600,
                        color: black1111,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add any observations or information not covered in the checklist.',
                      style: GoogleFonts.poppins(
                        fontSize: font11,
                        fontWeight: wt400,
                        color: grey8080,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: TextField(
              controller: _extraCommentsController,
              maxLines: 3,
              minLines: 2,
              style: GoogleFonts.poppins(
                fontSize: font13,
                fontWeight: wt400,
                color: black1111,
              ),
              decoration: InputDecoration(
                hintText: 'Enter extra comments or notes...',
                hintStyle: GoogleFonts.poppins(
                  fontSize: font13,
                  fontWeight: wt400,
                  color: grey8080,
                ),
                contentPadding: const EdgeInsets.all(12),
                filled: true,
                fillColor: const Color(0xffF8FAFC),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xffE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xffE2E8F0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: blue4E9E, width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
