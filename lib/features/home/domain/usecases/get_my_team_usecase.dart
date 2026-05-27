import '../models/team_preview.dart';
import '../repositories/home_repository.dart';

class GetMyTeamUseCase {
  final HomeRepository repository;
  GetMyTeamUseCase({required this.repository});

  Future<TeamPreview?> execute() {
    return repository.getMyTeam();
  }
}