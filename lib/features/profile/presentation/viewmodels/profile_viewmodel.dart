import 'package:flutter/material.dart';
import '../../domain/models/player_profile.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';

class ProfileViewModel extends ChangeNotifier {
  final GetProfileUseCase    getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileViewModel({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
  });

  PlayerProfile? profile;
  bool    isLoading       = false;
  bool    isSaving        = false;
  String  selectedPlatform = 'PC';
  String? errorMessage;

  Future<void> loadProfile() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      profile          = await getProfileUseCase.execute();
      selectedPlatform = profile!.platform;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    isLoading = false;
    notifyListeners();
  }

  void selectPlatform(String platform) {
    selectedPlatform = platform;
    notifyListeners();
  }

bool isSaved = false;  // ← nuevo estado

Future<void> saveProfile(PlayerProfile updated) async {
  isSaving = true;
  errorMessage = null;
  notifyListeners();

  try {
    await updateProfileUseCase.execute(updated);
    profile  = updated;
    isSaved  = true;  // ← Screen escucha y hace Navigator.pop
  } catch (e) {
    errorMessage = e.toString().replaceAll('Exception: ', '');
  }

  isSaving = false;
  notifyListeners();
}

void resetSaved() {
  isSaved = false;
  notifyListeners();
}
}