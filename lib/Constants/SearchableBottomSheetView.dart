// widgets/searchable_bottom_sheet.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchableBottomSheet<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) displayString;
  final ValueChanged<T> onSelected;
  final String? title;

  const SearchableBottomSheet({
    required this.items,
    required this.displayString,
    required this.onSelected,
    this.title,
  });

  static Future<void> show<T>({
    required BuildContext context,
    required List<T> items,
    required String Function(T) displayString,
    required ValueChanged<T> onSelected,
    String? title,
  }) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) => SizedBox(
          height: MediaQuery.of(context).size.height * .5,
          child: SearchableBottomSheet<T>(
            items: items,
            displayString: displayString,
            onSelected: onSelected,
            title: title,
          ),
        ),
      );

  @override
  State<SearchableBottomSheet<T>> createState() =>
      _SearchableBottomSheetState<T>();
}

class _SearchableBottomSheetState<T> extends State<SearchableBottomSheet<T>> {
  late List<T> _filtered;
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filtered = List.from(widget.items);
  }

  void _filter(String q) {
    setState(() {
      _filtered = widget.items
          .where((e) =>
          widget.displayString(e).toLowerCase().contains(q.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              widget.title!,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Search…',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: _filter,
          ),
        ),
        Expanded(
          child: Scrollbar(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _filtered.length,
              itemBuilder: (_, i) {
                final item = _filtered[i];
                return ListTile(
                  title: Text(
                    widget.displayString(item),
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onSelected(item);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}