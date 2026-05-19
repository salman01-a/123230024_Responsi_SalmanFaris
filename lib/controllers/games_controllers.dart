import 'package:get/get.dart';
import 'package:responsi/service/games_service.dart';

class GamesControllers extends GetxController {
  var Games = [].obs;
  var isLoading = true.obs;
  var gamesDetail = [].obs;
  final GamesService gamesService = GamesService();

  void fetchGames() async {
    isLoading(true);
    var games = await gamesService.fetchGames();
    Games.assignAll(games);
  }

  void getGamesDetail(int id) async {
    var detail = await gamesService.fetchTvShowDetails(id);
    gamesDetail.value = detail;
  }
}
