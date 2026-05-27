import '../models/player_profile.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;
  UpdateProfileUseCase({required this.repository});

  Future<void> execute(PlayerProfile profile) {
    return repository.updateProfile(profile);
  }
}