import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';

import 'unified_home_screen.dart';

class AthleteRoleScreen extends StatefulWidget {
  final UserModel? user;

  const AthleteRoleScreen({super.key, this.user});

  static Route<Route> route({required UserModel user}) {
    return MaterialPageRoute(
      builder: (context) => AthleteRoleScreen(user: user),
      settings: RouteSettings(arguments: user),
    );
  }

  @override
  State<AthleteRoleScreen> createState() => _AthleteRoleScreenState();
}

class _AthleteRoleScreenState extends State<AthleteRoleScreen> {
  String? selectedPosition;
  DominantHand? selectedHand;

  // Map of sport to available positions
  final Map<String, List<String>> sportPositions = {
    'Calcio': ['Portiere', 'Difensore', 'Centrocampista', 'Attaccante'],
    'Basket': ['Playmaker', 'Guardia', 'Ala Piccola', 'Ala Grande', 'Centro'],
    'Volley': ['Palleggiatore', 'Schiacciatore', 'Centrale', 'Opposto', 'Libero'],
    'Tennis': ['Singolarista', 'Doppiista', 'Universale'],
  };

  @override
  void initState() {
    super.initState();
    // Initialize from passed user if available
    if (widget.user != null) {
      selectedPosition = widget.user!.playerPosition;
      selectedHand = widget.user!.dominantHand;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get sport from user or use default
    final sport = widget.user?.sport ?? 'Calcio';
    final positions = sportPositions[sport] ?? ['Giocatore Universale'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('Dettagli Atleta'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(spacingXl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(spacingMd),
              color: canvasParchment,
              child: Row(
                children: [
                  const Icon(Icons.sports_kabaddi, size: 40, color: primary),
                  const SizedBox(width: spacingMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sport: $sport',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Specifica il tuo ruolo nel campo e la preferenza di mano/piede.',
                          style: TextStyle(color: inkMuted80, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: spacingXl),

            // Position selection
            Text(
              'Ruolo specifico nello sport',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Wrap(
              spacing: spacingSm,
              runSpacing: spacingSm,
              children: positions.map((pos) {
                final isSelected = selectedPosition == pos;
                return ChoiceChip(
                  label: Text(pos),
                  selected: isSelected,
                  selectedColor: primary.withValues(alpha: 0.15),
                  backgroundColor: canvas,
                  labelStyle: TextStyle(
                    color: isSelected ? primary : ink,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      selectedPosition = selected ? pos : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: spacingXl),

            // Handedness selection
            Text(
              'Mancino, Destrorso o Entrambi?',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Wrap(
              spacing: spacingSm,
              children: DominantHand.values.map((hand) {
                final isSelected = selectedHand == hand;
                return ChoiceChip(
                  label: Text(hand.displayName),
                  selected: isSelected,
                  selectedColor: primary.withValues(alpha: 0.15),
                  backgroundColor: canvas,
                  labelStyle: TextStyle(
                    color: isSelected ? primary : ink,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      selectedHand = selected ? hand : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: spacingXXl),

            // Complete registration button
            buildPrimaryPill(
              onPressed: (selectedPosition != null && selectedHand != null)
                  ? () {
                      final updatedUser = widget.user!.copyWith(
                        playerPosition: selectedPosition,
                        dominantHand: selectedHand,
                      );
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => UnifiedHomeScreen(user: updatedUser),
                        ),
                      );
                    }
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seleziona sia il ruolo che la lateralità (mano/piede)'),
                        ),
                      );
                    },
              child: const Text('Completa Profilo Atleta'),
            ),
          ],
        ),
      ),
    );
  }
}
