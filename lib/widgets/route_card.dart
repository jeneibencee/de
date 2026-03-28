import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';
import 'favorite_button.dart';

class RouteCard extends StatelessWidget {
  final Map<String, dynamic> routeData;
  final VoidCallback onTap;

  const RouteCard({
    super.key,
    required this.routeData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${routeData['number']} járat: ${routeData['name']}',
      button: true,
      hint: 'Érintse meg a részletekért',
      child: Card(
        margin: const EdgeInsets.symmetric(
          vertical: AppTokens.spacingS,
          horizontal: AppTokens.spacingM,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTokens.radiusXL),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spacingM),
            child: Row(
              children: [
                // Járatszám container
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: routeData['color'] as Color,
                    borderRadius: BorderRadius.circular(AppTokens.radiusL),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    routeData['number'] as String,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const SizedBox(width: AppTokens.spacingM),
                // Vonal leírása
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        routeData['name'] as String,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppTokens.spacingXS),
                      Text(
                        'Következő: ${routeData['nextDeparture']}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppTokens.spacingS),
                FavoriteButton(
                  isFavorite: routeData['isFavorite'] ?? false,
                  onToggle: () {
                    // Kedvenc állapot kezelése
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
