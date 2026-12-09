import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/checklist/controllers/fleet_manager_checklist_provider.dart';
import 'package:riviere/Modules/fleet_manager/checklist/models/fleet_checklist_model.dart';
import 'package:riviere/Modules/fleet_manager/checklist/views/widget/checklist_item_widget.dart';
import 'package:riviere/Modules/fleet_manager/checklist/views/widget/fleet_manager_add_item_dialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../dashboard/views/widgets/fleet_manager_responsive_helper.dart';

class FleetManagerChecklistView extends StatefulWidget {
  const FleetManagerChecklistView({super.key});

  @override
  State<FleetManagerChecklistView> createState() =>
      _FleetManagerChecklistViewState();
}

class _FleetManagerChecklistViewState extends State<FleetManagerChecklistView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final provider = context.read<FleetManagerChecklistProvider>();
        if (!provider.isListening) {
          provider.listenToChecklist();
        }
      }
    });
  }

  String _resolveChecklistImageUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return '';
    if (kIsWeb &&
        trimmed.startsWith('http') &&
        !trimmed.contains('cors-anywhere')) {
      return 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$trimmed';
    }
    return trimmed;
  }

  void _showRightSnackBar(
    BuildContext context, {
    required String message,
    required bool isError,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 600;

    final targetWidth = isDesktop ? 360.0 : screenWidth - 32;
    final leftMargin = isDesktop ? (screenWidth - targetWidth - 24) : 16.0;
    final rightMargin = isDesktop ? 24.0 : 16.0;

    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        backgroundColor:
            isError ? const Color(0xFFEF4444) : const Color(0xFF10B981),
        margin: EdgeInsets.only(
          left: leftMargin > 0 ? leftMargin : 16.0,
          right: rightMargin,
          bottom: 24,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 3),
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddItemDialog(
    BuildContext context,
    FleetManagerChecklistProvider provider,
  ) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => FleetManagerAddItemDialog(
        isEdit: false,
        onAddItem: (heading, description, inspectionFrequency, referenceImage,
            existingUrl) async {
          final success = await provider.addItem(
            title: heading,
            description: description,
            inspectionFrequency: inspectionFrequency,
            photoFile: referenceImage,
          );
          if (!success && context.mounted) {
            _showRightSnackBar(
              context,
              message:
                  "Failed to add checklist item: ${provider.errorMessage ?? 'Unknown error'}",
              isError: true,
            );
          }
        },
      ),
    );
  }

  void _showEditItemDialog(
    BuildContext context,
    FleetManagerChecklistProvider provider,
    FleetChecklistModel item,
  ) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => FleetManagerAddItemDialog(
        isEdit: true,
        initialHeading: item.title,
        initialDescription: item.description,
        initialInspectionFrequency: item.inspectionFrequency,
        initialPhotoUrl: item.photo,
        onAddItem: (heading, description, inspectionFrequency, referenceImage,
            existingUrl) async {
          final success = await provider.editItem(
            itemId: item.itemId,
            title: heading,
            description: description,
            inspectionFrequency: inspectionFrequency,
            photoFile: referenceImage,
            existingPhotoUrl: existingUrl,
          );
          if (!success && context.mounted) {
            _showRightSnackBar(
              context,
              message:
                  "Failed to update checklist item: ${provider.errorMessage ?? 'Unknown error'}",
              isError: true,
            );
          }
        },
      ),
    );
  }

  Future<void> _confirmDeleteItem(
    BuildContext context,
    FleetManagerChecklistProvider provider,
    FleetChecklistModel item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Delete Checklist Item",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        content: Text(
          "Are you sure you want to delete '${item.title}'? This action will remove it from driver inspection lists.",
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF4B5563),
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx, false),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFE5E7EB)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Color(0xFF374151)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final success = await provider.deleteItem(item.itemId);
      if (!success && context.mounted) {
        _showRightSnackBar(
          context,
          message:
              "Failed to delete checklist item: ${provider.errorMessage ?? 'Unknown error'}",
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FleetManagerChecklistProvider>(
      builder: (context, provider, child) {
        final viewingItem = provider.viewingItem;
        final isDesktop = FleetResponsive.isDesktop(context);
        final isMobile = FleetResponsive.isMobile(context);

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32 : (isMobile ? 14 : 20),
            vertical: isDesktop ? 28 : (isMobile ? 16 : 20),
          ),
          child: viewingItem != null
              ? _buildItemDetailView(
                  context, provider, viewingItem, isDesktop, isMobile)
              : _buildListView(context, provider, isDesktop, isMobile),
        );
      },
    );
  }

  Widget _buildListView(
    BuildContext context,
    FleetManagerChecklistProvider provider,
    bool isDesktop,
    bool isMobile,
  ) {
    final items = provider.items;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Header with Title on Left and "Add item" Button
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDesktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Checklist management",
                          fontSize: font22,
                          fontweight: wt700,
                          color: black1111,
                        ),
                        const SizedBox(height: 4),
                        Text_Widget(
                          text:
                              "Create and maintain the standard route inspection checklist.",
                          fontSize: font13,
                          fontweight: wt400,
                          color: grey7070,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 138.6,
                    height: 42,
                    child: ElevatedButton(
                      onPressed: () => _showAddItemDialog(context, provider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0077D7),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                          side: const BorderSide(
                            color: Color(0xFF0077D7),
                            width: 0.8,
                          ),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, size: 18, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Add item",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Checklist management",
                    fontSize: isMobile ? font18 : font22,
                    fontweight: wt700,
                    color: black1111,
                  ),
                  const SizedBox(height: 4),
                  Text_Widget(
                    text:
                        "Create and maintain the standard route inspection checklist.",
                    fontSize: font12,
                    fontweight: wt400,
                    color: grey7070,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      height: 38,
                      child: ElevatedButton(
                        onPressed: () => _showAddItemDialog(context, provider),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0077D7),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 16, color: Colors.white),
                            SizedBox(width: 6),
                            Text(
                              "Add item",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 18),
            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFE5E7EB),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // 2. Checklist Definitions Card
        Container(
          padding: EdgeInsets.all(isDesktop ? 24 : 16),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: black0000.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card Header (Responsive with LayoutBuilder to prevent overflow on narrow screens)
              LayoutBuilder(
                builder: (context, headerConstraints) {
                  final bool hasActionButtons =
                      provider.hasOrderChanged || provider.isSavingOrder;
                  final bool isNarrow = headerConstraints.maxWidth < 420;

                  final titleWidget = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Checklist definitions",
                        fontSize: font16,
                        fontweight: wt700,
                        color: black1111,
                      ),
                      const SizedBox(height: 3),
                      Text_Widget(
                        text: "${items.length} standard items",
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey7070,
                      ),
                    ],
                  );

                  if (!hasActionButtons) {
                    return titleWidget;
                  }

                  final buttonsWidget = Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: provider.isSavingOrder
                            ? null
                            : () => provider.cancelOrderChanges(),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF6B7280),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          minimumSize: const Size(0, 32),
                        ),
                        child: const Text(
                          "Discard",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      SizedBox(
                        height: 32,
                        child: ElevatedButton.icon(
                          onPressed: provider.isSavingOrder
                              ? null
                              : () async {
                                  final success = await provider.saveOrder();
                                  if (!success && context.mounted) {
                                    _showRightSnackBar(
                                      context,
                                      message: provider.errorMessage ??
                                          "Failed to save checklist order",
                                      isError: true,
                                    );
                                  }
                                },
                          icon: provider.isSavingOrder
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.check, size: 15),
                          label: Text(
                            provider.isSavingOrder ? "Saving..." : "Save order",
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0077D7),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );

                  if (isNarrow) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        titleWidget,
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: buttonsWidget,
                        ),
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      titleWidget,
                      const Spacer(),
                      buttonsWidget,
                    ],
                  );
                },
              ),

              const SizedBox(height: 16),

              // Checklist Items List View or Loading / Empty States
              if (provider.isLoading && items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF0077D7),
                      strokeWidth: 2.5,
                    ),
                  ),
                )
              else if (items.isEmpty)
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.fact_check_outlined,
                        size: 44,
                        color: Color(0xFF9CA3AF),
                      ),
                      SizedBox(height: 12),
                      Text(
                        "No checklist items defined yet",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF374151),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Click 'Add item' to create standard vehicle inspection items.",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              else
                ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  buildDefaultDragHandles: false,
                  itemCount: items.length,
                  onReorder: (oldIndex, newIndex) {
                    provider.reorderItems(oldIndex, newIndex);
                  },
                  proxyDecorator:
                      (Widget child, int index, Animation<double> animation) {
                    return Material(
                      elevation: 4,
                      color: Colors.transparent,
                      shadowColor: Colors.black.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      child: child,
                    );
                  },
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return Padding(
                      key: ValueKey(item.itemId),
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ChecklistItemWidget(
                        title: item.title,
                        description: item.description,
                        inspectionFrequency: item.inspectionFrequency,
                        icon: item.icon,
                        isSelected: index == provider.selectedItemIndex,
                        dragIndex: provider.isSavingOrder ? null : index,
                        onTap: () {
                          provider.setSelectedItemIndex(index);
                          provider.setViewingItem(item);
                        },
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// Detail view for a selected checklist item (matching reference design)
  Widget _buildItemDetailView(
    BuildContext context,
    FleetManagerChecklistProvider provider,
    FleetChecklistModel item,
    bool isDesktop,
    bool isMobile,
  ) {
    final itemIndex = provider.items.indexWhere((e) => e.itemId == item.itemId);
    final itemNumber = itemIndex >= 0 ? itemIndex + 1 : item.sortOrder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Back Header Bar
        Row(
          children: [
            InkWell(
              onTap: () {
                provider.setViewingItem(null);
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.chevron_left_rounded,
                  size: 18,
                  color: Color(0xFF4B5563),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),
        const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xFFE5E7EB),
        ),

        const SizedBox(height: 24),

        // 2. Main Detail Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(isDesktop ? 28 : (isMobile ? 16 : 20)),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: black0000.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Item Badge, Icon & Title Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      item.icon,
                      color: const Color(0xFF6366F1),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ITEM ${itemNumber.toString().padLeft(2, '0')}",
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0077D7),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        if (item.createdTime != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            "Created: ${DateFormat('dd MMM yyyy, hh:mm a').format(item.createdTime!)}",
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildFrequencyBadge(item.inspectionFrequency),
                ],
              ),

              const SizedBox(height: 22),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFF3F4F6),
              ),
              const SizedBox(height: 22),

              // DESCRIPTION
              const Text(
                "DESCRIPTION",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.description.isNotEmpty
                    ? item.description
                    : "No description provided.",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF374151),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // PHOTO EVIDENCE
              const Text(
                "PHOTO EVIDENCE",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    item.photo.isNotEmpty
                        ? Icons.check_circle_outline
                        : Icons.image_outlined,
                    color: item.photo.isNotEmpty
                        ? const Color(0xFF10B981)
                        : const Color(0xFF9CA3AF),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item.photo.isNotEmpty
                        ? "Reference photo attached"
                        : "Optional photo upload enabled (none attached)",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: item.photo.isNotEmpty
                          ? const Color(0xFF111827)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),

              if (item.photo.isNotEmpty) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 280),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _buildChecklistNetworkImage(
                      _resolveChecklistImageUrl(item.photo),
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to direct URL without proxy if proxy fails
                        return _buildChecklistNetworkImage(
                          item.photo,
                          errorBuilder: (c, e, s) => Container(
                            height: 130,
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.broken_image_outlined,
                                    color: Color(0xFF9CA3AF), size: 28),
                                SizedBox(height: 8),
                                Text(
                                  "Failed to load image preview",
                                  style: TextStyle(
                                      color: Color(0xFF6B7280), fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 36),

              // Bottom Actions: Delete & Edit item (Wrap for responsive layout)
              Align(
                alignment: Alignment.centerRight,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    // Delete Button
                    InkWell(
                      onTap: provider.isSaving
                          ? null
                          : () => _confirmDeleteItem(context, provider, item),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.delete_outline_rounded,
                              size: 16,
                              color: Color(0xFFEF4444),
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Delete",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Edit item Button
                    ElevatedButton.icon(
                      onPressed: provider.isSaving
                          ? null
                          : () => _showEditItemDialog(context, provider, item),
                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 16,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Edit item",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0077D7),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFrequencyBadge(String frequency) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: const Color(0xFFCBD5E1),
          width: 1,
        ),
      ),
      child: Text(
        frequency,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }

  Widget _buildChecklistNetworkImage(
    String url, {
    required ImageErrorWidgetBuilder errorBuilder,
  }) {
    return Image.network(
      url,
      fit: BoxFit.contain,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) return child;
        return _buildImageShimmer();
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _buildImageShimmer();
      },
      errorBuilder: errorBuilder,
    );
  }

  Widget _buildImageShimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE5E7EB),
      highlightColor: const Color(0xFFF3F4F6),
      child: Container(
        // height: 200,
        // width: 200,
        color: Colors.white,
      ),
    );
  }
}

/// Backwards compatibility typedef
typedef ChecklistDefinitionItem = FleetChecklistModel;
