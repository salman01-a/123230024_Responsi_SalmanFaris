import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:responsi/models/library.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  late Box<Library> libraryBox;
  List<Library> library = [];

  void initState() {
    super.initState();
    libraryBox = Hive.box<Library>('library');
    _loadFavorites();
  }

  _loadFavorites() {
    setState(() {
      library = libraryBox.values.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Page')),
      body: library.isEmpty
          ? const Center(child: Text('No favorites added yet.'))
          : ListView.builder(
              itemCount: library.length,
              itemBuilder: (context, index) {
                final game = library[index];
                return ListTile(
                  onTap: () {
                    Get.toNamed('/detail', arguments: {'id': game.id});
                  },
                  leading: Image.network(game.thumbnail),
                  title: Text(game.title),
                  subtitle: Column(
                    children: [
                      Text('Genre: ${game.genre}'),
                      Text("Platform : ${game.genre}"),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      // game.delete();
                      _loadFavorites();
                    },
                  ),
                );
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (int index) {
          if (index == 0) {
            Get.offNamed('/home');
          } else if (index == 2) {
            Get.offNamed('/profile');
          }
        },
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
    ;
  }
}
