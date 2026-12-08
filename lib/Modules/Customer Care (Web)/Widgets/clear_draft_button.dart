import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Reusable outlined action button for clearing a saved Customer Care form draft.
class ClearDraftButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoading;
  final double? width;
  final double height;
  final String label;

  const ClearDraftButton({
    super.key,
    required this.onTap,
    this.isLoading = false,
    this.width = 96,
    this.height = 28,
    this.label = 'Clear Draft',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width / 4.8,
      height: height,
      child: Tooltip(
        message: label,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.red.withValues(alpha: 0.45),
              ),
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.red,
                      ),
                    )
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text_Widget(
                            text: label,
                            fontSize: font10,
                            fontweight: wt600,
                            color: Colors.red,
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
}

/// Shows a confirmation dialog before deleting a saved Customer Care draft.
Future<bool> showClearDraftConfirmationDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        title: Text_Widget(
          text: 'Clear Draft',
          fontSize: font14,
          fontweight: wt600,
          color: black1111,
        ),
        content: Text_Widget(
          text: 'Are you sure you want to clear the saved draft for this page?',
          fontSize: font12,
          fontweight: wt400,
          color: grey4F4F,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text_Widget(
              text: 'Cancel',
              fontSize: font12,
              fontweight: wt500,
              color: grey4F4F,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: whiteFFFF,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text_Widget(
              text: 'Clear Draft',
              fontSize: font12,
              fontweight: wt600,
              color: whiteFFFF,
            ),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}

/// Shows a floating feedback snackbar for Customer Care draft actions.
void showDraftFeedbackSnackBar(
  BuildContext context, {
  required String message,
  required Color backgroundColor,
  int durationSeconds = 2,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(left: leftMargin, right: 20, bottom: 20),
      duration: Duration(seconds: durationSeconds),
    ),
  );
}
