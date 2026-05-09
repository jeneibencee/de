import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/stop_item.dart';
import '../widgets/action_button.dart';
import '../widgets/favorite_button.dart';
import '../theme/design_tokens.dart';
import '../models/models.dart';
import '../providers/review_provider.dart';
import '../providers/route_provider.dart';
import '../providers/auth_provider.dart';

class RouteDetailsScreen extends ConsumerWidget {
  final RouteModel route;

  const RouteDetailsScreen({super.key, required this.route});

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
  Widget build(BuildContext context, WidgetRef ref) {
    final reviewsAsync = ref.watch(reviewsProvider(route.id));
    final authState = ref.watch(authProvider);
    final user = authState.user;
    final routeColor = _getRouteColor(route.type);

    return Scaffold(
      appBar: AppBar(
        title: Text('${route.routeNumber} járat részletei'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Vissza',
        ),
        actions: [
          FavoriteButton(
            isFavorite: false,
            onToggle: () {},
          ),
          const SizedBox(width: AppTokens.spacingS),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Cím fejléc
            Container(
              padding: const EdgeInsets.all(AppTokens.spacingM),
              color: routeColor.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Semantics(
                    label: '${route.routeNumber} járatszám',
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: routeColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        route.routeNumber,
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
                      route.description,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
            // Megálló lista
            Expanded(
              child: DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    const TabBar(
                      tabs: [
                        Tab(text: 'Megállók', icon: Icon(Icons.list)),
                        Tab(text: 'Értékelések', icon: Icon(Icons.star_outline)),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          // Stops tab
                          route.stops.isEmpty
                              ? const Center(child: Text('Nincsenek rögzített megállók.'))
                              : ListView.builder(
                                  padding: const EdgeInsets.all(AppTokens.spacingM),
                                  itemCount: route.stops.length,
                                  itemBuilder: (context, index) {
                                    return StopItem(
                                      stop: {
                                        'name': route.stops[index].name,
                                        'time': '', // Backend could serve this
                                      },
                                      routeColor: routeColor,
                                      isFirst: index == 0,
                                      isLast: index == route.stops.length - 1,
                                    );
                                  },
                                ),
                          // Reviews tab
                          reviewsAsync.when(
                            data: (reviews) => _buildReviewsList(context, ref, reviews, user),
                            loading: () => const Center(child: CircularProgressIndicator()),
                            error: (e, s) => Center(child: Text('Hiba: $e')),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Akció gomb
            if (user != null)
              Padding(
                padding: const EdgeInsets.all(AppTokens.spacingM),
                child: ActionButton(
                  label: 'Értékelés írása',
                  onPressed: () => _showAddReviewDialog(context, ref),
                  icon: Icons.comment_outlined,
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.all(AppTokens.spacingM),
                child: Text('Értékelés írásához jelentkezz be!'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsList(BuildContext context, WidgetRef ref, List<Review> reviews, User? user) {
    if (reviews.isEmpty) {
      return const Center(child: Text('Még nincs értékelés.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(AppTokens.spacingM),
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        final review = reviews[index];
        return Card(
          child: ListTile(
            title: Row(
              children: [
                for (int i = 0; i < 5; i++)
                  Icon(
                    i < review.rating ? Icons.star : Icons.star_border,
                    size: 16,
                    color: Colors.amber,
                  ),
              ],
            ),
            subtitle: Text(review.comment ?? ''),
            trailing: (user != null && (user.role == 'admin' || user.id == review.userId))
                ? PopupMenuButton<String>(
                    onSelected: (val) {
                      if (val == 'edit') {
                        _showAddReviewDialog(context, ref, existingReview: review);
                      } else if (val == 'delete') {
                        _confirmDelete(context, ref, review.id);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: 'edit', child: Text('Szerkesztés')),
                      const PopupMenuItem(value: 'delete', child: Text('Törlés')),
                    ],
                  )
                : null,
          ),
        );
      },
    );
  }

  void _showAddReviewDialog(BuildContext context, WidgetRef ref, {Review? existingReview}) {
    final formKey = GlobalKey<FormState>();
    int rating = existingReview?.rating ?? 5;
    String comment = existingReview?.comment ?? '';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existingReview == null ? 'Új értékelés' : 'Szerkesztés'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                value: rating,
                decoration: const InputDecoration(labelText: 'Értékelés'),
                items: [1, 2, 3, 4, 5]
                    .map((r) => DropdownMenuItem(value: r, child: Text('$r csillag')))
                    .toList(),
                onChanged: (val) => rating = val!,
              ),
              TextFormField(
                initialValue: comment,
                decoration: const InputDecoration(labelText: 'Vélemény'),
                onChanged: (val) => comment = val,
                validator: (val) => (val == null || val.isEmpty) ? 'Kérjük írj valamit' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Mégse')),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                final api = ref.read(apiServiceProvider);
                try {
                  if (existingReview == null) {
                    await api.createReview(routeId: route.id, rating: rating, comment: comment);
                  } else {
                    await api.updateReview(id: existingReview.id, rating: rating, comment: comment);
                  }
                  ref.invalidate(reviewsProvider(route.id));
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Hiba: $e')));
                  }
                }
              }
            },
            child: const Text('Mentés'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Törlés megerősítése'),
        content: const Text('Biztosan törölni szeretnéd ezt az értékelést?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Mégse')),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(apiServiceProvider).deleteReview(id);
                ref.invalidate(reviewsProvider(route.id));
                if (context.mounted) Navigator.pop(context);
              } catch (e) {
                if (context.mounted) Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Hiba: $e')));
              }
            },
            child: const Text('Törlés', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
