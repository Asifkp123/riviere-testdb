import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/activityModel.dart';

/// Returns true when [value] contains a meaningful value that can be copied.
bool canCopyTaskValue(String? value) {
  if (value == null) return false;
  final trimmed = value.trim();
  return trimmed.isNotEmpty &&
      trimmed != '-' &&
      trimmed != '*' &&
      trimmed.toLowerCase() != 'nil' &&
      trimmed.toLowerCase() != 'null' &&
      trimmed.toLowerCase() != 'n/a';
}

/// Resolves the customer's primary phone number from an [ActivityModel],
/// matching the fallback order used in the task details views.
String resolveActivityPhoneNumber(ActivityModel task) {
  final mainPhone = task.customerMainPhoneNumber.trim();
  if (canCopyTaskValue(mainPhone)) {
    return mainPhone;
  }
  final addedPhone = task.addedCustomerMobileNumber.trim();
  if (canCopyTaskValue(addedPhone)) {
    return addedPhone;
  }
  if (task.customerPhoneNumber.isNotEmpty) {
    for (final entry in task.customerPhoneNumber) {
      final candidate = entry?.toString().trim() ?? '';
      if (canCopyTaskValue(candidate)) {
        return candidate;
      }
    }
  }
  return '-';
}

/// Copies [textToCopy] to the clipboard and displays a brief confirmation snackbar.
Future<void> copyTaskFieldToClipboard({
  required BuildContext context,
  required String textToCopy,
  String? copyMessage,
}) async {
  final trimmed = textToCopy.trim();
  if (!canCopyTaskValue(trimmed)) return;
  await Clipboard.setData(ClipboardData(text: trimmed));
  if (!context.mounted) return;
  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger?.hideCurrentSnackBar();
  messenger?.showSnackBar(
    SnackBar(
      content: Text(copyMessage ?? 'Copied to clipboard'),
      duration: const Duration(seconds: 2),
    ),
  );
}

/// Compact clickable copy icon button for task lists and details grids.
Widget buildTaskCopyIcon({
  required BuildContext? context,
  required String textToCopy,
  String? copyMessage,
  double iconSize = 14,
}) {
  if (context == null || !canCopyTaskValue(textToCopy)) {
    return const SizedBox.shrink();
  }
  return Tooltip(
    message: 'Copy',
    child: InkWell(
      borderRadius: BorderRadius.circular(4),
      onTap: () => copyTaskFieldToClipboard(
        context: context,
        textToCopy: textToCopy,
        copyMessage: copyMessage,
      ),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Icon(
          Icons.copy_rounded,
          size: iconSize,
          color: blue3F9D,
        ),
      ),
    ),
  );
}
