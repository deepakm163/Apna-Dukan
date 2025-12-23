import 'package:flutter/material.dart';
import '../../../core/constants/sizes.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color? color;

  const CategoryCard({
    super.key,
    required this.name,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
        },
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: AppSizes.iconSizeL,
              color: color ?? Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              name,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

