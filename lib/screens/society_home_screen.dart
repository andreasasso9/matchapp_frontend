import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';
import '../screens/profile_screen.dart';

// Schermata principale per le Società
// Pubblica offerte, gestisce candidati e visualizza profili verificati
class SocietyHomeScreen extends StatefulWidget {
  final UserModel user;

  const SocietyHomeScreen({super.key, required this.user});

  @override
  State<SocietyHomeScreen> createState() => _SocietyHomeScreenState();
}

class _SocietyHomeScreenState extends State<SocietyHomeScreen> {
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
      ),
      // Index 1: Offerte
      Center(
        child: Text(
          'Offerte per società',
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
      body: IndexedStack(
        index: _selectedIndex,
        children: _buildScreens(widget.user),
      ),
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
        // Notifiche con dropdown
        IconButton(
          icon: const Icon(Icons.notifications),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: surfaceBlack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              builder: (BuildContext context) {
                return _buildNotificationSheet(context);
              },
            );
          },
        ),
        // Pubblicazione rapida
        buildPearlCapsule(
          onPressed: () {
            // TODO: Pubblica nuova offerta
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.add, size: 16, color: inkMuted80),
              SizedBox(width: 4),
              Text('Pubblica', style: TextStyle(fontSize: 12, color: inkMuted80)),
            ],
          ),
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

  Widget _buildNotificationSheet(BuildContext context) {
    return Container(
      height: 300,
      color: surfaceBlack,
      child: _buildNotificationContent(context),
    );
  }

  Widget _buildNotificationContent(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titolo
            Text(
              'Notifiche',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),
            const SizedBox(height: spacingXs),
            // Divider
            Divider(color: inkMuted48),
            const SizedBox(height: spacingMd),
            // Contenuto notifiche
            _buildNotificationsList(context),
            const SizedBox(height: spacingMd),
            // Bottone chiudi
            Center(
              child: buildPearlCapsule(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.close, size: 16, color: inkMuted80),
                    SizedBox(width: 4),
                    Text('Chiudi', style: TextStyle(fontSize: 12, color: inkMuted80)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationsList(BuildContext context) {
    // TODO: Sostituire con dati reali dal backend
    final notifications = <String>[];

    if (notifications.isEmpty) {
      return Center(
        child: Text(
          'Nessuna notifica',
          style: TextStyle(color: inkMuted80),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notif = notifications[index];
        return ListTile(
          leading: Icon(Icons.notifications_none, color: inkMuted48),
          title: Text(notif),
          trailing: Icon(Icons.check, color: primary, size: 20),
        );
      },
    );
  }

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