import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/home_header.dart';
import '../widgets/tournament_card.dart';
import '../widgets/team_section.dart';
import '../widgets/game_badge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final vm = context.read<HomeViewModel>();
    Future.microtask(() => vm.loadData());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: vm.isLoading
            ? Center(
                child: CircularProgressIndicator(
                    color: Color(0xFF7B61FF)))
            : CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const HomeHeader(),
                          const SizedBox(height: 28),

                          // Torneos activos
                          _SectionTitle(
                            title: 'Torneos Activos',
                            onTap: () {},
                          ),
                          const SizedBox(height: 14),
                        ],
                      ),
                    ),
                  ),

                  // Lista de torneos
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (_, i) => TournamentCard(
                            tournament: vm.tournaments[i]),
                        childCount: vm.tournaments.length,
                      ),
                    ),
                  ),

                  // Mi equipo + juegos favoritos
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _SectionTitle(title: 'Mi Equipo', onTap: () {}),
                          const SizedBox(height: 14),
                          TeamSection(team: vm.myTeam),
                          const SizedBox(height: 28),
                          _SectionTitle(
                              title: 'Juegos Favoritos', onTap: () {}),
                          const SizedBox(height: 14),
                          // Grid de juegos
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: vm.favoriteGames
                                .map((g) => GameBadge(game: g))
                                .toList(),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),

      // Bottom Navigation
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1A1A1A),
        indicatorColor: const Color(0xFF7B61FF),
        selectedIndex: vm.currentNavIndex,
        onDestinationSelected: (int index) {
          // El índice de Perfil es el 3 (contando desde 0)
          if (index == 3) {
            Navigator.pushNamed(context, '/edit-profile');
          } else {
            vm.setNavIndex(index);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events),
            label: 'Torneos',
          ),
          NavigationDestination(
            icon: Icon(Icons.group_outlined),
            selectedIcon: Icon(Icons.group),
            label: 'Equipos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _SectionTitle({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.person_outline,
                color: Colors.white54, size: 18),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
              'Ver todos >',
              style: TextStyle(color: Color(0xFF7B61FF), fontSize: 12),
            ),
        ),
      ],
    );
  }
}