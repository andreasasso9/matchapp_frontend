import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';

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
  // TODO: In produzione, queste offerte verrebbero dal backend
  final List<OfferModel> _availableOffers = [];
  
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
  
  Widget _buildBody() {
    if (_availableOffers.isEmpty) {
      return _buildEmptyState();
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Offerte disponibili',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: spacingLg),
          ..._availableOffers.map((offer) => _buildOfferCard(offer)),
        ],
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.work_outline,
            size: 80,
            color: inkMuted48,
          ),
          const SizedBox(height: spacingLg),
          Text(
            'Nessuna offerta attiva',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: spacingMd),
          Text(
            'Puoi pubblicare la tua prima offerta o consultare le opportunità disponibili',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: spacingLg),
          buildSecondaryPill(
            onPressed: () {
              // TODO: Pubblica nuova offerta
            },
            child: const Text('Pubblica offerta'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildOfferCard(OfferModel offer) {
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
                if (widget.user.isElite)
                  buildPrimaryPill(
                    onPressed: () {},
                    child: const Text('Match Score'),
                  ),
              ],
            ),
          ],
        ),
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
        // TODO: Apri creazione offerta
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