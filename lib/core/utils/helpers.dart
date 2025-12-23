class Helpers {
  Helpers._();

  static String formatPrice(double price) {
    return '₹${price.toStringAsFixed(2)}';
  }

  static bool isMobile(double width) {
    return width < 600;
  }

  static bool isTablet(double width) {
    return width >= 600 && width < 900;
  }

  static bool isDesktop(double width) {
    return width >= 900;
  }
}

