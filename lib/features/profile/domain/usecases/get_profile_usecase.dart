import '../models/player_profile.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository repository;
  GetProfileUseCase({required this.repository});

  Future<PlayerProfile> execute() {
    return repository.getProfile();
  }
}