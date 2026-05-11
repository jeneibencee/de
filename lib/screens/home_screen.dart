import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'route_details_screen.dart';
import '../widgets/route_card.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';
import '../providers/route_provider.dart';
import '../models/models.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routesAsyncValue = ref.watch(routesProvider);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => ref.refresh(routesProvider),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: AppSectionHeader(
                  title: 'SzeMenet',
                  subtitle: 'Szegedi közösségi közlekedés',
                  showDivider: true,
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(AppTokens.spacingM, AppTokens.spacingM, AppTokens.spacingM, 0),
                  child: Text(
                    'Legutóbbi járatok',
                    style: TextStyle(
                      fontSize: AppTokens.fontTitle,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              routesAsyncValue.when(
                data: (routes) {
                  if (routes.isEmpty) {
                    return const SliverFillRemaining(
                      child: Center(child: Text('Nincsenek elérhető járatok.')),
                    );
                  }
                  return _buildRouteSliverList(context, routes);
                },
                loading: () => const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (err, stack) => SliverFillRemaining(
                  child: Center(child: Text('Hiba történt: $err')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRouteSliverList(BuildContext context, List<RouteModel> routes) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingS),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final bool isWideScreen = constraints.crossAxisExtent > 600;

          if (isWideScreen) {
            return SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => RouteCard(
                  route: routes[index],
                  onTap: () => _navigateToDetails(context, routes[index]),
                ),
                childCount: routes.length,
              ),
            );
          } else {
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => RouteCard(
                  route: routes[index],
                  onTap: () => _navigateToDetails(context, routes[index]),
                ),
                childCount: routes.length,
              ),
            );
          }
        },
      ),
    );
  }

  void _navigateToDetails(BuildContext context, RouteModel route) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RouteDetailsScreen(route: route),
      ),
    );
  }
}
