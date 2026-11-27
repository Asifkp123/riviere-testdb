import 'package:cloud_firestore/cloud_firestore.dart';

/// Sub-item model for individual checklist inspection results
class DailyFleetCheckItem {
  final String itemId;
  final String title;
  final String status; // 'Pass', 'Fail'
  final String photo;
  final List<String> photos;
  final Timestamp? submittedTime;
  final String driverNote;
  final bool isFixed;
  final String fixedRemark;
  final String inspectionFrequency;

  DailyFleetCheckItem({
    required this.itemId,
    required this.title,
    required this.status,
    this.photo = '',
    this.photos = const [],
    this.submittedTime,
    this.driverNote = '',
    this.isFixed = false,
    this.fixedRemark = '',
    this.inspectionFrequency = '',
  });

  List<String> get effectivePhotos {
    if (photos.isNotEmpty) return photos;
    if (photo.trim().isNotEmpty) return [photo.trim()];
    return const [];
  }

  Map<String, dynamic> toMap() {
    return {
      'ITEM_ID': itemId,
      'TITLE': title,
      'STATUS': status,
      'PHOTO': photo,
      'PHOTOS': photos,
      if (submittedTime != null) 'SUBMITTED_TIME': submittedTime,
      'DRIVER_NOTE': driverNote,
      if (isFixed) 'IS_FIXED': isFixed,
      if (fixedRemark.isNotEmpty) 'FIXED_REMARK': fixedRemark,
      if (inspectionFrequency.isNotEmpty)
        'INSPECTION_FREQUENCY': inspectionFrequency,
    };
  }

  factory DailyFleetCheckItem.fromMap(Map<String, dynamic> map) {
    Timestamp? parsedTime;
    final rawTime = map['SUBMITTED_TIME'];
    if (rawTime is Timestamp) {
      parsedTime = rawTime;
    } else if (rawTime is DateTime) {
      parsedTime = Timestamp.fromDate(rawTime);
    }

    final rawPhoto = map['PHOTO'] ?? map['PHOTO_URL'] ?? map['IMAGE_URL'] ?? map['IMAGE'];
    final rawPhotos = map['PHOTOS'] ?? map['IMAGES'] ?? map['PHOTO_URLS'];
    final List<String> parsedPhotos = [];
    if (rawPhotos is List) {
      for (final p in rawPhotos) {
        if (p != null && p.toString().trim().isNotEmpty) {
          parsedPhotos.add(p.toString().trim());
        }
      }
    }
    if (parsedPhotos.isEmpty && rawPhoto != null && rawPhoto.toString().trim().isNotEmpty) {
      parsedPhotos.add(rawPhoto.toString().trim());
    }

    final bool parsedIsFixed = map['IS_FIXED'] == true || map['is_fixed'] == true;
    final String parsedFixedRemark =
        map['FIXED_REMARK']?.toString() ?? map['fixed_remark']?.toString() ?? '';
    final String parsedFrequency = map['INSPECTION_FREQUENCY']?.toString() ?? '';

    return DailyFleetCheckItem(
      itemId: map['ITEM_ID']?.toString() ?? '',
      title: map['TITLE']?.toString() ?? '',
      status: map['STATUS']?.toString() ?? 'Pass',
      photo: rawPhoto?.toString() ?? (parsedPhotos.isNotEmpty ? parsedPhotos.first : ''),
      photos: parsedPhotos,
      submittedTime: parsedTime,
      driverNote: map['DRIVER_NOTE']?.toString() ?? '',
      isFixed: parsedIsFixed,
      fixedRemark: parsedFixedRemark,
      inspectionFrequency: parsedFrequency,
    );
  }
}

