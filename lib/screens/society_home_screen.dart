import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';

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
  // TODO: In produzione, queste offerte verrebbero dal backend
  final List<OfferModel> _publishedOffers = [];
  // TODO: In produzione, questi candidati verrebbero dal backend
  final List<UserModel> _candidates = [];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _buildFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
  
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: surfaceBlack,
      foregroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: const Text('MatchApp'),
      actions: [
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
  
  Widget _buildEmptyState() {
    return _emptyState(
      icon: Icons.work_outline,
      title: 'Nessuna offerta pubblicata',
      subtitle: 'Puoi pubblicare la tua prima offerta per cercare personale tecnico',
      onAction: () {},
      actionWidget: buildPearlCapsule(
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
    );
  }
  
  Widget _buildBody() {
    if (_publishedOffers.isEmpty && _candidates.isEmpty) {
      return _buildEmptyState();
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_publishedOffers.isNotEmpty) ...[
            Text(
              'Offerte pubblicate',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: spacingLg),
            ..._publishedOffers.map((offer) => _buildOfferSummary(offer)),
            const SizedBox(height: spacingLg),
          ],
          if (_candidates.isNotEmpty) ...[
            Text(
              'Candidati ricevuti',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: spacingLg),
            ..._candidates.map((candidate) => _buildCandidateSummary(candidate)),
          ],
        ],
      ),
    );
  }
  
  Widget _buildOfferSummary(OfferModel offer) {
    return Card(
      margin: EdgeInsets.only(bottom: spacingLg),
      child: Padding(
        padding: EdgeInsets.all(spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  color: canvas,
                  child: Icon(
                    _getSportIcon(offer.sport),
                    size: 20,
                    color: primary,
                  ),
                ),
                const SizedBox(width: spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${offer.teamName} - ${offer.position}',
                        style: Theme.of(context).textTheme.bodyLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: spacingXs),
                      Text(
                        '${offer.sport} • ${offer.location}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: inkMuted80,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: spacingMd),
            Row(
              children: [
                Text(
                  '€${offer.experienceLevel?.toString() ?? 'N/A'}/m',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                buildSecondaryPill(
                  onPressed: () {},
                  child: const Text('Visualizza', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildCandidateSummary(UserModel candidate) {
    return Card(
      margin: EdgeInsets.only(bottom: spacingLg),
      child: Padding(
        padding: EdgeInsets.all(spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: primary,
                  child: Text(
                    candidate.name[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${candidate.name} - ${candidate.role.displayName}',
                        style: Theme.of(context).textTheme.bodyLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: spacingXs),
                      Text(
                        '${candidate.sport} • ${candidate.experienceLevel?.toString() ?? 'N/A'} anni esperienza',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: inkMuted80,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: spacingMd),
            Row(
              children: [
                // Match Score badge
                if (candidate.isElite)
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.amber,
                    child: Text(
                      '${candidate.matchScore!.toInt()}%',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                const Spacer(),
                buildSecondaryPill(
                  onPressed: () {},
                  child: const Text('Contatta', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _emptyState({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onAction,
    required Widget actionWidget,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: inkMuted48,
          ),
          const SizedBox(height: spacingLg),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: spacingMd),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: spacingLg),
          actionWidget,
        ],
      ),
    );
  }
  
IconData _getSportIcon(String sport) {
    switch (sport.toLowerCase()) {
      case 'calcio':
        return Icons.sports_soccer;
      case 'basket':
        return Icons.sports_basketball;
      case 'volley':
        return Icons.sports_volleyball;
      default:
        return Icons.sports;
    }
  }
  
  Widget _buildFab() {
    return FloatingActionButton(
      onPressed: () {
        // TODO: Pubblica nuova offerta
      },
      backgroundColor: primary,
      child: const Icon(Icons.add, color: Colors.white),
    );
  }
  
  BottomNavigationBar _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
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