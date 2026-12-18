import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../models/dessert.dart';
import '../providers/cart_provider.dart';
import '../providers/dessert_provider.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/dessert_image.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/state_views.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.dessertId});

  final int dessertId;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<DessertProvider>();
    final dessert = catalog.findById(dessertId);

    if (dessert == null) {
      final isLoading = catalog.status == LoadStatus.loading ||
          catalog.status == LoadStatus.initial;
      return Scaffold(
        appBar: AppBar(),
        body: isLoading
            ? const LoadingView(message: 'Loading dessert...')
            : catalog.status == LoadStatus.error
                ? ErrorView(
                    message: catalog.errorMessage ?? 'Unknown error',
                    onRetry: () => context.read<DessertProvider>().loadDesserts(),
                  )
                : const EmptyView(
                    icon: Icons.cake_outlined,
                    title: 'Dessert not found',
                    subtitle: 'It may have been removed from the menu.',
                  ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(dessert.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: const [CartBadgeButton()],
      ),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 700) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _HeroPhoto(dessert: dessert, aspectRatio: 1)),
                  Expanded(
                    child: SingleChildScrollView(child: _DessertInfo(dessert: dessert)),
                  ),
                ],
              );
            }
            return ListView(
              children: [
                _HeroPhoto(dessert: dessert, aspectRatio: 4 / 3),
                _DessertInfo(dessert: dessert),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: _AddToCartBar(dessert: dessert),
    );
  }
}

class _HeroPhoto extends StatelessWidget {
  const _HeroPhoto({required this.dessert, required this.aspectRatio});

  final Dessert dessert;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Hero(
        tag: 'dessert-image-${dessert.id}',
        child: DessertImage(url: dessert.imageUrl),
      ),
    );
  }
}

class _DessertInfo extends StatelessWidget {
  const _DessertInfo({required this.dessert});

  final Dessert dessert;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dessert.name, style: textTheme.headlineSmall),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.category_outlined, size: 18),
                label: Text(dessert.category),
              ),
              Chip(
                avatar: const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
                label: Text(dessert.rating.toStringAsFixed(1)),
              ),
              if (dessert.weight > 0)
                Chip(
                  avatar: const Icon(Icons.scale_outlined, size: 18),
                  label: Text('${dessert.weight} g'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text('About', style: textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(dessert.description, style: textTheme.bodyLarge),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _AddToCartBar extends StatelessWidget {
  const _AddToCartBar({required this.dessert});

  final Dessert dessert;

  @override
  Widget build(BuildContext context) {
    final quantity = context.watch<CartProvider>().quantityOf(dessert.id);
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                formatPrice(dessert.price),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            if (quantity == 0)
              FilledButton.icon(
                onPressed: () => context.read<CartProvider>().add(dessert),
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: const Text('Add to cart'),
              )
            else
              QuantitySelector(
                quantity: quantity,
                onAdd: () => context.read<CartProvider>().add(dessert),
                onRemove: () => context.read<CartProvider>().removeOne(dessert.id),
              ),
          ],
        ),
      ),
    );
  }
}