import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../core/routes.dart';
import '../providers/dessert_provider.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/category_chips.dart';
import '../widgets/dessert_card.dart';
import '../widgets/state_views.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<DessertProvider>().clearSearch();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          const CartBadgeButton(),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search cakes, pies, tarts...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear',
                          onPressed: _clearSearch,
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
                onChanged: (value) {
                  setState(() {});
                  context.read<DessertProvider>().onSearchChanged(value);
                },
              ),
            ),
            const CategoryChips(),
            const SizedBox(height: 8),
            const Expanded(child: _CatalogBody()),
          ],
        ),
      ),
    );
  }
}

class _CatalogBody extends StatelessWidget {
  const _CatalogBody();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DessertProvider>();

    switch (provider.status) {
      case LoadStatus.initial:
      case LoadStatus.loading:
        return const LoadingView();

      case LoadStatus.error:
        return ErrorView(
          message: provider.errorMessage ?? 'Unknown error',
          onRetry: () => context.read<DessertProvider>().loadDesserts(),
        );

      case LoadStatus.success:
        final desserts = provider.visibleDesserts;
        return RefreshIndicator(
          onRefresh: () => context.read<DessertProvider>().refresh(),
          child: desserts.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 80),
                    EmptyView(
                      icon: Icons.search_off_rounded,
                      title: 'Nothing found',
                      subtitle: 'Try another name or category.',
                    ),
                  ],
                )
              : GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 230,
                    mainAxisExtent: 280,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: desserts.length,
                  itemBuilder: (context, index) =>
                      DessertCard(dessert: desserts[index]),
                ),
        );
    }
  }
}