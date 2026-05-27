import '../../domain/models/tournament_preview.dart';
import '../../domain/models/team_preview.dart';
import '../../domain/models/game_item.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasource/home_remote_datasource.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource datasource;
  HomeRepositoryImpl({required this.datasource});

  @override
  Future<List<TournamentPreview>> getActiveTournaments() {
    return datasource.getActiveTournaments();
  }

  @override
  Future<TeamPreview?> getMyTeam() {
    return datasource.getMyTeam();
  }

  @override
  Future<List<GameItem>> getFavoriteGames() {
    return datasource.getFavoriteGames();
  }
}