import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../../core/widgets/water_background.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../dealer/presentation/widgets/dealer_dashboard.dart';
import '../../../notifications/presentation/bloc/notifications_cubit.dart';
import '../../domain/entities/product.dart';
import '../bloc/catalog_bloc.dart';
import '../widgets/product_card.dart';
import '../widgets/product_grid.dart';

const _categoryIcons = {
  ProductCategory.purifier: Icons.water_drop_outlined,
  ProductCategory.dispenser: Icons.local_drink_outlined,
  ProductCategory.pump: Icons.settings_input_component_outlined,
  ProductCategory.filter: Icons.filter_alt_outlined,
  ProductCategory.spare: Icons.build_outlined,
};

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openShop(BuildContext context, ProductCategory? category) {
    context.read<CatalogBloc>().add(CatalogCategoryChanged(category));
    context.go('/shop');
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select<AuthBloc, String>((b) => b.state.user?.name.split(' ').first ?? '');
    final dealer = context.select<AuthBloc, bool>((b) => b.state.isDealer);
    final unread = context.select<NotificationsCubit, int>((c) => c.state.where((n) => !n.read).length);
    final catalog = context.watch<CatalogBloc>().state;
    final featured = catalog.all.where((p) => p.isFeatured).toList();
    final popular = [...catalog.all]..sort((a, b) => b.reviews.compareTo(a.reviews));

    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, $user'),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ContentBox(
        maxWidth: 1100,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: dealer ? const DealerDashboard() : const _Banner()),
            SliverToBoxAdapter(
              child: SectionHeader('Categories', action: 'See all', onAction: () => _openShop(context, null)),
            ),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    for (final c in ProductCategory.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => _openShop(context, c),
                          child: Column(
                            children: [
                              CircleAvatar(radius: 32, child: Icon(_categoryIcons[c], size: 28)),
                              const SizedBox(height: 6),
                              Text(c.label),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (featured.isNotEmpty) ...[
              const SliverToBoxAdapter(child: SectionHeader('Featured')),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 180 + ProductCard.textHeight(context),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: featured.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (_, i) =>
                        SizedBox(width: 180, child: ProductCard(featured[i], source: 'featured')),
                  ),
                ),
              ),
            ],
            const SliverToBoxAdapter(child: SectionHeader('Popular now')),
            ProductSliverGrid(products: popular.take(10).toList(), source: 'home', loading: catalog.loading),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: WaterBackground(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Service at your doorstep',
                style: TextStyle(
                  fontFamily: 'Cormorant',
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const Text('Filter change, repair and installation', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 14),
              FilledButton.tonal(
                onPressed: () => context.push('/book-service'),
                child: const Text('Book service'),
              ),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    ),
  );
}
