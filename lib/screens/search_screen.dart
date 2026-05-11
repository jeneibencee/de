import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/category_chip.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';
import '../providers/route_provider.dart';
import '../widgets/route_card.dart';
import 'route_details_screen.dart';
import '../models/models.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  String _mapLabelToType(String label) {
    switch (label) {
      case 'Villamos':
        return 'tram';
      case 'Trolibusz':
        return 'trolley';
      case 'Autóbusz':
        return 'bus';
      default:
        return 'all';
    }
  }

  String _mapTypeToLabel(String type) {
    switch (type) {
      case 'tram':
        return 'Villamos';
      case 'trolley':
        return 'Trolibusz';
      case 'bus':
        return 'Autóbusz';
      default:
        return 'Összes';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredRoutesAsync = ref.watch(filteredRoutesProvider);
    final selectedFilter = ref.watch(routeFilterProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Keresés',
              subtitle: 'Böngéssz a szegedi járatok között',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
              child: Semantics(
                label: 'Járat keresése',
                textField: true,
                child: TextField(
                  onChanged: (value) => ref.read(searchStringProvider.notifier).setSearch(value),
                  decoration: InputDecoration(
                    hintText: 'Járat szám vagy név...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTokens.radiusL),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spacingM),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
              child: Row(
                children: [
                  for (final label in ['Összes', 'Villamos', 'Trolibusz', 'Autóbusz'])
                    Padding(
                      padding: const EdgeInsets.only(right: AppTokens.spacingS),
                      child: CategoryChip(
                        label: label,
                        isSelected: _mapTypeToLabel(selectedFilter) == label,
                        onSelected: () {
                          ref.read(routeFilterProvider.notifier).setFilter(_mapLabelToType(label));
                        },
                        icon: label == 'Villamos'
                            ? Icons.tram
                            : label == 'Trolibusz'
                                ? Icons.directions_bus
                                : label == 'Autóbusz'
                                    ? Icons.bus_alert
                                    : null,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spacingM),
            Expanded(
              child: filteredRoutesAsync.when(
                data: (routes) {
                  if (routes.isEmpty) {
                    return const Center(child: Text('Nincs találat.'));
                  }
                  return ListView.builder(
                    itemCount: routes.length,
                    itemBuilder: (context, index) => RouteCard(
                      route: routes[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RouteDetailsScreen(route: routes[index]),
                          ),
                        );
                      },
                    ),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(child: Text('Hiba: $err')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
