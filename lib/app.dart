import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/theme.dart';
import 'core/theme/util.dart';

// auth
import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';
import 'features/auth/presentation/viewmodels/auth_viewmodel.dart';

// home
import 'features/home/data/datasource/home_remote_datasource.dart';
import 'features/home/data/repository/home_repository_impl.dart';
import 'features/home/domain/usecases/get_active_tournaments_usecase.dart';
import 'features/home/domain/usecases/get_my_team_usecase.dart';
import 'features/home/domain/usecases/get_favorite_games_usecase.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/home/presentation/viewmodels/home_viewmodel.dart';

// profile
import 'features/profile/data/datasource/profile_remote_datasource.dart';
import 'features/profile/data/repository/profile_repository_impl.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/update_profile_usecase.dart';
import 'features/profile/presentation/screens/edit_profile_screen.dart';
import 'features/profile/presentation/viewmodels/profile_viewmodel.dart';

class ArenaXApp extends StatelessWidget {
  const ArenaXApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'Inter', 'Orbitron');
    final theme = MaterialTheme(textTheme);

    // Inyección — auth
    final authDatasource  = AuthRemoteDatasource();
    final authRepository  = AuthRepositoryImpl(datasource: authDatasource);
    final loginUseCase    = LoginUseCase(repository: authRepository);
    final registerUseCase = RegisterUseCase(repository: authRepository);

    // Inyección — home
    final homeDatasource          = HomeRemoteDatasource();
    final homeRepository          = HomeRepositoryImpl(datasource: homeDatasource);
    final getTournamentsUseCase   = GetActiveTournamentsUseCase(repository: homeRepository);
    final getMyTeamUseCase        = GetMyTeamUseCase(repository: homeRepository);
    final getFavoriteGamesUseCase = GetFavoriteGamesUseCase(repository: homeRepository);

    // Inyección — profile
    final profileDatasource      = ProfileRemoteDatasource();
    final profileRepository      = ProfileRepositoryImpl(datasource: profileDatasource);
    final getProfileUseCase      = GetProfileUseCase(repository: profileRepository);
    final updateProfileUseCase   = UpdateProfileUseCase(repository: profileRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(
            loginUseCase: loginUseCase,
            registerUseCase: registerUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(
            getTournamentsUseCase:   getTournamentsUseCase,
            getMyTeamUseCase:        getMyTeamUseCase,
            getFavoriteGamesUseCase: getFavoriteGamesUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileViewModel(
            getProfileUseCase:    getProfileUseCase,
            updateProfileUseCase: updateProfileUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'ArenaX',
        debugShowCheckedModeBanner: false,
        theme: theme.light(),
        darkTheme: theme.dark(),
        themeMode: ThemeMode.dark,
        initialRoute: '/login',
        routes: {
          '/login':        (_) => const LoginScreen(),
          '/register':     (_) => const RegisterScreen(),
          '/home':         (_) => const HomeScreen(),
          '/edit-profile': (_) => const EditProfileScreen(),
        },
      ),
    );
  }
}