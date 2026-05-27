import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/profile_viewmodel.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/profile_field.dart';
import '../widgets/profile_games_section.dart';
import '../widgets/profile_platform_section.dart';
import '../widgets/profile_save_button.dart';
import '../../domain/models/player_profile.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nicknameController = TextEditingController();
  final _bioController      = TextEditingController();
  final _ageController      = TextEditingController();

  final List<String> _allGames = [
    'Valorant', 'Fortnite', 'COD Mobile',
    'League of Legends', 'PUBG Mobile',
  ];

  List<String> _selectedGames = [];

  @override
  void initState() {
    super.initState();
    final vm = context.read<ProfileViewModel>();
    Future.microtask(() async {
      await vm.loadProfile();
      final p = vm.profile;
      if (p != null && mounted) {
        _nicknameController.text = p.nickname;
        _bioController.text      = p.bio;
        _ageController.text      = p.age.toString();
        setState(() => _selectedGames = List.from(p.favoriteGames));
      }
    });
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _bioController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _toggleGame(String game) {
    setState(() {
      _selectedGames.contains(game)
          ? _selectedGames.remove(game)
          : _selectedGames.add(game);
    });
  }

  void _save() {
    final vm      = context.read<ProfileViewModel>();
    final profile = vm.profile;
    if (profile == null) return;

    vm.saveProfile(PlayerProfile(
      id:            profile.id,
      username:      profile.username,
      email:         profile.email,
      nickname:      _nicknameController.text,
      bio:           _bioController.text,
      age:           int.tryParse(_ageController.text) ?? 0,
      favoriteGames: _selectedGames,
      platform:      vm.selectedPlatform,
      avatarUrl:     profile.avatarUrl,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    if (vm.isSaved) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        vm.resetSaved();
        Navigator.pop(context);
      });
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'EDITAR PERFIL',
          style: TextStyle(
            fontSize: 13,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(20),
          child: Text(
            'PERSONALIZA TU IDENTIDAD COMPETITIVA',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 10,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
      body: vm.isLoading
          ? Center(
              child: CircularProgressIndicator(color: Color(0xFF7B61FF)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  Center(
                    child: AvatarPicker(
                      nickname: vm.profile?.nickname ?? '',
                      username: vm.profile?.username ?? '',
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Campos de texto
                  ProfileField(
                    label: 'NICKNAME GAMER',
                    controller: _nicknameController,
                  ),
                  const SizedBox(height: 16),
                  ProfileField(
                    label: 'BIOGRAFÍA',
                    controller: _bioController,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  ProfileField(
                    label: 'EDAD',
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 24),

                  // Juegos favoritos
                  ProfileGamesSection(
                    allGames:      _allGames,
                    selectedGames: _selectedGames,
                    onToggle:      _toggleGame,
                  ),
                  const SizedBox(height: 24),

                  // Plataforma
                  ProfilePlatformSection(
                    selected: vm.selectedPlatform,
                    onSelect: vm.selectPlatform,
                  ),
                  const SizedBox(height: 32),

                  // Error
                  if (vm.errorMessage != null) ...[
                    Text(
                      vm.errorMessage!,
                      style: const TextStyle(
                          color: Colors.redAccent, fontSize: 12),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Botón guardar
                  ProfileSaveButton(
                    isSaving:  vm.isSaving,
                    onPressed: _save,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }
}