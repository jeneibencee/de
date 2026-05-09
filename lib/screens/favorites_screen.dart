import 'package:flutter/material.dart';
import '../widgets/route_card.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';
import '../models/models.dart';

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
                          route: _favoriteRoutes[index],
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
final List<RouteModel> _favoriteRoutes = [
  RouteModel(
    id: 1,
    routeNumber: '2',
    description: 'Európa liget - Szeged vasútállomás',
    type: 'tram',
  ),
];
