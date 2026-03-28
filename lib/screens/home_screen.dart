import 'package:flutter/material.dart';
import 'route_details_screen.dart';
import '../widgets/route_card.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'SzeMenet',
              subtitle: 'Szegedi közösségi közlekedés',
              showDivider: true,
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(AppTokens.spacingM, AppTokens.spacingM, AppTokens.spacingM, 0),
              child: Text(
                'Kedvenc járatok',
                style: TextStyle(
                  fontSize: AppTokens.fontTitle,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: _buildRouteList(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteList(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWideScreen = constraints.maxWidth > 600;

        if (isWideScreen) {
          return GridView.builder(
            padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingS),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.8,
            ),
            itemCount: _mockRoutes.length,
            itemBuilder: (context, index) {
              return RouteCard(
                routeData: _mockRoutes[index],
                onTap: () => _navigateToDetails(context, _mockRoutes[index]),
              );
            },
          );
        } else {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingS),
            itemCount: _mockRoutes.length,
            itemBuilder: (context, index) {
              return RouteCard(
                routeData: _mockRoutes[index],
                onTap: () => _navigateToDetails(context, _mockRoutes[index]),
              );
            },
          );
        }
      },
    );
  }

  void _navigateToDetails(BuildContext context, Map<String, dynamic> routeData) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RouteDetailsScreen(routeData: routeData),
      ),
    );
  }
}

final List<Map<String, dynamic>> _mockRoutes = [
  {
    'id': 'r1',
    'number': '2',
    'name': 'Európa liget - Szeged vasútállomás',
    'type': 'tram',
    'color': Colors.yellow.shade700,
    'nextDeparture': '2 perc',
    'isFavorite': true,
  },
  {
    'id': 'r2',
    'number': '19',
    'name': 'Tarján - Makkosház',
    'type': 'trolley',
    'color': Colors.green.shade600,
    'nextDeparture': '5 perc',
    'isFavorite': false,
  },
  {
    'id': 'r3',
    'number': '72A',
    'name': 'Mars tér - Erdélyi tér',
    'type': 'bus',
    'color': Colors.blue.shade600,
    'nextDeparture': '8 perc',
    'isFavorite': false,
  },
];
