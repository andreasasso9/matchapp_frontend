import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';
import '../screens/profile_screen.dart';

// Schermata principale per gli Operatori
// Visualizza offerte, Match Score e gestione profilo verificato
class OperatorHomeScreen extends StatefulWidget {
  final UserModel user;
  
  const OperatorHomeScreen({super.key, required this.user});

  @override
  State<OperatorHomeScreen> createState() => _OperatorHomeScreenState();
}

class _OperatorHomeScreenState extends State<OperatorHomeScreen> {
  int _selectedIndex = 0;
  
  static List<Widget> _buildScreens(UserModel user) {
    return [
      // Index 0: Home dashboard
      Center(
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
      ),
      // Index 1: Offerte
      Center(
        child: Text(
          'Offerte per operatore',
          style: TextStyle(fontSize: 24, color: primary),
        ),
      ),
      // Index 2: Profilo
      ProfileScreen(user: user),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildScreens(widget.user)[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }
  
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: surfaceBlack,
      foregroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: const Text('MatchApp'),
      actions: [
        // Match Score badge per operatori
        if (widget.user.isElite)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacingXs),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.amber,
              child: Text(
                '${widget.user.matchScore!.toInt()}%',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        // Notifiche
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {
            // TODO: Apri notifiche
          },
        ),
        // Profilo
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacingXs),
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
  
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() => _selectedIndex = index);
        // Naviga a Profilo se selezionato
        if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen(user: widget.user)));
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: surfaceBlack,
      selectedItemColor: primary,
      unselectedItemColor: inkMuted48,
      items: const [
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
      ],
    );
  }
}