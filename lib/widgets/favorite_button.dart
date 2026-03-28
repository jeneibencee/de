import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onToggle;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: isFavorite ? 'Eltávolítás a kedvencek közül' : 'Hozzáadás a kedvencekhez',
      button: true,
      toggled: isFavorite,
      child: IconButton(
        icon: Icon(
          isFavorite ? Icons.star : Icons.star_border,
          color: isFavorite ? AppTokens.accentColor : null,
        ),
        onPressed: onToggle,
        constraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        tooltip: isFavorite ? 'Eltávolítás a kedvencek közül' : 'Hozzáadás a kedvencekhez',
      ),
    );
  }
}
