import 'dart:convert';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/http_client.dart';
import '../../domain/models/player_profile.dart';

class ProfileRemoteDatasource {
  final HttpClient _client = HttpClient();

  Future<PlayerProfile> getProfile() async {
    final response = await _client.get(ApiConstants.profile);
    final body     = jsonDecode(response.body);

    if (response.statusCode == 200 && body['success'] == true) {
      return PlayerProfile.fromJson(body['data']['user']);
    }

    throw Exception(body['message'] ?? 'Error al obtener el perfil');
  }

  Future<PlayerProfile> updateProfile(PlayerProfile profile) async {
    final response = await _client.put(
      ApiConstants.profile,
      profile.toJson(),
    );
    final body = jsonDecode(response.body);

    if (response.statusCode == 200 && body['success'] == true) {
      return PlayerProfile.fromJson(body['data']['user']);
    }

    throw Exception(body['message'] ?? 'Error al actualizar el perfil');
  }
}