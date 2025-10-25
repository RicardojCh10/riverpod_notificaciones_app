import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider.dart';
import '../../theme/providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  static const destinos = [
    {'nombre': 'Cancún', 'tipo': 'Playa'},
    {'nombre': 'Tulum', 'tipo': 'Zona arqueológica'},
    {'nombre': 'Bacalar', 'tipo': 'Laguna'},
    {'nombre': 'Isla Mujeres', 'tipo': 'Isla'},
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badge = ref.watch(badgeCountProvider);
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Destinos ($badge)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () async {
              final notificationService = await ref.read(notificationServiceProvider.future);
              await notificationService.showLocal(
                title: 'Novedad turística',
                body: 'Nueva promo en Quintana Roo 🌴',
                payload: '/promo',
              );
              ref.read(badgeCountProvider.notifier).state++;
            },
          ),
          IconButton(
            icon: Icon(themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode),
            onPressed: () {
              ref.read(themeProvider.notifier).state = themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
            },
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: destinos.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (_, i) {
          final d = destinos[i];
          return ListTile(
            leading: const Icon(Icons.place, color: Colors.teal),
            title: Text(d['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(d['tipo']!),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final notificationService = await ref.read(notificationServiceProvider.future);
              await notificationService.showLocal(
                title: 'Explora ${d['nombre']}',
                body: 'Descubre ${d['nombre']} (${d['tipo']})',
                payload: '/destino/${d['nombre']}',
              );
              ref.read(badgeCountProvider.notifier).state++;
            },
          );
        },
      ),
    );
  }
}