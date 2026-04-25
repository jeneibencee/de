import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';
import '../models/models.dart';
import 'favorite_button.dart';

class RouteCard extends StatelessWidget {
  final RouteModel route;
  final VoidCallback onTap;

  const RouteCard({
    super.key,
    required this.route,
    required this.onTap,
  });

  Color _getRouteColor(String type) {
    switch (type.toLowerCase()) {
      case 'tram':
        return Colors.yellow.shade700;
      case 'trolley':
        return Colors.green.shade600;
      case 'bus':
        return Colors.blue.shade600;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${route.routeNumber} járat: ${route.description}',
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
                    color: _getRouteColor(route.type),
                    borderRadius: BorderRadius.circular(AppTokens.radiusL),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    route.routeNumber,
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
                        route.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppTokens.spacingXS),
                      Text(
                        route.type.toUpperCase(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppTokens.spacingS),
                FavoriteButton(
                  isFavorite: false, // Will be implemented with a real favorite state later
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
