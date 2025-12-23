import 'package:flutter/material.dart';

class CategoriesController extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _allCategories = [];
  List<Map<String, dynamic>> _recentlyViewed = [];

  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get allCategories => _allCategories;
  List<Map<String, dynamic>> get recentlyViewed => _recentlyViewed;

  CategoriesController() {
    _initializeData();
  }

  void _initializeData() {
    _isLoading = true;
    notifyListeners();

    _loadAllCategories();
    _loadRecentlyViewed();

    _isLoading = false;
    notifyListeners();
  }

  void _loadAllCategories() {
    _allCategories = [
      {
        'id': '1',
        'name': 'Fashion',
        'icon': Icons.checkroom,
        'color': const Color(0xFF6C63FF),
        'itemCount': 345,
        'image': 'https://picsum.photos/300/300?random=40',
      },
      {
        'id': '2',
        'name': 'Tech',
        'icon': Icons.laptop,
        'color': const Color(0xFF4CAF50),
        'itemCount': 1200,
        'image': 'https://picsum.photos/300/300?random=41',
      },
      {
        'id': '3',
        'name': 'Home',
        'icon': Icons.home,
        'color': const Color(0xFFF44336),
        'itemCount': 892,
        'image': 'https://picsum.photos/300/300?random=42',
      },
      {
        'id': '4',
        'name': 'Beauty',
        'icon': Icons.face,
        'color': const Color(0xFFFF9800),
        'itemCount': 567,
        'image': 'https://picsum.photos/300/300?random=43',
      },
      {
        'id': '5',
        'name': 'Sports',
        'icon': Icons.sports_soccer,
        'color': const Color(0xFF2196F3),
        'itemCount': 234,
        'image': 'https://picsum.photos/300/300?random=44',
      },
      {
        'id': '6',
        'name': 'Books',
        'icon': Icons.book,
        'color': const Color(0xFFE91E63),
        'itemCount': 1500,
        'image': 'https://picsum.photos/300/300?random=45',
      },
    ];
  }

  void _loadRecentlyViewed() {
    _recentlyViewed = [
      {
        'id': '1',
        'name': 'Wireless Headphones',
        'price': 2999.0,
        'image': 'https://picsum.photos/200/200?random=50',
        'rating': 4.5,
      },
      {
        'id': '2',
        'name': 'Smart Watch',
        'price': 4999.0,
        'image': 'https://picsum.photos/200/200?random=51',
        'rating': 4.8,
      },
      {
        'id': '3',
        'name': 'Laptop Bag',
        'price': 1299.0,
        'image': 'https://picsum.photos/200/200?random=52',
        'rating': 4.2,
      },
    ];
  }

  void refresh() {
    _initializeData();
  }
}

