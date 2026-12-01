import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Butonul mic de filtrare (categorie); cel selectat e verde.
class FilterChipBox extends StatelessWidget {
  final String label;
  final bool selected;

  const FilterChipBox({
    super.key,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: selected ? C.primary : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: selected ? null : Border.all(color: C.g100),
      ),
      child: Text(
        label,
        style: t(14, FontWeight.w500, selected ? Colors.white : C.g400),
      ),
    );
  }
}
