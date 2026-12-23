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

  /// Mostra un foglio per creare una nuova offerta
  Future<void> _showCreateOfferSheet() async {
    final _formKey = GlobalKey<FormState>();
    final _teamNameController = TextEditingController();
    final _sportController = TextEditingController();
    final _positionController = TextEditingController();
    final _descriptionController = TextEditingController();
    final _locationController = TextEditingController();
    final _contractTypeController = TextEditingController();
    final _experienceLevelController = TextEditingController();
    final _certificationsController = TextEditingController();
    bool _isEliteRole = false;

    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Crea Nuova Offerta'),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _teamNameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome Squadra',
                    hintText: 'Es. FC San Remo',
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Obbligatorio' : null,
                ),
                TextFormField(
                  controller: _sportController,
                  decoration: const InputDecoration(
                    labelText: 'Sport',
                    hintText: 'Es. Calcio',
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Obbligatorio' : null,
                ),
                TextFormField(
                  controller: _positionController,
                  decoration: const InputDecoration(
                    labelText: 'Posizione',
                    hintText: 'Es. Centrocampista',
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Obbligatorio' : null,
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Descrizione',
                    hintText: 'Descrizione dettagliata dell\'offerta',
                  ),
                  maxLines: 3,
                  validator: (value) => value == null || value.isEmpty ? 'Obbligatorio' : null,
                ),
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'Luogo',
                    hintText: 'Es. San Remo, Imperiale',
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Obbligatorio' : null,
                ),
                TextFormField(
                  controller: _contractTypeController,
                  decoration: const InputDecoration(
                    labelText: 'Tipo Contratto',
                    hintText: 'Es. Part-time, Full-time (opzionale)',
                  ),
                ),
                TextFormField(
                  controller: _experienceLevelController,
                  decoration: const InputDecoration(
                    labelText: 'Livello Esperienza (1-5)',
                    hintText: 'Es. 3',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return null;
                    final level = int.tryParse(value);
                    if (level == null || level < 1 || level > 5) return 'Deve essere tra 1 e 5';
                    return null;
                  },
                ),
                TextFormField(
                  controller: _certificationsController,
                  decoration: const InputDecoration(
                    labelText: 'Certificazioni (separate con virgola)',
                    hintText: 'Es. Patente Calcio, Corso antinfortunistica',
                  ),
                ),
                SwitchListTile(
                  title: const Text('Ruolo Elite'),
                  value: _isEliteRole,
                  onChanged: (bool value) {},
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final newOffer = OfferModel(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  teamName: _teamNameController.text,
                  teamLogoUrl: '', // TODO: Aggiungere caricamento logo
                  sport: _sportController.text,
                  position: _positionController.text,
                  description: _descriptionController.text,
                  location: _locationController.text,
                  contractType: _contractTypeController.text.isNotEmpty ? _contractTypeController.text : null,
                  experienceLevel: _experienceLevelController.text.isNotEmpty ? int.parse(_experienceLevelController.text) : null,
                  matchScore: null, // Verrà calcolato successivamente
                  requiredCertifications: _certificationsController.text.isNotEmpty
                      ? _certificationsController.text.split(',').map((c) => c.trim()).where((c) => c.isNotEmpty).toList()
                      : [],
                  postedDate: DateTime.now(),
                  isEliteRole: _isEliteRole,
                );

                // TODO: Inviare al backend o salvare localmente
                // Per ora chiudiamo il dialog e aggiungiamo alla lista locale
                if (!mounted) return;
                Navigator.of(context).pop();
                if (mounted) {
                  setState(() {
                    _offers.insert(0, newOffer);
                  });
                }
              }
            },
            child: const Text('Pubblica'),
          ),
        ],
      ),
    );
  }

  bool _shouldShowFab(int index) {
    // Mostra FAB solo quando si è nella tab "Offerte" (index 1)
    // e per ruoli che possono pubblicare offerte (operatori e società)


    // FAB visibile solo per operatori e società nella tab Offerte
    return widget.user.role == UserRole.operator ||
        widget.user.role == UserRole.society;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _shouldShowFab(_selectedIndex) ? FloatingActionButton(
        onPressed: () {
          _showCreateOfferSheet();
        },
        backgroundColor: primary,
        elevation: 8,
        child: const Icon(Icons.add, color: Colors.black),
      ) : null,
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