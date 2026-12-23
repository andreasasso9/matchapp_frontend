import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../theme.dart';

/// Modal BottomSheet per la creazione di un'offerta di lavoro
class CreateOfferSheet extends StatefulWidget {
  const CreateOfferSheet({super.key});

  @override
  State<CreateOfferSheet> createState() => _CreateOfferSheetState();
}

class _CreateOfferSheetState extends State<CreateOfferSheet> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _positionController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  String _selectedSport = 'Calcio';
  String _selectedContractType = 'Part-time';
  double _experienceLevel = 3;
  bool _isEliteRole = false;

  final List<String> _sports = ['Calcio', 'Basket', 'Volley', 'Tennis'];
  final List<String> _contractTypes = ['Part-time', 'Full-time', 'A progetto', 'Stagionale'];

  @override
  void dispose() {
    _teamNameController.dispose();
    _positionController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newOffer = OfferModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        teamName: _teamNameController.text.trim(),
        teamLogoUrl: '',
        sport: _selectedSport,
        position: _positionController.text.trim(),
        description: _descriptionController.text.trim(),
        location: _locationController.text.trim(),
        contractType: _selectedContractType,
        experienceLevel: _experienceLevel.toInt(),
        matchScore: 85.0,
        requiredCertifications: const ['Certificazione base'],
        postedDate: DateTime.now(),
        isEliteRole: _isEliteRole,
      );

      Navigator.of(context).pop(newOffer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.all(spacingLg),
        decoration: const BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.vertical(top: Radius.circular(roundedMd)),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: inkMuted40,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Pubblica Nuova Offerta',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                
                // Nome Squadra / Società
                TextFormField(
                  controller: _teamNameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome Squadra / Società *',
                    hintText: 'es. FC San Remo',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Inserisci il nome della squadra';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Posizione
                TextFormField(
                  controller: _positionController,
                  decoration: const InputDecoration(
                    labelText: 'Posizione / Ruolo *',
                    hintText: 'es. Centrocampista',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Inserisci la posizione cercata';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Sport e Contratto (Row)
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedSport,
                        decoration: const InputDecoration(labelText: 'Sport'),
                        items: _sports.map((sport) {
                          return DropdownMenuItem(
                            value: sport,
                            child: Text(sport),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedSport = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedContractType,
                        decoration: const InputDecoration(labelText: 'Contratto'),
                        items: _contractTypes.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedContractType = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Luogo
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'Luogo / Città *',
                    hintText: 'es. Genova, Liguria',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Inserisci la città';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Descrizione
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Descrizione dell\'offerta *',
                    hintText: 'Dettagli sugli allenamenti, requisiti, ecc.',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Inserisci una descrizione';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Livello Esperienza Slider
                Text(
                  'Livello Esperienza Richiesto: ${_experienceLevel.toInt()} / 5',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Slider(
                  value: _experienceLevel,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _experienceLevel.toInt().toString(),
                  onChanged: (val) => setState(() => _experienceLevel = val),
                ),

                // Role Elite Switch
                SwitchListTile(
                  title: const Text('Offerta ELITE'),
                  subtitle: const Text('Calcola il Match Score avanzato per i candidati'),
                  value: _isEliteRole,
                  onChanged: (val) => setState(() => _isEliteRole = val),
                ),
                const SizedBox(height: 16),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: buildPrimaryPill(
                    onPressed: _submitForm,
                    child: const Text('Pubblica Offerta'),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper function per mostrare il bottom sheet
Future<OfferModel?> showCreateOfferSheet(BuildContext context) {
  return showModalBottomSheet<OfferModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const CreateOfferSheet(),
  );
}
