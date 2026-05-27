import '../models/tournament_preview.dart';
import '../repositories/home_repository.dart';

class GetActiveTournamentsUseCase {
  final HomeRepository repository;
  GetActiveTournamentsUseCase({required this.repository});

  Future<List<TournamentPreview>> execute() {
    return repository.getActiveTournaments();
  }
}