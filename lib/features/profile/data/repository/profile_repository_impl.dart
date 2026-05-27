import '../../domain/models/player_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasource/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource datasource;
  ProfileRepositoryImpl({required this.datasource});

  @override
  Future<PlayerProfile> getProfile() {
    return datasource.getProfile();
  }

  @override
  Future<void> updateProfile(PlayerProfile profile) async {
    await datasource.updateProfile(profile);
  }
}