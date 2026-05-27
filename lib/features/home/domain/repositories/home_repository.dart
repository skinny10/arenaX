import '../models/tournament_preview.dart';
import '../models/team_preview.dart';
import '../models/game_item.dart';

abstract class HomeRepository {
  Future<List<TournamentPreview>> getActiveTournaments();
  Future<TeamPreview?> getMyTeam();
  Future<List<GameItem>> getFavoriteGames();
}