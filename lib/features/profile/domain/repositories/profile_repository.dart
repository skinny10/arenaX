import '../models/player_profile.dart';

abstract class ProfileRepository {
  Future<PlayerProfile> getProfile();
  Future<void>          updateProfile(PlayerProfile profile);
}