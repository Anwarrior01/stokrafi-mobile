import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import '../domain/models.dart';
import '../theme/app_theme.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final Future<dynamic> _future;

  @override
  void initState() {
    super.initState();
    _future = context.read<AppState>().api.get('/products');
  }

  List<Product> _parse(dynamic body) {
    if (body is Map && body['items'] is List) {
      return [for (final item in body['items']) Product.fromJson(item)];
    }
    if (body is List) {
      return [for (final item in body) Product.fromJson(item)];
    }
    return const [];
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return FutureBuilder(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(snap.error.toString(),
                  style: TextStyle(color: AppColors.danger)),
            ),
          );
        }
        final products = _parse(snap.data);
        if (products.isEmpty) {
          return Center(child: Text(t.text('noData')));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final p = products[i];
            final low = p.lowStock ||
                (p.lowStockThreshold != null &&
                    p.quantity <= p.lowStockThreshold!);
            return Card(
              child: ListTile(
                title: Text(p.name),
                subtitle: p.unit != null ? Text(p.unit!) : null,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${p.quantity} ${p.unit ?? ''}'),
                    if (low)
                      const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(Icons.warning_amber_rounded,
                            color: AppColors.amber, size: 18),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
