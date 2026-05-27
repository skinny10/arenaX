import '../../domain/models/tournament_preview.dart';
import '../../domain/models/team_preview.dart';
import '../../domain/models/game_item.dart';

class HomeRemoteDatasource {
  Future<List<TournamentPreview>> getActiveTournaments() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      TournamentPreview(
        id:           '1',
        name:         'Copa Nexus 2024',
        game:         'Valorant',
        status:       'EN REGISTRO',
        currentTeams: 10,
        maxTeams:     32,
        imageUrl:     '',
      ),
      TournamentPreview(
        id:           '2',
        name:         'Showdown Mobile',
        game:         'COD Mobile',
        status:       'INICIANDO',
        currentTeams: 8,
        maxTeams:     16,
        imageUrl:     '',
      ),
    ];
  }

  Future<TeamPreview?> getMyTeam() async {
    await Future.delayed(const Duration(seconds: 1));
    return TeamPreview(
      id:          '1',
      name:        'Team Phoenix',
      role:        'Capitán',
      memberCount: 5,
      logoUrl:     '',
    );
  }

  Future<List<GameItem>> getFavoriteGames() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      GameItem(id: '1', name: 'Valorant',  iconUrl: ''),
      GameItem(id: '2', name: 'Fortnite',  iconUrl: ''),
      GameItem(id: '3', name: 'COD Mobil', iconUrl: ''),
      GameItem(id: '4', name: 'LOL Wild',  iconUrl: ''),
    ];
  }
}