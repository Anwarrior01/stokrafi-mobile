import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import 'dashboard_screen.dart';
import 'products_screen.dart';
import 'stock_screen.dart';
import 'settings_screen.dart';

class AppNav extends StatefulWidget {
  const AppNav({super.key});

  @override
  State<AppNav> createState() => _AppNavState();
}

class _AppNavState extends State<AppNav> {
  int _index = 0;

  final _pages = const [
    DashboardScreen(),
    ProductsScreen(),
    StockScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    final items = [
      NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: t.text('dashboard')),
      NavigationDestination(icon: Icon(Icons.inventory_2_outlined), label: t.text('products')),
      NavigationDestination(icon: Icon(Icons.warehouse_outlined), label: t.text('stock')),
      NavigationDestination(icon: Icon(Icons.settings_outlined), label: t.text('settings')),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(t.text('appTitle')),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: t.text('logout'),
            onPressed: () => state.logout(),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: items,
      ),
    );
  }
}
