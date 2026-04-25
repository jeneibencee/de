import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../providers/route_provider.dart';

final reviewsProvider = FutureProvider.family<List<Review>, int>((ref, routeId) async {
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getReviews(routeId);
});
