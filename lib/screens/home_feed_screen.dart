// Home Feed Screen - Schermata principale con feed di offerte
// Basata sui template News UI Flutter UI Kit e AirBnB Redesign UI Kit

import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../models/user_model.dart';
import '../theme.dart';
import '../widgets/offer_card.dart';
import '../widgets/create_offer_dialog.dart';
import 'screens.dart';

/// Schermata principale con feed delle offerte di lavoro
/// Design: lista verticale di card con immagini (News UI)
/// Navigazione: Bottom Navigation (AirBnB pattern)
class HomeFeedScreen extends StatefulWidget {
  final UserModel user;
  final bool showBottomNav;

  const HomeFeedScreen({super.key, required this.user, this.showBottomNav = true});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  
  // Lista per le offerte preferite
  final Set<String> _favoriteOffers = {};
  
  // Dati fittizi per il feed - in produzione proviene dall'API
  final List<OfferModel> _offers = [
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
      resizeToAvoidBottomInset: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // App Bar con logo e icone
      //appBar: _buildAppBar(context),
      
      // Body cambia in base alla selezione
      body: _buildCurrentTab(),
      
      // Bottom Navigation
      bottomNavigationBar: widget.showBottomNav ? _buildBottomNav() : null,
      
      // Floating Action Button - solo per la tab "Offerte" (index 1)
      floatingActionButton: _selectedIndex == 1 ? FloatingActionButton(
              onPressed: () async {
                final newOffer = await showCreateOfferSheet(context);
                if (newOffer != null) {
                  setState(() {
                    _offers.insert(0, newOffer);
                  });
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Offerta pubblicata con successo!'),
                        backgroundColor: primary,
                      ),
                    );
                  }
                }
              },
              backgroundColor: primary,
              elevation: 8,
              child: const Icon(Icons.add, color: Colors.black),
            ) : null,
          
    );
  }

  Widget _buildCurrentTab() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeDashboard();
      case 1:
        return _buildFeed();
      case 2:
        return const MessagesScreen();
      case 3:
        return ProfileScreen(user: widget.user);
      default:
        return _buildHomeDashboard();
    }
  }

  Widget _buildHomeDashboard() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: primary,
                child: Text(
                  widget.user.name[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              SizedBox(width: spacingMd),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ciao, ${widget.user.name}!',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    widget.user.role.displayName,
                    style: TextStyle(color: inkMuted80),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: spacingLg),
          Text(
            'Panoramica',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: spacingMd),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(spacingMd),
                    child: Column(
                      children: [
                        Text(
                          '${_offers.length}',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('Offerte ricevute', textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: spacingMd),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(spacingMd),
                    child: Column(
                      children: [
                        Text(
                          '88%',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('Match Score medio', textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: spacingMd),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(spacingMd),
                    child: Column(
                      children: [
                        Text(
                          '12',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('Visualizzazioni profilo', textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SearchScreen(),
              ),
            );
          },
        ),
        // Preferiti
        IconButton(
          icon: const Icon(Icons.bookmark),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoritesScreen(
                  favorites: _offers.where((offer) => _favoriteOffers.contains(offer.id)).toList(),
                ),
              ),
            );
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
          final isFavorite = _favoriteOffers.contains(offer.id);
          return OfferCard(
            offer: offer,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OfferDetailScreen(
                    offer: offer,
                    isFavorite: isFavorite,
                    onFavoriteToggle: () {
                      setState(() {
                        if (_favoriteOffers.contains(offer.id)) {
                          _favoriteOffers.remove(offer.id);
                        } else {
                          _favoriteOffers.add(offer.id);
                        }
                      });
                    },
                  ),
                ),
              );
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
          if (widget.user.isElite || widget.user.role == UserRole.operator)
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