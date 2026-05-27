import 'package:flutter/material.dart';
import '../../domain/models/tournament_preview.dart';
import '../../domain/models/team_preview.dart';
import '../../domain/models/game_item.dart';
import '../../domain/usecases/get_active_tournaments_usecase.dart';
import '../../domain/usecases/get_my_team_usecase.dart';
import '../../domain/usecases/get_favorite_games_usecase.dart';

class HomeViewModel extends ChangeNotifier {
  final GetActiveTournamentsUseCase getTournamentsUseCase;
  final GetMyTeamUseCase            getMyTeamUseCase;
  final GetFavoriteGamesUseCase     getFavoriteGamesUseCase;

  HomeViewModel({
    required this.getTournamentsUseCase,
    required this.getMyTeamUseCase,
    required this.getFavoriteGamesUseCase,
  });

  List<TournamentPreview> tournaments = [];
  TeamPreview?            myTeam;
  List<GameItem>          favoriteGames = [];
  bool                    isLoading = false;
  int                     currentNavIndex = 0;

  void setNavIndex(int index) {
    currentNavIndex = index;
    notifyListeners();
  }

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();

    tournaments   = await getTournamentsUseCase.execute();
    myTeam        = await getMyTeamUseCase.execute();
    favoriteGames = await getFavoriteGamesUseCase.execute();

    isLoading = false;
    notifyListeners();
  }
}