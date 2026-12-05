import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riviere/Constants/myColors.dart';

/// Shared helper for copying non-empty form fields to the system clipboard as
/// structured JSON and pasting them back on desktop (`Ctrl + V` / `Cmd + V`).
class FormClipboardHelper {
  /// Copies all non-empty values returned by [readFields] as structured JSON.
  static Future<void> copyFields({
    required BuildContext context,
    required String formType,
    required Map<String, String> Function() readFields,
  }) async {
    final Map<String, String> fields = {};

    readFields().forEach((key, value) {
      if (value.trim().isNotEmpty) {
        fields[key] = value;
      }
    });

    if (fields.isEmpty) {
      if (!context.mounted) return;
      return;
    }

    final payload = jsonEncode({
      'type': formType,
      'fields': fields,
    });

    await Clipboard.setData(ClipboardData(text: payload));
    if (!context.mounted) return;
    final screenWidth = MediaQuery.of(context).size.width;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied ${fields.length} field(s) to clipboard'),
        duration: const Duration(seconds: 2),
        behavior: kIsWeb ? SnackBarBehavior.floating : SnackBarBehavior.fixed,
        margin: kIsWeb
            ? EdgeInsets.only(
                left: screenWidth > 360 ? screenWidth - 340 : 16,
                right: 16,
                bottom: 16,
              )
            : null,
      ),
    );
  }

  /// Reads system clipboard JSON, validates [formType], and invokes each
  /// matching setter in [fieldSetters] while leaving uncopied fields unchanged.
  static Future<void> pasteFields({
    required BuildContext context,
    required String formType,
    required Map<String, void Function(String value)> fieldSetters,
  }) async {
    final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    final rawText = clipboardData?.text;
    if (rawText == null || rawText.trim().isEmpty) return;

    dynamic decoded;
    try {
      decoded = jsonDecode(rawText);
    } catch (_) {
      return;
    }

    if (decoded is! Map<String, dynamic>) return;
    if (decoded['type'] != formType) return;

    final rawFields = decoded['fields'];
    if (rawFields is! Map) return;

    int pastedCount = 0;
    fieldSetters.forEach((key, setter) {
      final val = rawFields[key];
      if (val is String && val.trim().isNotEmpty) {
        setter(val);
        pastedCount++;
      }
    });

    if (!context.mounted || pastedCount == 0) return;
  }
}

/// Reusable outlined copy action button for Customer Care forms.
class CopyButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  final String tooltip;
  final IconData icon;
  final Color color;
  final Color backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double fontSize;
  final double iconSize;

  const CopyButton({
    super.key,
    required this.onTap,
    this.label = 'Copy',
    this.tooltip = 'Copy filled fields',
    this.icon = Icons.copy,
    this.color = blue3F9D,
    this.backgroundColor = whiteFFFF,
    this.borderRadius = 8,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    this.fontSize = 10,
    this.iconSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        canRequestFocus: false,
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
                size: iconSize,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
