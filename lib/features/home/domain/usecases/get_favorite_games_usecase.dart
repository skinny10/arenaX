import '../models/game_item.dart';
import '../repositories/home_repository.dart';

class GetFavoriteGamesUseCase {
  final HomeRepository repository;
  GetFavoriteGamesUseCase({required this.repository});

  Future<List<GameItem>> execute() {
    return repository.getFavoriteGames();
  }
}