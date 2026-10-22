import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

class GMRouteScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;

  const GMRouteScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
  });

  @override
  State<GMRouteScreen> createState() => _GMRouteScreenState();
}

class _GMRouteScreenState extends State<GMRouteScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _routeSearchController = TextEditingController();
  final TextEditingController _regionSearchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    if (widget.addedRegion.isNotEmpty &&
        widget.addedRegion.toLowerCase() != 'all') {
      _regionSearchController.text = widget.addedRegion;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final provider =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      final smPro =
          Provider.of<SalesManagerMainProvider>(context, listen: false);

      if (smPro.regions.isEmpty) {
        await smPro.fetchRegionsForGM();
        if (!mounted) return;
      }

      if (widget.addedRegion.isNotEmpty &&
          widget.addedRegion.toLowerCase() != 'all') {
        provider.searchGmRoutes(regionQuery: widget.addedRegion);
      } else {
        provider.searchGmRoutes(regionQuery: '');
      }

      if (provider.gmRouteProgressBarsCount.isEmpty &&
          !provider.isGmRouteProgressLoading) {
        final DateTime day = provider.selectedDateForHome ?? DateTime.now();
        final DateTime firstDate = DateTime(day.year, day.month, day.day);
        final DateTime endDate = firstDate.add(const Duration(
            hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
        await provider.fetchGMDeliveriesCountProgress(firstDate, endDate);
        if (!mounted) return;
        if (widget.addedRegion.isNotEmpty &&
            widget.addedRegion.toLowerCase() != 'all') {
          provider.searchGmRoutes(regionQuery: widget.addedRegion);
        }
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final provider =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      if (provider.isGmRouteLoadingMore) return;

      final DateTime day = provider.selectedDateForHome ?? DateTime.now();
      final DateTime firstDate = DateTime(day.year, day.month, day.day);
      final DateTime endDate = firstDate.add(const Duration(
          hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
      provider.fetchMoreGMRoutes(firstDate, endDate);
    }
  }

  void _performSearch(SalesManagerHomeScreenProvider provider) {
    provider.searchGmRoutes(
      routeQuery: _routeSearchController.text,
      regionQuery: _regionSearchController.text,
    );
  }

  void _clearFilters(SalesManagerHomeScreenProvider provider) {
    _routeSearchController.clear();
    _regionSearchController.clear();
    provider.searchGmRoutes(routeQuery: '', regionQuery: '');
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _routeSearchController.dispose();
    _regionSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWeb = width > 600;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Selector<SalesManagerHomeScreenProvider, DateTime?>(
          selector: (_, provider) => provider.selectedDateForHome,
          builder: (context, selectedDateForHome, _) {
            final DateTime date = selectedDateForHome ?? DateTime.now();
            final String formattedDate = DateFormat('dd-MMM-yyyy').format(date);
            return Appbar_Widget(
              title: "All Regions Routes Overview ($formattedDate)",
              fontSize: 15,
              fontWeight: wt500,
              onBackPressed: () => Navigator.pop(context),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search bars section: Route Search & Region Search + Clear Filters button
            _SearchSection(
              routeSearchController: _routeSearchController,
              regionSearchController: _regionSearchController,
              isWeb: isWeb,
              onSearch: (provider) => _performSearch(provider),
              onClear: (provider) => _clearFilters(provider),
            ),
            const SizedBox(height: 16),

            // Legend indicators & Right-side Clear Button (Secondary)
            _LegendSection(
              routeSearchController: _routeSearchController,
              regionSearchController: _regionSearchController,
              onResetAll: (provider) => _clearFilters(provider),
            ),
            const SizedBox(height: 12),

            // Route cards list
            Expanded(
              child: _RouteListSection(
                scrollController: _scrollController,
                addedById: widget.addedById,
                addedByName: widget.addedByName,
                addedByPhone: widget.addedByPhone,
                addedRegion: widget.addedRegion,
                addedRegionId: widget.addedRegionId,
                isWeb: isWeb,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Extracted search bar section to support web and mobile responsive layout cleanly.
class _SearchSection extends StatelessWidget {
  final TextEditingController routeSearchController;
  final TextEditingController regionSearchController;
  final bool isWeb;
  final void Function(SalesManagerHomeScreenProvider) onSearch;
  final void Function(SalesManagerHomeScreenProvider) onClear;

  const _SearchSection({
    required this.routeSearchController,
    required this.regionSearchController,
    required this.isWeb,
    required this.onSearch,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);

    return ListenableBuilder(
      listenable: Listenable.merge([routeSearchController, regionSearchController]),
      builder: (context, _) {
        final bool hasFilter = routeSearchController.text.isNotEmpty ||
            regionSearchController.text.isNotEmpty;

        if (isWeb) {
          return Row(
            children: [
              Expanded(
                child: _SearchInputField(
                  controller: routeSearchController,
                  hintText: "Search Route",
                  icon: Icons.search,
                  onSubmitted: () => onSearch(provider),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _RegionDropdownField(
                  controller: regionSearchController,
                  hintText: "Select Region",
                  icon: Icons.location_on_outlined,
                ),
              ),
              const SizedBox(width: 12),
              _SearchButton(
                isWeb: true,
                onTap: () => onSearch(provider),
              ),
              if (hasFilter) ...[
                const SizedBox(width: 12),
                _ClearFiltersButton(
                  isWeb: true,
                  onTap: () => onClear(provider),
                ),
              ],
            ],
          );
        }

        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _SearchInputField(
                    controller: routeSearchController,
                    hintText: "Search Route",
                    icon: Icons.search,
                    onSubmitted: () => onSearch(provider),
                  ),
                ),
                const SizedBox(width: 8),
                _SearchButton(
                  isWeb: false,
                  onTap: () => onSearch(provider),
                ),
                if (hasFilter) ...[
                  const SizedBox(width: 8),
                  _ClearFiltersButton(
                    isWeb: false,
                    onTap: () => onClear(provider),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            _RegionDropdownField(
              controller: regionSearchController,
              hintText: "Select Region",
              icon: Icons.location_on_outlined,
            ),
          ],
        );
      },
    );
  }
}

/// Modern floating dropdown & editable input field component for selecting/typing region filter.
class _RegionDropdownField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;

  const _RegionDropdownField({
    required this.controller,
    required this.hintText,
    required this.icon,
  });

  @override
  State<_RegionDropdownField> createState() => _RegionDropdownFieldState();
}

class _RegionDropdownFieldState extends State<_RegionDropdownField> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    if (_isOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Transparent barrier to dismiss popup when clicking outside
          GestureDetector(
            onTap: _closeDropdown,
            behavior: HitTestBehavior.translucent,
            child: const SizedBox.expand(),
          ),
          Positioned(
            width: size.width,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, size.height + 6),
              child: Material(
                elevation: 6,
                color: Colors.transparent,
                shadowColor: Colors.black26,
                borderRadius: BorderRadius.circular(14),
                child: _RegionDropdownMenu(
                  controller: widget.controller,
                  onSelect: (selectedRegion) {
                    widget.controller.text =
                        selectedRegion == "All Regions" ? "" : selectedRegion;
                    final provider = Provider.of<SalesManagerHomeScreenProvider>(
                        context,
                        listen: false);
                    provider.searchGmRoutes(regionQuery: widget.controller.text);
                    _closeDropdown();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
  }

  void _closeDropdown() {
    if (_overlayEntry != null) {
      try {
        _overlayEntry?.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  @override
  void dispose() {
    if (_overlayEntry != null) {
      try {
        _overlayEntry?.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
          border: Border.all(
            color: _isOpen ? blue3F9D : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: widget.controller,
          builder: (context, value, _) {
            final String currentText = value.text.trim();
            final bool hasValue = currentText.isNotEmpty &&
                currentText.toLowerCase() != 'all' &&
                currentText != 'All Regions';

            return Row(
              children: [
                Icon(
                  widget.icon,
                  color: hasValue ? blue3F9D : grey5454,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: widget.controller,
                    onTap: () {
                      if (!_isOpen) _openDropdown();
                    },
                    onChanged: (val) {
                      if (!_isOpen) _openDropdown();
                      final provider = Provider.of<SalesManagerHomeScreenProvider>(
                          context,
                          listen: false);
                      provider.searchGmRoutes(regionQuery: val);
                    },
                    onFieldSubmitted: (val) {
                      final provider = Provider.of<SalesManagerHomeScreenProvider>(
                          context,
                          listen: false);
                      provider.searchGmRoutes(regionQuery: val);
                      _closeDropdown();
                    },
                    cursorColor: grey9B9B,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      hintText: widget.hintText,
                      hintStyle: GoogleFonts.inter(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: grey9B9B,
                      ),
                      border: InputBorder.none,
                    ),
                    style: GoogleFonts.inter(
                      fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
                      fontSize: 13,
                      color: black1111,
                    ),
                  ),
                ),
                if (hasValue)
                  GestureDetector(
                    onTap: () {
                      widget.controller.clear();
                      final provider = Provider.of<SalesManagerHomeScreenProvider>(
                          context,
                          listen: false);
                      provider.searchGmRoutes(regionQuery: '');
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        Icons.clear,
                        color: grey5454,
                        size: 18,
                      ),
                    ),
                  ),
                GestureDetector(
                  onTap: _toggleDropdown,
                  child: AnimatedRotation(
                    turns: _isOpen ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: grey5454,
                      size: 22,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Floating Menu content rendered directly below the region search field.
class _RegionDropdownMenu extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSelect;

  const _RegionDropdownMenu({
    required this.controller,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return Consumer<SalesManagerMainProvider>(
          builder: (context, smPro, _) {
            final List<Map<String, String>> rawRegions = smPro.regions;

            final List<String> allOptions = ["All Regions"];
            for (var reg in rawRegions) {
              final String name = (reg["name"] ?? "").trim();
              if (name.isNotEmpty &&
                  name.toLowerCase() != "all" &&
                  !allOptions.any((opt) => opt.toLowerCase() == name.toLowerCase())) {
                allOptions.add(name);
              }
            }

            final String query = value.text.trim().toLowerCase();
            final List<String> regionOptions = allOptions.where((opt) {
              if (query.isEmpty || query == 'all' || query == 'all regions') return true;
              return opt.toLowerCase().contains(query);
            }).toList();

            final String currentText = value.text.trim();
            String selectedOption = "All Regions";
            if (currentText.isNotEmpty &&
                currentText.toLowerCase() != 'all' &&
                currentText != 'All Regions') {
              final String match = allOptions.firstWhere(
                (opt) => opt.toLowerCase() == currentText.toLowerCase(),
                orElse: () => '',
              );
              if (match.isNotEmpty) {
                selectedOption = match;
              } else {
                selectedOption = currentText;
              }
            }

            if (regionOptions.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: Text(
                  "No region found",
                  style: GoogleFonts.inter(fontSize: 13, color: grey5454),
                  textAlign: TextAlign.center,
                ),
              );
            }

            return Container(
              constraints: const BoxConstraints(maxHeight: 220),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                  shrinkWrap: true,
                  itemCount: regionOptions.length,
                  itemBuilder: (context, index) {
                    final String item = regionOptions[index];
                    final bool isSelected =
                        item.toLowerCase() == selectedOption.toLowerCase();

                    return InkWell(
                      onTap: () => onSelect(item),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        margin: const EdgeInsets.symmetric(vertical: 2),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? blue3F9D.withValues(alpha: 0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  fontSize: 13,
                                  color: isSelected ? blue3F9D : black1111,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: blue3F9D,
                                size: 18,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Extracted search button component.
class _SearchButton extends StatelessWidget {
  final bool isWeb;
  final VoidCallback onTap;

  const _SearchButton({
    required this.isWeb,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: isWeb ? 16 : 12),
        decoration: BoxDecoration(
          color: blue3F9D,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: Colors.white, size: isWeb ? 18 : 16),
            SizedBox(width: isWeb ? 6 : 4),
            Text(
              "Search",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: isWeb ? 13 : 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Extracted clear filters button component.
class _ClearFiltersButton extends StatelessWidget {
  final bool isWeb;
  final VoidCallback onTap;

  const _ClearFiltersButton({
    required this.isWeb,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: isWeb ? 14 : 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFFEBEB),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFFFB3B3)),
        ),
        child: Row(
          children: [
            Icon(Icons.filter_alt_off_outlined, color: Colors.red, size: isWeb ? 18 : 16),
            SizedBox(width: isWeb ? 6 : 4),
            Text(
              isWeb ? "Clear Filters" : "Clear",
              style: GoogleFonts.inter(
                color: Colors.red,
                fontWeight: FontWeight.w600,
                fontSize: isWeb ? 13 : 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable input field component with efficient local text tracking for suffix clear icon.
class _SearchInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final VoidCallback? onSubmitted;

  const _SearchInputField({
    required this.controller,
    required this.hintText,
    required this.icon,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: controller,
        builder: (context, value, _) {
          return TextFormField(
            controller: controller,
            onFieldSubmitted: onSubmitted != null ? (_) => onSubmitted!() : null,
            cursorColor: grey9B9B,
            decoration: InputDecoration(
              prefixIcon: Icon(
                icon,
                color: grey5454,
                size: 22,
              ),
              suffixIcon: value.text.isNotEmpty
                  ? GestureDetector(
                      onTap: controller.clear,
                      child: const Icon(
                        Icons.clear,
                        color: grey5454,
                        size: 18,
                      ),
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              hintText: hintText,
              hintStyle: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 13,
                color: grey9B9B,
              ),
              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Extracted legend section.
class _LegendSection extends StatelessWidget {
  final TextEditingController routeSearchController;
  final TextEditingController regionSearchController;
  final void Function(SalesManagerHomeScreenProvider) onResetAll;

  const _LegendSection({
    required this.routeSearchController,
    required this.regionSearchController,
    required this.onResetAll,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);

    return ListenableBuilder(
      listenable: Listenable.merge([routeSearchController, regionSearchController]),
      builder: (context, _) {
        final bool hasFilter = routeSearchController.text.isNotEmpty ||
            regionSearchController.text.isNotEmpty;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                SizedBox(width: 10),
                _LegendItem(color: green34C7, label: "Delivered"),
                SizedBox(width: 10),
                _LegendItem(color: blue32AD, label: "Pending"),
                SizedBox(width: 10),
                _LegendItem(color: redFF3B30, label: "Cancelled"),
              ],
            ),
            if (hasFilter)
              InkWell(
                onTap: () => onResetAll(provider),
                child: Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text(
                    "Reset All",
                    style: GoogleFonts.inter(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Legend indicator dot and label item.
class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 12,
          width: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

/// Extracted route list section.
class _RouteListSection extends StatelessWidget {
  final ScrollController scrollController;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;
  final bool isWeb;

  const _RouteListSection({
    required this.scrollController,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
    required this.isWeb,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<SalesManagerHomeScreenProvider, SalesManagerMainProvider>(
      builder: (context, provider, smPro, _) {
        if (provider.isGmRouteProgressLoading) {
          return Center(
            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
          );
        }

        if (provider.filteredGmRouteProgressBarsCount.isEmpty) {
          return const Center(
            child: Text(
              "No data found",
              style: TextStyle(color: Colors.black, fontSize: 15),
            ),
          );
        }

        final items = provider.filteredGmRouteProgressBarsCount;
        final bool isLoadingMore = provider.isGmRouteLoadingMore;

        return ListView.separated(
          controller: scrollController,
          itemCount: items.length + (isLoadingMore ? 1 : 0),
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index == items.length) {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(
                  child: CircularProgressIndicator(
                    color: blue008E,
                  ),
                ),
              );
            }

            final progressBarItem = items[index];

            return _RouteCardItem(
              progressBarItem: progressBarItem,
              addedById: addedById,
              addedByName: addedByName,
              addedByPhone: addedByPhone,
              addedRegion: addedRegion,
              addedRegionId: addedRegionId,
              isWeb: isWeb,
              provider: provider,
              smPro: smPro,
            );
          },
        );
      },
    );
  }
}

/// Extracted single route item card.
class _RouteCardItem extends StatelessWidget {
  final dynamic progressBarItem;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;
  final bool isWeb;
  final SalesManagerHomeScreenProvider provider;
  final SalesManagerMainProvider smPro;

  const _RouteCardItem({
    required this.progressBarItem,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
    required this.isWeb,
    required this.provider,
    required this.smPro,
  });

  void _onCardTap(BuildContext context) {
    final DateTime day = DateTime.now();
    final DateTime firstDate = DateTime(day.year, day.month, day.day);
    final DateTime endDate = firstDate.add(const Duration(
        hours: 23, seconds: 59, minutes: 59));
    final String today = DateFormat('EEEE').format(day);

    final String effectiveRegionId = progressBarItem.regionId.isNotEmpty
        ? progressBarItem.regionId
        : addedRegionId;
    final String effectiveRegionName = progressBarItem.regionName.isNotEmpty
        ? progressBarItem.regionName
        : addedRegion;

    smPro.getBuildingsAndFloorsByRoute(
        progressBarItem.routeNumber, today);
    smPro.getExecutivesForRoute(progressBarItem.routeNumber);
    smPro.salesMenForRouteSelect(progressBarItem.routeNumber);
    smPro.driverForRouteSelect(progressBarItem.routeNumber);
    smPro.fetchTodayDeliveriesCount(
        effectiveRegionId,
        progressBarItem.routeNumber,
        firstDate,
        endDate);
    smPro.getSalesmen(progressBarItem.routeNumber);
    provider.fetchServiceAgreementsForSalesMan(
      DateTime.now(),
      'salesman',
      progressBarItem.routeNumber,
    );

    callNext(
      RouteDetailsScreen(
        addedById: addedById,
        addedByName: addedByName,
        addedByPhone: addedByPhone,
        addedRegion: effectiveRegionName,
        routeNumber: progressBarItem.routeNumber,
        regionId: effectiveRegionId,
      ),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _onCardTap(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: blue008E.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                "assets/images/routeimg.png",
                scale: 4,
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 90,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    progressBarItem.routeNumber,
                    style: GoogleFonts.inter(
                      color: black1111,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (progressBarItem.regionName.isNotEmpty)
                    Text(
                      progressBarItem.regionName,
                      style: GoogleFonts.inter(
                        color: blue008E,
                        fontWeight: FontWeight.w500,
                        fontSize: 11,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Table(
                border: TableBorder.all(
                  color: Colors.grey.shade300,
                  width: 1,
                  borderRadius: BorderRadius.circular(4),
                ),
                columnWidths: const {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(1),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Pending',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 12 : 10,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Delivered',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 12 : 10,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Cancelled',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 12 : 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          progressBarItem.pendingCount.toString(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: blue32AD,
                            fontWeight: FontWeight.bold,
                            fontSize: isWeb ? 14 : 12,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          progressBarItem.deliveredCount.toString(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: green34C7,
                            fontWeight: FontWeight.bold,
                            fontSize: isWeb ? 14 : 12,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          progressBarItem.cancelledCount.toString(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: redFF3B30,
                            fontWeight: FontWeight.bold,
                            fontSize: isWeb ? 14 : 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
