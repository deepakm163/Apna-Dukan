import 'package:flutter/material.dart';
import '../../core/constants/sizes.dart';
import '../../core/routes/app_router.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/loading_widget.dart';
import 'home_controller.dart';
import 'widgets/category_card.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/summer_sale_banner.dart';
import 'widgets/flash_sale_section.dart';
import 'widgets/just_for_you_product_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _controller.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _controller.isLoading
          ? const LoadingWidget()
          : RefreshIndicator(
              onRefresh: () async {
                _controller.refresh();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const DashboardHeader(),
                    const SizedBox(height: AppSizes.paddingM),
                    const SearchBarWidget(),
                    const SizedBox(height: AppSizes.paddingL),
                    const SummerSaleBanner(),
                    const SizedBox(height: AppSizes.paddingL),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingM,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Categories',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: AppSizes.paddingM),
                          SizedBox(
                            height: 100,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _controller.categories.length,
                              itemBuilder: (context, index) {
                                final category = _controller.categories[index];
                                return SizedBox(
                                  width: 90,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      right: AppSizes.paddingM,
                                    ),
                                    child: CategoryCard(
                                      name: category['name'] as String,
                                      icon: category['icon'] as IconData,
                                      color: category['color'] as Color?,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSizes.paddingL),
                    FlashSaleSection(
                      flashSaleProducts: _controller.flashSaleProducts,
                    ),
                    const SizedBox(height: AppSizes.paddingL),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingM,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Just for You',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: AppSizes.paddingM),
                          _buildJustForYouGrid(),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSizes.paddingL),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.of(context).pushNamed(AppRouter.categories);
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }

  Widget _buildJustForYouGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = Helpers.isMobile(constraints.maxWidth);
        final crossAxisCount = isMobile ? 2 : 4;
        final childAspectRatio = isMobile ? 0.65 : 0.7;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: AppSizes.paddingM,
            mainAxisSpacing: AppSizes.paddingM,
          ),
          itemCount: _controller.justForYouProducts.length,
          itemBuilder: (context, index) {
            final product = _controller.justForYouProducts[index];
            return JustForYouProductCard(product: product);
          },
        );
      },
    );
  }
}

