import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isPrimary;
  final bool isLoading;

  const ActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = isPrimary
        ? ElevatedButton.styleFrom(
            backgroundColor: AppTokens.primaryBlue,
            foregroundColor: Colors.white,
          )
        : OutlinedButton.styleFrom(
            foregroundColor: AppTokens.primaryBlue,
            side: const BorderSide(color: AppTokens.primaryBlue),
          );

    return Semantics(
      label: label,
      button: true,
      enabled: !isLoading,
      child: SizedBox(
        height: 56, // Biztosított 44x44-nél nagyobb touch target
        child: isPrimary
            ? ElevatedButton.icon(
                onPressed: isLoading ? null : onPressed,
                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : (icon != null ? Icon(icon) : const SizedBox.shrink()),
                label: Text(
                  label,
                  style: const TextStyle(fontSize: AppTokens.fontBodyLarge, fontWeight: FontWeight.bold),
                ),
                style: style,
              )
            : OutlinedButton.icon(
                onPressed: isLoading ? null : onPressed,
                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : (icon != null ? Icon(icon) : const SizedBox.shrink()),
                label: Text(
                  label,
                  style: const TextStyle(fontSize: AppTokens.fontBodyLarge, fontWeight: FontWeight.bold),
                ),
                style: style,
              ),
      ),
    );
  }
}
