// Home Feed Screen - Schermata principale con feed di offerte
// Basata sui template News UI Flutter UI Kit e AirBnB Redesign UI Kit

import 'package:material_ui/material_ui.dart';

import '../models/offer_model.dart';
import '../models/user_model.dart';
import '../theme.dart';
import '../widgets/offer_card.dart';
import 'offer_detail_screen.dart';

/// Schermata principale con feed delle offerte di lavoro o lista giocatori
/// Design: diversa visualizzazione in base al ruolo utente
/// Navigazione: Bottom Navigation (AirBnB pattern)
class OffersScreen extends StatefulWidget {
  final UserModel user;
  final bool showBottomNav;

  const OffersScreen({
    super.key,
    required this.user,
    this.showBottomNav = true,
  });

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Non mostrare FAB per atleti nella tab Offerte
  }

  /// Mostra una lista di giocatori disponibili per operatori e società
  Widget _buildPlayerList() {
    // In una produzione reale, questi dati verrebbero dal backend/API
    // Per ora mostriamo un elenco di esempio con dati fittizi
    final playerList = [
      _buildPlayerCard(
        'Marco Rossi',
        'Centrocampista',
        'Calcio',
        'Genova',
        '28 anni',
        '85%',
      ),
      _buildPlayerCard(
        'Luca Bianchi',
        'Attaccante',
        'Calcio',
        'Milano',
        '24 anni',
        '78%',
      ),
      _buildPlayerCard(
        'Giulia Verdi',
        'Schiacciatrice',
        'Volley',
        'Roma',
        '26 anni',
        '92%',
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(spacingLg),
      itemCount: playerList.length,
      itemBuilder: (context, index) {
        return playerList[index];
      },
    );
  }

  Widget _buildPlayerCard(String name, String position, String sport,
      String location, String age, String matchScore) {
    return Card(
      margin: const EdgeInsets.only(bottom: spacingMd),
      child: Padding(
        padding: const EdgeInsets.all(spacingMd),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: primary.withValues(alpha: 0.15),
              child: Text(
                name[0].toUpperCase(),
                style: TextStyle(color: primary, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: spacingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: spacingXs),
                  Text(
                    'Posizione: $position',
                    style: TextStyle(color: inkMuted80, fontSize: 12),
                  ),
                  Text(
                    'Sport: $sport',
                    style: TextStyle(color: inkMuted80, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: spacingMd),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  age,
                  style: TextStyle(color: primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: spacingXs),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    matchScore,
                    style: TextStyle(
                      color: primary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Mostra il feed di offerte per atleti
  Widget _buildOffersFeed() {
    // Dati fittizi per il feed - in produzione proviene dall'API
    final List<OfferModel> offers = [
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
        description:
            'Squadra professionistica in cerca di un power forward con ottima forza fisica. Si cerca giocatore con esperienza in lega regionale o superiore.',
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
        description:
            'Cercasi schiaccio per la nostra squadra ambiziosa. Si richiede ottima resistenza fisica e reattività.',
        location: 'Ventimiglia',
        contractType: 'Part-time',
        experienceLevel: 2,
        matchScore: 78,
        requiredCertifications: ['Patente Volley'],
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
        isEliteRole: false,
      ),
    ];

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(spacingLg),
      itemCount: offers.length,
      itemBuilder: (context, index) {
        return OfferCard(
          offer: offers[index],
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OfferDetailScreen(
                  offer: offers[index],
                  isFavorite: false,
                  
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determina cosa mostrare in base al ruolo dell'utente
    if (widget.user.role == UserRole.athlete) {
      // Per atleti: mostra il feed di offerte delle squadre
      return Scaffold(
        floatingActionButton: null,
        body: _buildOffersFeed(),
        bottomNavigationBar: widget.showBottomNav
            ? BottomNavigationBar(
                currentIndex: _selectedIndex,
                onTap: (index) => setState(() => _selectedIndex = index),
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: 'Cerca',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: 'Profilo',
                  ),
                ],
              )
            : null,
      );
    } else {
      // Per operatori e società: mostra la lista di giocatori disponibili
      return Scaffold(
        floatingActionButton: null,
        body: _buildPlayerList(),
        bottomNavigationBar: widget.showBottomNav
            ? BottomNavigationBar(
                currentIndex: _selectedIndex,
                onTap: (index) => setState(() => _selectedIndex = index),
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Giocatori'),
                  BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profilo'),
                ],
              )
            : null,
      );
    }
  }
}