import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Reusable outlined action button for saving a Customer Care form draft.
class SaveDraftButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoading;
  final double? width;
  final double height;
  final String label;

  const SaveDraftButton({
    super.key,
    required this.onTap,
    this.isLoading = false,
    this.width = 82,
    this.height = 28,
    this.label = 'Draft',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width / 4.8,
      height: height,
      child: Tooltip(
        message: 'Save $label',
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: blue3F9D.withValues(alpha: 0.4),
              ),
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: blue3F9D,
                      ),
                    )
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.save_outlined,
                            color: blue3F9D,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text_Widget(
                            text: label,
                            fontSize: font10,
                            fontweight: wt600,
                            color: blue3F9D,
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
