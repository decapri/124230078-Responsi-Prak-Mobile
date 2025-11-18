import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:responsi_078/controller/store_service.dart';
import 'package:responsi_078/models/store_model.dart';
import 'package:responsi_078/controller/chart_controller.dart';

class DetailPage extends StatefulWidget {
  final StoreModel store;

  const DetailPage({super.key, required this.store});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFav = false;
  bool isLoved = false;
  int localFavorites = 0;

  @override
  void initState() {
    super.initState();
    localFavorites = widget.store.favorites;
    _loadFavoriteState();
  }

  Future<void> _loadFavoriteState() async {
    isFav = await FavoriteService.isFavorite(widget.store);
    setState(() {});
  }

  Future<bool> _isLoggedIn() async {
    final session = await Hive.openBox('session');
    return session.get('currentUser') != null;
  }

  void _showLoginAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Butuh Login"),
        content: const Text(
          "Silakan login terlebih dahulu untuk menggunakan fitur ini.",
        ),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Login"),
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  /// ================== HANDLE LOVE BUTTON ❤️ ==================
  Future<void> _handleFavorite() async {
    if (!await _isLoggedIn()) {
      _showLoginAlert();
      return;
    }

    setState(() {
      if (isLoved) {
        isLoved = false;
        localFavorites -= 1;
      } else {
        isLoved = true;
        localFavorites += 1;
      }
    });
  }

  /// ================== HANDLE BOOKMARK ==================
  Future<void> _handleBookmark() async {
    if (!await _isLoggedIn()) {
      _showLoginAlert();
      return;
    }

    await FavoriteService.toggleFavorite(widget.store);
    _loadFavoriteState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE
                  Image.network(
                    widget.store.image,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),

                  const SizedBox(height: 16),

                  /// TITLE
                  Text(
                    widget.store.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// SCORE ⭐
                  Row(
                    children: [
                      Text(
                        widget.store.price.toString(),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// FAVORITE ❤️ COUNTER
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          isLoved ? Icons.favorite : Icons.favorite_border,
                          color: isLoved ? Colors.pink : Colors.grey,
                        ),
                        onPressed: _handleFavorite,
                      ),
                      Text(
                        localFavorites.toString(),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// SYNOPSIS
                  Text(
                    widget.store.description,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// BACK BUTTON
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),

          /// TITLE (SHORT)
          Expanded(
            child: Text(
              widget.store.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),

          /// BOOKMARK
          IconButton(
            icon: Icon(
              isFav ? Icons.bookmark : Icons.bookmark_border,
              color: isFav ? Colors.amber : Colors.grey,
            ),
            onPressed: _handleBookmark,
          ),
        ],
      ),
    );
  }
}
