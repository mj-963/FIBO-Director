import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A multi-select chip widget for selecting multiple options
class MultiSelectChips extends StatelessWidget {
  final List<String> options;
  final List<String> selectedValues;
  final ValueChanged<List<String>> onChanged;
  final String label;

  const MultiSelectChips({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onChanged,
    required this.label,
  });

  void _toggleSelection(String value) {
    final newSelection = List<String>.from(selectedValues);
    if (newSelection.contains(value)) {
      newSelection.remove(value);
    } else {
      newSelection.add(value);
    }
    onChanged(newSelection);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            color: Colors.white24,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selectedValues.contains(option);
            return FilterChip(
              label: Text(
                option,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: isSelected ? Colors.black : Colors.white,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (_) => _toggleSelection(option),
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              selectedColor: Colors.cyanAccent,
              checkmarkColor: Colors.black,
              side: BorderSide(
                color: isSelected
                    ? Colors.cyanAccent
                    : Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            );
          }).toList(),
        ),
      ],
    );
  }
}
