import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';

class StopItem extends StatelessWidget {
  final Map<String, dynamic> stop;
  final Color routeColor;
  final bool isFirst;
  final bool isLast;

  const StopItem({
    super.key,
    required this.stop,
    required this.routeColor,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingS),
      child: Semantics(
        label: '${stop['time']} érkezési idő, ${stop['name']} megálló',
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 50,
              child: Text(
                stop['time'] as String,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTokens.primaryBlue,
                    ),
              ),
            ),
            Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: routeColor, width: 4),
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 4,
                    height: 30, // Megálló közötti vonal
                    color: routeColor.withValues(alpha: 0.5),
                  ),
              ],
            ),
            const SizedBox(width: AppTokens.spacingM),
            Expanded(
              child: Text(
                stop['name'] as String,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            // Info gomb
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.info_outline, size: 20),
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              tooltip: '${stop['name']} megálló részletei',
            ),
          ],
        ),
      ),
    );
  }
}
