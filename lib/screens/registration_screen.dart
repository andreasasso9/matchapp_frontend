import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../models/models.dart';
import 'main_screen.dart';

enum RegistrationRole {
  athlete('Atleta'),
  operator('Operatore'),
  society('Società');

  final String displayName;
  const RegistrationRole(this.displayName);
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  // Step 1: Role selection
  RegistrationRole? selectedRole;
  // Step 1: Sport selection
  String? selectedSport;
  // Step 2: Athlete-specific fields
  String? athleteName;
  String? athleteSurname;
  double? athleteWeight;
  double? athleteHeight;
  DominantHand? athleteDominantHand;
  String? athletePosition;
  // Step 2: Operator-specific fields
  String? operatorName;
  String? operatorSurname;
  // Step 2: Society-specific fields
  String? societyName;
  // Step 3: Credentials
  String? email;
  String? password;

  // Sport options always available
  static const List<String> _allSports = [
    'Calcio',
    'Basket',
    'Volley',
    'Tennis',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('Registrati'),
        automaticallyImplyLeading: false,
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
              child: const Icon(
                Icons.sports,
                size: 60,
                color: primary,
              ),
            ),
            const SizedBox(height: spacingXXl),
            Text(
              'Crea il tuo account',
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: spacingSm),
            Text(
              'Unisciti alla community del recruiting tecnico sportivo',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: spacingLg),

            // =========================================
            // STEP 1: Role + Sport Selection
            // =========================================
            Text(
              'Prima di procedere, seleziona il tuo ruolo e lo sport',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),

            // Role selection
            _buildRoleSelection(),
            const SizedBox(height: spacingLg),

            // Sport selection (shown after role is selected)
            if (selectedRole != null) ...[
              Text(
                'Sport principale',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: spacingXs),
              Wrap(
                spacing: spacingSm,
                children: [
                  for (var sport in _allSports)
                    _buildSportPill(sport, _getSportIcon(sport), _getSportColor(sport)),
                ],
              ),
              const SizedBox(height: spacingLg),
            ],

            // =========================================
            // STEP 2: Role-specific fields
            // =========================================
            if (selectedRole == RegistrationRole.athlete) ..._athleteFields(),
            if (selectedRole == RegistrationRole.operator) ..._operatorFields(),
            if (selectedRole == RegistrationRole.society) ..._societyFields(),

            const SizedBox(height: spacingLg),

            // =========================================
            // STEP 3: Email and Password
            // =========================================
            Text(
              'Email',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Container(
              decoration: BoxDecoration(
                color: canvas,
                borderRadius: BorderRadius.circular(roundedPill),
                border: Border.all(color: dividerSoft),
              ),
              child: TextField(
                controller: TextEditingController(text: email ?? ''),
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'mario.rossi@example.com',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            Text(
              'Password',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Container(
              decoration: BoxDecoration(
                color: canvas,
                borderRadius: BorderRadius.circular(roundedPill),
                border: Border.all(color: dividerSoft),
              ),
              child: TextField(
                controller: TextEditingController(text: password ?? ''),
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Inserisci una password',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            // Register button
            buildPrimaryPill(
              onPressed: () {
                // Validate all required fields
                if (selectedRole == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Seleziona un ruolo')),
                  );
                  return;
                }
                if (selectedSport == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Seleziona uno sport')),
                  );
                  return;
                }
                if (email == null || email!.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Inserisci l\'email')),
                  );
                  return;
                }
                if (password == null || password!.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Inserisci la password')),
                  );
                  return;
                }

                // Build user model based on role
                UserModel user;
                if (selectedRole == RegistrationRole.athlete) {
                  user = UserModel(
                    name: athleteName ?? '',
                    surname: athleteSurname ?? '',
                    email: email!,
                    sport: selectedSport!,
                    role: UserRole.athlete,
                    weight: athleteWeight,
                    height: athleteHeight,
                    dominantHand: athleteDominantHand,
                    playerPosition: athletePosition != null && athletePosition!.isNotEmpty ? athletePosition : null,
                  );
                } else if (selectedRole == RegistrationRole.operator) {
                  user = UserModel(
                    name: operatorName ?? '',
                    surname: operatorSurname ?? '',
                    email: email!,
                    sport: selectedSport!,
                    role: UserRole.operator,
                  );
                } else if (selectedRole == RegistrationRole.society) {
                  user = UserModel(
                    name: societyName ?? '',
                    surname: '',
                    email: email!,
                    sport: selectedSport!,
                    role: UserRole.society,
                  );
                } else {
                  return;
                }

                // Navigate based on role
                if (selectedRole == RegistrationRole.athlete) {
                  // For athlete role, redirect to the role selection screen for position and handedness
                  Navigator.of(context).pushNamed(
                    '/athlete_role',
                    arguments: user,
                  );
                } else {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => MainScreen(user: user)),
                  );
                }
              },
              child: const Text('Registrati'),
            ),
            const SizedBox(height: spacingLg),

            // Login link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Hai già un account?',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(width: spacingXs),
                buildDarkUtility(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Role selection pills
  Widget _buildRoleSelection() {
    return Wrap(
      spacing: spacingSm,
      children: [
        _buildRolePill('Atleta', Icons.person, Colors.green),
        _buildRolePill('Operatore', Icons.business, Colors.blue),
        _buildRolePill('Società', Icons.groups, Colors.orange),
      ],
    );
  }

  Widget _buildRolePill(String label, IconData icon, Color color) {
    final isSelected = selectedRole?.displayName == label;
    return FilterChip(
      selected: isSelected,
      selectedColor: color.withValues(alpha: 0.1),
      backgroundColor: canvas,
      padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 8),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? color : inkMuted80),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? color : ink,
                ),
          ),
        ],
      ),
      onSelected: (selected) =>
          setState(() => selectedRole = selected ? RegistrationRole.values.firstWhere((r) => r.displayName == label, orElse: () => RegistrationRole.athlete) : null),
    );
  }

  // Sport pill builder
  IconData _getSportIcon(String sport) {
    switch (sport) {
      case 'Calcio': return Icons.sports_soccer;
      case 'Basket': return Icons.sports_basketball;
      case 'Volley': return Icons.sports_volleyball;
      case 'Tennis': return Icons.sports_tennis;
      default: return Icons.sports;
    }
  }

  Color _getSportColor(String sport) {
    switch (sport) {
      case 'Calcio': return Colors.blue;
      case 'Basket': return Colors.orange;
      case 'Volley': return Colors.green;
      case 'Tennis': return Colors.purple;
      default: return Colors.grey;
    }
  }

  Widget _buildSportPill(String label, IconData icon, Color color) {
    final isSelected = selectedSport == label;
    return FilterChip(
      selected: isSelected,
      selectedColor: color.withValues(alpha: 0.1),
      backgroundColor: canvas,
      padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 8),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? color : inkMuted80),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? color : ink,
                ),
          ),
        ],
      ),
      onSelected: (selected) => setState(() => selectedSport = selected ? label : null),
    );
  }

  // =========================================
  // ATHLETE SPECIFIC FIELDS
  // =========================================
  List<Widget> _athleteFields() {
    return [
      Text(
        'Dati atleta',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      // Name
      Text(
        'Nome',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          onChanged: (value) => setState(() => athleteName = value),
          decoration: const InputDecoration(
            hintText: 'Mario',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingXs),
      // Surname
      Text(
        'Cognome',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          onChanged: (value) => setState(() => athleteSurname = value),
          decoration: const InputDecoration(
            hintText: 'Rossi',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingXs),
      // Weight
      Text(
        'Peso (kg)',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          keyboardType: TextInputType.number,
          onChanged: (value) {
            final v = double.tryParse(value);
            setState(() => athleteWeight = v);
          },
          decoration: const InputDecoration(
            hintText: '75',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingXs),
      // Height
      Text(
        'Altezza (cm)',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          keyboardType: TextInputType.number,
          onChanged: (value) {
            final v = double.tryParse(value);
            setState(() => athleteHeight = v);
          },
          decoration: const InputDecoration(
            hintText: '180',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingXs),
      // Dominant hand
      Text(
        'Piede dominante',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Wrap(
        spacing: spacingSm,
        children: [
          _buildHandPill('Destro', Icons.directions_run, Colors.blue),
          _buildHandPill('Mancino', Icons.remove_circle, Colors.red),
          _buildHandPill('Entrambi', Icons.rotate_left, Colors.green),
        ],
      ),
      const SizedBox(height: spacingXs),
      // Position (only for football, basketball, volleyball)
      ... _isPositionSport(selectedSport) ? [_positionField()] : [],
      const SizedBox(height: spacingLg),
    ];
  }

  Widget _buildHandPill(String label, IconData icon, Color color) {
    final isSelected = athleteDominantHand?.displayName == label;
    return FilterChip(
      selected: isSelected,
      selectedColor: color.withValues(alpha: 0.1),
      backgroundColor: canvas,
      padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 8),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? color : inkMuted80),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? color : ink,
                ),
          ),
        ],
      ),
      onSelected: (selected) =>
          setState(() => athleteDominantHand =
              selected ? DominantHand.values.firstWhere((h) => h.displayName == label, orElse: () => DominantHand.right) : null),
    );
  }

  Widget _positionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ruolo/sport',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: spacingXs),
        Text(
          'Inserisci il tuo ruolo (es. attaccante, portiere) se hai scelto calcio, basket o volley',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: spacingXs),
        Container(
          decoration: BoxDecoration(
            color: canvas,
            borderRadius: BorderRadius.circular(roundedPill),
            border: Border.all(color: dividerSoft),
          ),
          child: TextField(
            onChanged: (value) => setState(() => athletePosition = value),
            decoration: const InputDecoration(
              hintText: 'es. Attaccante',
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  bool _isPositionSport(String? sport) {
    if (sport == null) return false;
    final lower = sport.toLowerCase();
    return lower == 'calcio' || lower == 'basket' || lower == 'volley';
  }

  // =========================================
  // OPERATOR SPECIFIC FIELDS
  // =========================================
  List<Widget> _operatorFields() {
    return [
      Text(
        'Dati operatore',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      // Name
      Text(
        'Nome',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          onChanged: (value) => setState(() => operatorName = value),
          decoration: const InputDecoration(
            hintText: 'Mario',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingXs),
      // Surname
      Text(
        'Cognome',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          onChanged: (value) => setState(() => operatorSurname = value),
          decoration: const InputDecoration(
            hintText: 'Rossi',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingLg),
    ];
  }

  // =========================================
  // SOCIETY SPECIFIC FIELDS
  // =========================================
  List<Widget> _societyFields() {
    return [
      Text(
        'Dati società',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      // Society name
      Text(
        'Nome società',
        style: Theme.of(context).textTheme.labelLarge,
      ),
      const SizedBox(height: spacingXs),
      Container(
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedPill),
          border: Border.all(color: dividerSoft),
        ),
        child: TextField(
          onChanged: (value) => setState(() => societyName = value),
          decoration: const InputDecoration(
            hintText: 'Nome della società',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
      const SizedBox(height: spacingLg),
    ];
  }
}