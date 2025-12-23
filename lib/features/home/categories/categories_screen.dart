import 'package:flutter/material.dart';
import '../../../core/constants/sizes.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../widgets/search_bar_widget.dart';
import 'categories_controller.dart';
import 'widgets/category_list_card.dart';
import 'widgets/recently_viewed_section.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late CategoriesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CategoriesController();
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
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Row(
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Home',
                style: TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Categories',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
            },
          ),
        ],
      ),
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
                    const Padding(
                      padding: EdgeInsets.all(AppSizes.paddingM),
                      child: SearchBarWidget(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingM,
                      ),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.2,
                          crossAxisSpacing: AppSizes.paddingM,
                          mainAxisSpacing: AppSizes.paddingM,
                        ),
                        itemCount: _controller.allCategories.length,
                        itemBuilder: (context, index) {
                          final category = _controller.allCategories[index];
                          return CategoryListCard(
                            name: category['name'] as String,
                            icon: category['icon'] as IconData,
                            color: category['color'] as Color,
                            itemCount: category['itemCount'] as int,
                            imageUrl: category['image'] as String?,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSizes.paddingXL),
                    RecentlyViewedSection(
                      products: _controller.recentlyViewed,
                    ),
                    const SizedBox(height: AppSizes.paddingL),
                  ],
                ),
              ),
            ),
    );
  }
}

