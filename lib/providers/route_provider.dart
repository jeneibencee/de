import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final routesProvider = FutureProvider<List<RouteModel>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getRoutes();
});

class RouteFilterNotifier extends StateNotifier<String> {
  RouteFilterNotifier() : super('all'); // 'all', 'tram', 'trolley', 'bus'
  
  void setFilter(String filter) {
    state = filter;
  }
}

final routeFilterProvider = StateNotifierProvider<RouteFilterNotifier, String>((ref) {
  return RouteFilterNotifier();
});

final searchStringProvider = StateProvider<String>((ref) => '');

final filteredRoutesProvider = Provider<AsyncValue<List<RouteModel>>>((ref) {
  final routesState = ref.watch(routesProvider);
  final filter = ref.watch(routeFilterProvider);
  final search = ref.watch(searchStringProvider).toLowerCase();

  return routesState.whenData((routes) {
    return routes.where((route) {
      final matchesFilter = filter == 'all' || route.type == filter;
      final matchesSearch = search.isEmpty || 
          route.routeNumber.toLowerCase().contains(search) ||
          route.description.toLowerCase().contains(search);
      return matchesFilter && matchesSearch;
    }).toList();
  });
});
