import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/catalog_usecases.dart';
import '../bloc/catalog_bloc.dart';
import '../widgets/product_grid.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  late final _search = TextEditingController(text: context.read<CatalogBloc>().state.query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CatalogBloc>().state;
    final bloc = context.read<CatalogBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        actions: [
          PopupMenuButton<ProductSort>(
            tooltip: 'Sort',
            icon: const Icon(Icons.swap_vert),
            initialValue: state.sort,
            onSelected: (s) => bloc.add(CatalogSortChanged(s)),
            itemBuilder: (_) => [
              for (final s in ProductSort.values) PopupMenuItem(value: s, child: Text(s.label)),
            ],
          ),
        ],
      ),
      body: ContentBox(
        maxWidth: 1100,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                controller: _search,
                onChanged: (v) => bloc.add(CatalogQueryChanged(v)),
                decoration: InputDecoration(
                  hintText: 'Search purifiers, pumps, filters...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _search.clear();
                            bloc.add(const CatalogQueryChanged(''));
                          },
                        ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  for (final c in <ProductCategory?>[null, ...ProductCategory.values])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c?.label ?? 'All'),
                        selected: state.category == c,
                        onSelected: (_) => bloc.add(CatalogCategoryChanged(c)),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: !state.loading && state.visible.isEmpty
                  ? const EmptyState(
                      icon: Icons.search_off,
                      title: 'No products found',
                      message: 'Try another name or category.',
                    )
                  : CustomScrollView(
                      slivers: [
                        ProductSliverGrid(products: state.visible, source: 'shop', loading: state.loading),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
