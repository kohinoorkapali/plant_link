import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const SearchBarWidget({
    super.key,
    required this.onChanged,
    });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: .circular(14),
      child: TextField(
        onChanged: onChanged,
        decoration: const InputDecoration(
          hintText: 'Search Plants',
          prefixIcon: Icon(Icons.search),
          border:InputBorder.none,
          contentPadding: .symmetric(vertical: 14),
        ),
      ),
    );
  }
}