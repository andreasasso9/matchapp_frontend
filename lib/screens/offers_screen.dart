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
class OffersScreen extends StatefulWidget {
  final UserModel user;
  final bool showBottomNav;

  const OffersScreen({super.key, required this.user, this.showBottomNav = true});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(spacingLg),
        itemCount: _offers.length,
        itemBuilder: (context, index) {
          return OfferCard(
            offer: _offers[index],
            onTap: () {
              // Navigazione ai dettagli offerta
            },
          );
        },
      ),
      bottomNavigationBar: widget.showBottomNav
          ? BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cerca'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profilo'),
              ],
            )
          : null,
    );
  }
}