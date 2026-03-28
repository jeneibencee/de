import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;
  final IconData? icon;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppTokens.spacingS),
      child: Semantics(
        label: '$label kategória szűrő',
        selected: isSelected,
        button: true,
        child: ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: isSelected ? Colors.white : null),
                const SizedBox(width: AppTokens.spacingXS),
              ],
              Text(label),
            ],
          ),
          selected: isSelected,
          onSelected: (_) => onSelected(),
          selectedColor: AppTokens.primaryBlue,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : null,
            fontWeight: isSelected ? FontWeight.bold : null,
          ),
          showCheckmark: false,
        ),
      ),
    );
  }
}
