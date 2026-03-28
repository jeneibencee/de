import 'package:flutter/material.dart';
import '../widgets/route_card.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Kedvencek',
              subtitle: 'A leggyakrabban használt járataid',
            ),
            Expanded(
              child: _favoriteRoutes.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star_border, size: 64, color: Colors.grey.shade400),
                          const SizedBox(height: AppTokens.spacingM),
                          Text(
                            'Még nincsenek kedvenc járataid',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: Colors.grey.shade600,
                                ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _favoriteRoutes.length,
                      itemBuilder: (context, index) {
                        return RouteCard(
                          routeData: _favoriteRoutes[index],
                          onTap: () {
                            // Navigáció a részletekre
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// Mock kedvencek
final List<Map<String, dynamic>> _favoriteRoutes = [
  {
    'id': 'r1',
    'number': '2',
    'name': 'Európa liget - Szeged vasútállomás',
    'type': 'tram',
    'color': Colors.yellow.shade700,
    'nextDeparture': '2 perc',
    'isFavorite': true,
  },
];
