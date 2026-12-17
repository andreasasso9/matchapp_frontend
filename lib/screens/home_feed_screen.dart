// Home Feed Screen - Schermata principale con feed di offerte
// Basata sui template News UI Flutter UI Kit e AirBnB Redesign UI Kit

import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../models/user_model.dart';
import '../theme.dart';
import '../widgets/offer_card.dart';

/// Schermata principale con feed delle offerte di lavoro
/// Design: lista verticale di card con immagini (News UI)
/// Navigazione: Bottom Navigation (AirBnB pattern)
class HomeFeedScreen extends StatefulWidget {
  final UserModel user;
  
  const HomeFeedScreen({super.key, required this.user});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  
  // Dati fittizi per il feed - in produzione proviene dall'API
  List<OfferModel> _offers = [
    OfferModel(
      id: '1',
      teamName: 'FC San Remo',
      teamLogoUrl: '',
      sport: 'Calcio',
      position: 'Centrocampista',
      description: 'Cercasi esterno sinistro per la nostra squadra in Serie D. Richiesta esperienza giocattile e buona visione di gioco. Allenamento due volte a settimana.',
      location: 'San Remo, Imperiale',
      contractType: 'Part-time',
      experienceLevel: 3,
      matchScore: 85,
      requiredCertifications: ['Patente Calcio'],
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
      isEliteRole: false,
    ),
    OfferModel(
      id: '2',
      teamName: 'Basket Percorso Elite',
      teamLogoUrl: '',
      sport: 'Basket',
      position: 'Power Forward',
      description: 'Squadra professionistica in cerca di un power forward con ottima forza fisica. Si cerca giocatore con esperienza in lega regionale o superiore.',
      location: 'Genova, La Spezia',
      contractType: 'Full-time',
      experienceLevel: 4,
      matchScore: 92,
      requiredCertifications: ['Patente Basket', 'Corso antinfortunistica'],
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
      isEliteRole: true,
    ),
    OfferModel(
      id: '3',
      teamName: 'Volley Riviera',
      teamLogoUrl: '',
      sport: 'Volley',
      position: 'Schiaccio',
      description: 'Cercasi schiaccio per la nostra squadra ambiziosa. Si richiede ottima resistenza fisica e reattività.',
      location: 'Ventimiglia',
      contractType: 'Part-time',
      experienceLevel: 2,
      matchScore: 78,
      requiredCertifications: ['Patente Volley'],
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
      isEliteRole: false,
    ),
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar con logo e icone
      appBar: _buildAppBar(context),
      
      // Body con feed
      body: _buildFeed(),
      
      // Bottom Navigation
      bottomNavigationBar: _buildBottomNav(),
      
      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Apri creazione offerta
        },
        backgroundColor: primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: surfaceBlack,
      foregroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          // Logo MatchApp
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.sports, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Text(
            'MatchApp',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
      actions: [
        // Ricerca
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            // TODO: Apri schermata ricerca
          },
        ),
        // notifiche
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

  Widget _buildFeed() {
    return RefreshIndicator(
      onRefresh: () async {
        // TODO: Ricarica feed
        setState(() {
          // Simula refresh
        });
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: EdgeInsets.symmetric(vertical: spacingLg),
        itemCount: _offers.length + 1, // +1 per header
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildFeedHeader();
          }
          
          final offer = _offers[index - 1];
          return OfferCard(
            offer: offer,
            onTap: () {
              // TODO: Vai a dettagli offerta
            },
          );
        },
      ),
    );
  }

  Widget _buildFeedHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacingLg, vertical: spacingMd),
      child: Row(
        children: [
          Text(
            'Opportunità per te',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Spacer(),
          if (widget.user.isElite || widget.user.role == 'Operatore')
            const VerifiedBadge(isVerified: true),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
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
          icon: Icon(Icons.chat_outlined),
          activeIcon: Icon(Icons.chat),
          label: 'Messaggi',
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