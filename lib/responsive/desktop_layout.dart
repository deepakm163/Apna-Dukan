import 'package:flutter/material.dart';
import '../core/constants/sizes.dart';

class DesktopLayout extends StatelessWidget {
  final Widget child;

  const DesktopLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          child: child,
        ),
      ),
    );
  }
}

