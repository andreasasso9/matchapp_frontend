// Unificata Home Screen - Schermata principale che costruisce i widget in base al ruolo dell'utente
// Sostituisce AthleteHomeScreen, OperatorHomeScreen e SocietyHomeScreen

import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';
import '../screens/profile_screen.dart';
import '../screens/home_feed_screen.dart';

/// Schermata principale unificata che adatta l'interfaccia in base al ruolo
class UnifiedHomeScreen extends StatefulWidget {
  final UserModel user;

  const UnifiedHomeScreen({super.key, required this.user});

  @override
  State<UnifiedHomeScreen> createState() => _UnifiedHomeScreenState();
}

class _UnifiedHomeScreenState extends State<UnifiedHomeScreen> {
  int _selectedIndex = 0;

  // Lista delle tab bar (stessa per tutti i ruoli)
  static final List<BottomNavigationBarItem> _bottomNavItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.list_outlined),
      activeIcon: Icon(Icons.list),
      label: 'Offerte',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: 'Profilo',
    ),
  ];

  // Build le schermate in base al ruolo
  Widget _buildScreenForIndex(int index) {
    switch (widget.user.role) {
      case UserRole.athlete:
        return _buildAthleteScreen(index);
      case UserRole.operator:
        return _buildOperatorScreen(index);
      case UserRole.society:
        return _buildSocietyScreen(index);
    }
  }

  // Costruzione schermate per atleta
  Widget _buildAthleteScreen(int index) {
    switch (index) {
      case 0:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.people,
                size: 80,
                color: primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Benvenuto, ${widget.user.name}!',
                style: TextStyle(fontSize: 20, color: primary),
                textAlign: TextAlign.center,
              ),
              const Text(
                'Puoi consultare le offerte di lavoro compatibili con il tuo profilo',
                style: TextStyle(fontSize: 16, color: inkMuted80),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      case 1:
        // Per atleta, la tab Offerte mostra il feed
        return HomeFeedScreen(user: widget.user, showBottomNav: false);
      case 2:
        return ProfileScreen(user: widget.user);
      default:
        return const Center(child: Text('Schermata non disponibile'));
    }
  }

  // Costruzione schermate per operatore
  Widget _buildOperatorScreen(int index) {
    switch (index) {
      case 0:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.work_outline,
                size: 80,
                color: inkMuted48,
              ),
              const SizedBox(height: 16),
              Text(
                'Nessuna offerta attiva',
                style: TextStyle(fontSize: 20, color: inkMuted80),
                textAlign: TextAlign.center,
              ),
              const Text(
                'Puoi pubblicare la tua prima offerta o consultare le opportunità disponibili',
                style: TextStyle(fontSize: 16, color: inkMuted80),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      case 1:
        // Per operatore, la tab Offerte mostra HomeFeedScreen
        return HomeFeedScreen(user: widget.user, showBottomNav: false);
      case 2:
        return ProfileScreen(user: widget.user);
      default:
        return const Center(child: Text('Schermata non disponibile'));
    }
  }

  // Costruzione schermate per società
  Widget _buildSocietyScreen(int index) {
    switch (index) {
      case 0:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.work_outline,
                size: 80,
                color: inkMuted48,
              ),
              const SizedBox(height: 16),
              Text(
                'Nessuna offerta pubblicata',
                style: TextStyle(fontSize: 20, color: inkMuted80),
                textAlign: TextAlign.center,
              ),
              const Text(
                'Puoi pubblicare la tua prima offerta per cercare personale tecnico',
                style: TextStyle(fontSize: 16, color: inkMuted80),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      case 1:
        // Per società, la tab Offerte mostra HomeFeedScreen
        return HomeFeedScreen(user: widget.user, showBottomNav: false);
      case 2:
        return ProfileScreen(user: widget.user);
      default:
        return const Center(child: Text('Schermata non disponibile'));
    }
  }

  // Costruzione app bar in base al ruolo
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: surfaceBlack,
      foregroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: const Text('MatchApp'),
      actions: [
        // Notifiche
        IconButton(
          icon: const Icon(Icons.notifications),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: surfaceBlack,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              builder: (BuildContext context) {
                return Container(
                  height: 300,
                  color: surfaceBlack,
                  child: const Center(
                    child: Text('Notifiche'),
                  ),
                );
              },
            );
          },
        ),
        // Match Score badge per atleti elite
        if (widget.user.role == UserRole.athlete && widget.user.isElite)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.amber,
              child: Text(
                '${widget.user.matchScore!.toInt()}%',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        // Profilo
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: primary,
            child: Text(
              widget.user.name[0].toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  // Costruzione bottom navigation bar
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() => _selectedIndex = index);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: surfaceBlack,
      selectedItemColor: primary,
      unselectedItemColor: inkMuted48,
      items: _bottomNavItems,
    );
  }

  // Determina se mostrare il FAB basato sul ruolo e sull'indice della tab
  bool _shouldShowFab(int index) {
    // Mostra FAB solo quando si è nella tab "Offerte" (index 1)
    // e per ruoli che possono pubblicare offerte (operatori e società)
    if (index != 1) return false;

    // FAB visibile solo per operatori e società nella tab Offerte
    return widget.user.role == UserRole.operator ||
        widget.user.role == UserRole.society;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: IndexedStack(
        index: _selectedIndex,
        children: _buildScreens(),
      ),
      bottomNavigationBar: _buildBottomNav(),
      // FAB visibile solo per atleti ed operatori nella tab Offerte
      floatingActionButton: _shouldShowFab(_selectedIndex) ? FloatingActionButton(
        onPressed: () {
          // Azione: pubblica nuova offerta
          // TODO: Implementa showCreateOfferSheet
        },
        backgroundColor: primary,
        elevation: 8,
        child: const Icon(Icons.add, color: Colors.black),
      ) : null,
    );
  }

  // Metodo helper per compatibilità con codice esistente
  List<Widget> _buildScreens() {
    return [
      _buildScreenForIndex(0),
      _buildScreenForIndex(1),
      _buildScreenForIndex(2),
    ];
  }
}