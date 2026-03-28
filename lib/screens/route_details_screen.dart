import 'package:flutter/material.dart';
import '../widgets/stop_item.dart';
import '../widgets/action_button.dart';
import '../widgets/favorite_button.dart';
import '../theme/design_tokens.dart';

class RouteDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> routeData;

  const RouteDetailsScreen({super.key, required this.routeData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${routeData['number']} járat részletei'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Vissza',
        ),
        actions: [
          FavoriteButton(
            isFavorite: routeData['isFavorite'] ?? false,
            onToggle: () {},
          ),
          const SizedBox(width: AppTokens.spacingS),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Cím fejléc (Flex layout)
            Container(
              padding: const EdgeInsets.all(AppTokens.spacingM),
              color: (routeData['color'] as Color).withValues(alpha: 0.1),
              child: Row(
                children: [
                  Semantics(
                    label: '${routeData['number']} járatszám',
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: routeData['color'] as Color,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        routeData['number'] as String,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spacingM),
                  Expanded(
                    child: Text(
                      routeData['name'] as String,
                      style: Theme.of(context).textTheme.titleLarge,
                      textScaler: MediaQuery.textScalerOf(context),
                    ),
                  ),
                ],
              ),
            ),
            // Megálló lista
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
                itemCount: _mockStops.length,
                itemBuilder: (context, index) {
                  return StopItem(
                    stop: _mockStops[index],
                    routeColor: routeData['color'] as Color,
                    isFirst: index == 0,
                    isLast: index == _mockStops.length - 1,
                  );
                },
              ),
            ),
            // Akció gomb (44x44 minimum touch target és design tokenek)
            Padding(
              padding: const EdgeInsets.all(AppTokens.spacingM),
              child: ActionButton(
                label: 'Értékelés írása',
                onPressed: () {},
                icon: Icons.comment_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final List<Map<String, dynamic>> _mockStops = [
  {'time': '08:00', 'name': 'Európa liget'},
  {'time': '08:02', 'name': 'Vértó'},
  {'time': '08:05', 'name': 'Körtöltés utca'},
  {'time': '08:07', 'name': 'Szatymazi utca'},
  {'time': '08:12', 'name': 'Anna-kút'},
  {'time': '08:15', 'name': 'Széchenyi tér'},
  {'time': '08:18', 'name': 'Aradi Vértanúk tere'},
  {'time': '08:22', 'name': 'Szeged vasútállomás'},
];
