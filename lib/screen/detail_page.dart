import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:responsi/controllers/games_controllers.dart';
import 'package:get/get.dart';
import 'package:responsi/models/library.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  GamesControllers controller = Get.put(GamesControllers());
  final int id = Get.arguments['id'];
  late Box libraryBox;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    libraryBox = Hive.box<Library>('library');
    controller.getGamesDetail(id);
    _checkFavorite();
  }

  _checkFavorite() {
    setState(() {
      isFavorite = libraryBox.values.any((fav) => fav.id == id);
    });
  }

  void _addLibrary() {
    libraryBox.add(
      Library(
        id: controller.gamesDetail[0]['id'],
        title: controller.gamesDetail[0]['title'],
        thumbnail: controller.gamesDetail[0]['thumbnail'],
        genre: controller.gamesDetail[0]['genre'],
        platform: controller.gamesDetail[0]['platform'],
      ),
    );
    setState(() {
      isFavorite = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detai")),
      body: Obx(() {
        if (controller.gamesDetail.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final game = controller.gamesDetail;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(0.8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(game[0]['thumbnail']),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(game[0]['genre']),
                    SizedBox(width: 4),
                    Text(game[0]['platform']),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  game[0]['title'],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(width: 4),
              Text("Tanggal Rilis : ${game[0]['release_date']}"),
              SizedBox(width: 4),
              Text("Publisher : ${game[0]['publisher']}"),

              ElevatedButton(
                onPressed: _addLibrary,
                child: isFavorite
                    ? Text("Berhasil Di tambahkan")
                    : Text("Tambahkan ke Library"),
              ),
              Text("Overview : \n${game[0]['short_description']}"),
            ],
          ),
        );
      }),
    );
  }
}
