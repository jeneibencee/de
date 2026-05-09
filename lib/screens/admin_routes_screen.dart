import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../providers/route_provider.dart';
import '../providers/auth_provider.dart';
import '../theme/design_tokens.dart';
import 'login_screen.dart';

class AdminRoutesScreen extends ConsumerWidget {
  const AdminRoutesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    if (user == null || user.role != 'admin') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final routesAsync = ref.watch(routesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Járatok kezelése'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showRouteForm(context, ref),
        child: const Icon(Icons.add),
      ),
      body: routesAsync.when(
        data: (routes) => ListView.builder(
          itemCount: routes.length,
          itemBuilder: (context, index) {
            final route = routes[index];
            return ListTile(
              leading: CircleAvatar(child: Text(route.routeNumber)),
              title: Text(route.description),
              subtitle: Text(route.type),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _confirmDelete(context, ref, route),
                  ),
                ],
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Hiba: $e')),
      ),
    );
  }

  void _showRouteForm(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    String number = '';
    String desc = '';
    String type = 'bus';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Új járat hozzáadása'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Járatszám (pl. 2, 72A)'),
                onChanged: (val) => number = val,
                validator: (val) => (val == null || val.isEmpty) ? 'Kötelező' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Leírás'),
                onChanged: (val) => desc = val,
                validator: (val) => (val == null || val.isEmpty) ? 'Kötelező' : null,
              ),
              DropdownButtonFormField<String>(
                value: type,
                items: const [
                  DropdownMenuItem(value: 'tram', child: Text('Villamos')),
                  DropdownMenuItem(value: 'trolley', child: Text('Trolibusz')),
                  DropdownMenuItem(value: 'bus', child: Text('Autóbusz')),
                ],
                onChanged: (val) => type = val!,
                decoration: const InputDecoration(labelText: 'Típus'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Mégse')),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                try {
                  await ref.read(apiServiceProvider).createRoute(
                        routeNumber: number,
                        description: desc,
                        type: type,
                      );
                  ref.invalidate(routesProvider);
                  if (context.mounted) Navigator.pop(context);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Járat sikeresen létrehozva!')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Hiba: $e')));
                  }
                }
              }
            },
            child: const Text('Létrehozás'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, RouteModel route) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Törlés megerősítése'),
        content: Text('Biztosan törölni szeretnéd a(z) ${route.routeNumber} járatot?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Mégse')),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(apiServiceProvider).deleteRoute(route.id);
                ref.invalidate(routesProvider);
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
