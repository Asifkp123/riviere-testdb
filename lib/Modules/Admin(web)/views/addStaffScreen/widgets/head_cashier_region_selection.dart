import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

class HeadCashierRegionMultiSelect extends StatefulWidget {
  final bool enabled;
  const HeadCashierRegionMultiSelect({super.key, this.enabled = true});

  @override
  State<HeadCashierRegionMultiSelect> createState() =>
      _HeadCashierRegionMultiSelectState();
}

class _HeadCashierRegionMultiSelectState
    extends State<HeadCashierRegionMultiSelect> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  @override
  void dispose() {
    _closeOverlay();
    super.dispose();
  }

  void _openOverlay() {
    if (_isOpen || !mounted) return;
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
  }

  void _closeOverlay() {
    if (!_isOpen) return;
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  void _toggleOverlay() {
    if (_isOpen) {
      _closeOverlay();
    } else {
      _openOverlay();
    }
  }

  OverlayEntry _createOverlayEntry() {
    final renderBox = context.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? const Size(300, 50);

    return OverlayEntry(
      builder: (overlayContext) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _closeOverlay,
                child: const SizedBox.expand(),
              ),
            ),
            Positioned(
              width: size.width < 220 ? 220 : size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0.0, size.height + 4.0),
                child: Material(
                  elevation: 6.0,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD5D9DF)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 4,
                    ),
                    child: Consumer<AdminProvider>(
                      builder: (context, provider, _) {
                        final regionList = provider.regionModelList;
                        // Deduplicate region names from DB
                        final seenNames = <String>{};
                        final uniqueRegions = regionList
                            .where((r) => seenNames.add(r.regionName))
                            .toList();

                        if (uniqueRegions.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Center(
                              child: Text(
                                "No regions available",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          );
                        }

                        return ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxHeight: 250,
                          ),
                          child: ListView.separated(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: uniqueRegions.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1, color: Color(0xFFF0F0F0)),
                            itemBuilder: (context, index) {
                              final region = uniqueRegions[index];
                              final isChecked = provider
                                  .selectedHeadCashierRegions
                                  .contains(region.regionName);

                              return InkWell(
                                onTap: () {
                                  provider.toggleHeadCashierRegion(
                                      region.regionName);
                                },
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 8.0,
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: Checkbox(
                                          activeColor: const Color(0xFF2C3F9D),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          value: isChecked,
                                          onChanged: (bool? val) {
                                            provider.toggleHeadCashierRegion(
                                                region.regionName);
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          region.regionName,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: isChecked
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                            color: isChecked
                                                ? const Color(0xFF2C3F9D)
                                                : Colors.black87,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final selectedRegions = provider.selectedHeadCashierRegions;
        return CompositedTransformTarget(
          link: _layerLink,
          child: InkWell(
            onTap: widget.enabled ? _toggleOverlay : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      selectedRegions.isNotEmpty
                          ? selectedRegions.join(", ")
                          : "Select Region",
                      style: TextStyle(
                        fontSize: 16,
                        color: selectedRegions.isNotEmpty
                            ? Colors.black
                            : Colors.grey[600],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    _isOpen
                        ? Icons.keyboard_arrow_up_outlined
                        : Icons.keyboard_arrow_down_outlined,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
