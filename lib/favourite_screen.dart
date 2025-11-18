// lib/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:project_129/dbHelper.dart';
import 'package:project_129/user.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final DBHelper db = DBHelper.instance;
  List<User> favs = [];

  @override
  void initState() {
    super.initState();
    loadFavs();
  }

  Future<void> loadFavs() async {
    favs = await db.getFavoriteUsers();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
          itemCount: favs.length,
          itemBuilder: (_, i) {
            final u = favs[i];
            return ListTile(
              title: Text('${u.FirstName ?? ''} ${u.LastName ?? ''}'),
              subtitle: Text(u.Email ?? ''),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () async {
                  await db.updateUserFav(u.UserID!, false); // un-favorite
                  await loadFavs();
                },
              ),
            );
          }),
    );
  }
}
