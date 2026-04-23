import 'package:flutter/material.dart';
import '../widgets/category_card.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int currentIndex = 1;

  final List<Map<String, dynamic>> categories = [
    {'title': 'Sarapan', 'count': 7},
    {'title': 'Makan Siang', 'count': 8},
    {'title': 'Makan Malam', 'count': 9},
    {'title': 'Dessert', 'count': 10},
  ];

  void _onTapNav(int index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  Widget _buildSearchBar() {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFE6DDD1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Text(
              'cari resep makanan',
              style: TextStyle(color: Colors.black54),
            ),
          ),
          Icon(Icons.search),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EEE7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4EEE7),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.undo, color: Colors.black),
        ),
        title: const Text(
          'KATEGORI',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.black,
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          _buildSearchBar(),
          const SizedBox(height: 18),
          const Text(
            'kategori resep',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 12),
          ...categories.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: CategoryCard(
                title: item['title'],
                totalRecipe: item['count'],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: _onTapNav,
      ),
    );
  }
}