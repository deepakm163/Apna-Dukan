import 'package:flutter/material.dart';
import 'mobile_layout.dart';
import 'desktop_layout.dart';
import '../core/constants/sizes.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileChild;
  final Widget desktopChild;

  const ResponsiveLayout({
    super.key,
    required this.mobileChild,
    required this.desktopChild,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < AppSizes.mobileBreakpoint) {
          return MobileLayout(child: mobileChild);
        } else {
          return DesktopLayout(child: desktopChild);
        }
      },
    );
  }
}

