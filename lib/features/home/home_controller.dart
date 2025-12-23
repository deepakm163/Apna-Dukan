import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _banners = [];
  List<Map<String, dynamic>> _categories = [];
  List<Map<String, dynamic>> _featuredProducts = [];
  List<Map<String, dynamic>> _flashSaleProducts = [];
  List<Map<String, dynamic>> _justForYouProducts = [];

  final String _userName = 'Biswa Mandal';
  final int _notificationCount = 1;
  final int _cartItemCount = 3;

  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get banners => _banners;
  List<Map<String, dynamic>> get categories => _categories;
  List<Map<String, dynamic>> get featuredProducts => _featuredProducts;
  List<Map<String, dynamic>> get flashSaleProducts => _flashSaleProducts;
  List<Map<String, dynamic>> get justForYouProducts => _justForYouProducts;
  String get userName => _userName;
  int get notificationCount => _notificationCount;
  int get cartItemCount => _cartItemCount;

  HomeController() {
    _initializeData();
  }

  void _initializeData() {
    _isLoading = true;
    notifyListeners();

    _loadBanners();
    _loadCategories();
    _loadFeaturedProducts();
    _loadFlashSaleProducts();
    _loadJustForYouProducts();

    _isLoading = false;
    notifyListeners();
  }

  void _loadBanners() {
    _banners = [
      {
        'id': '1',
        'image': 'https://picsum.photos/800/300?random=1',
        'title': 'Special Offer',
      },
      {
        'id': '2',
        'image': 'https://picsum.photos/800/300?random=2',
        'title': 'New Arrivals',
      },
      {
        'id': '3',
        'image': 'https://picsum.photos/800/300?random=3',
        'title': 'Sale Up to 50%',
      },
    ];
  }

  void _loadCategories() {
    _categories = [
      {
        'id': '1',
        'name': 'Fashion',
        'icon': Icons.checkroom,
        'color': Colors.red,
      },
      {
        'id': '2',
        'name': 'Tech',
        'icon': Icons.laptop,
        'color': Colors.purple,
      },
      {
        'id': '3',
        'name': 'Home',
        'icon': Icons.home,
        'color': Colors.green,
      },
      {
        'id': '4',
        'name': 'Beauty',
        'icon': Icons.face,
        'color': Colors.pink,
      },
      {
        'id': '5',
        'name': 'Sports',
        'icon': Icons.sports_soccer,
        'color': Colors.orange,
      },
      {
        'id': '6',
        'name': 'Books',
        'icon': Icons.book,
        'color': Colors.blue,
      },
    ];
  }

  void _loadFlashSaleProducts() {
    _flashSaleProducts = [
      {
        'id': '1',
        'name': 'Headphones',
        'originalPrice': 215.0,
        'discountedPrice': 129.0,
        'discount': 40,
        'image': 'https://picsum.photos/200/200?random=20',
        'soldPercentage': 60,
      },
      {
        'id': '2',
        'name': 'Smartwatch',
        'originalPrice': 199.99,
        'discountedPrice': 149.99,
        'discount': 25,
        'image': 'https://picsum.photos/200/200?random=21',
        'soldPercentage': 85,
      },
      {
        'id': '3',
        'name': 'Sneakers',
        'originalPrice': 119.0,
        'discountedPrice': 59.50,
        'discount': 50,
        'image': 'https://picsum.photos/200/200?random=22',
        'soldPercentage': 40,
      },
    ];
  }

  void _loadJustForYouProducts() {
    _justForYouProducts = [
      {
        'id': '1',
        'brand': 'HERSCHEL',
        'name': 'Classic Minimalist Everyday Backpack',
        'price': 45.0,
        'rating': 4.8,
        'reviewCount': 120,
        'image': 'https://picsum.photos/300/300?random=30',
        'isFavorite': false,
      },
      {
        'id': '2',
        'brand': 'RAY-BAN',
        'name': 'Aviator Classic Gold Frame',
        'price': 154.0,
        'rating': 4.9,
        'reviewCount': 85,
        'image': 'https://picsum.photos/300/300?random=31',
        'isFavorite': false,
      },
      {
        'id': '3',
        'brand': 'NESPRESSO',
        'name': 'Vertuo Next Coffee and Espresso Machine',
        'price': 169.0,
        'originalPrice': 199.0,
        'rating': 4.7,
        'reviewCount': 210,
        'image': 'https://picsum.photos/300/300?random=32',
        'isFavorite': false,
      },
      {
        'id': '4',
        'brand': "LEVI'S",
        'name': 'Original Trucker Jacket - Vintage',
        'price': 89.50,
        'rating': 4.6,
        'reviewCount': 54,
        'image': 'https://picsum.photos/300/300?random=33',
        'isFavorite': false,
      },
    ];
  }

  void _loadFeaturedProducts() {
    _featuredProducts = [
      {
        'id': '1',
        'name': 'Wireless Headphones',
        'price': 2999.0,
        'image': 'https://picsum.photos/300/300?random=10',
        'rating': 4.5,
      },
      {
        'id': '2',
        'name': 'Smart Watch',
        'price': 4999.0,
        'image': 'https://picsum.photos/300/300?random=11',
        'rating': 4.8,
      },
      {
        'id': '3',
        'name': 'Laptop Bag',
        'price': 1299.0,
        'image': 'https://picsum.photos/300/300?random=12',
        'rating': 4.2,
      },
      {
        'id': '4',
        'name': 'Running Shoes',
        'price': 3499.0,
        'image': 'https://picsum.photos/300/300?random=13',
        'rating': 4.6,
      },
      {
        'id': '5',
        'name': 'Wireless Mouse',
        'price': 899.0,
        'image': 'https://picsum.photos/300/300?random=14',
        'rating': 4.4,
      },
      {
        'id': '6',
        'name': 'Phone Case',
        'price': 499.0,
        'image': 'https://picsum.photos/300/300?random=15',
        'rating': 4.3,
      },
    ];
  }

  void refresh() {
    _initializeData();
  }
}

