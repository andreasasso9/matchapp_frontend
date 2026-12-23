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
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? selectedSport;
  RegistrationRole? selectedRole;
  String? selectedPosition;
  DominantHand? selectedHand;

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

            // Name field
            Text(
              'Nome completo',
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
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Mario Rossi',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            // Email field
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
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'mario.rossi@example.com',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            // Password field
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
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Inserisci una password',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            // Sport selection
            Text(
              'Sport principale',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Wrap(
              spacing: spacingSm,
              children: [
                _buildSportPill('Calcio', Icons.sports_soccer, Colors.blue),
                _buildSportPill('Basket', Icons.sports_basketball, Colors.orange),
                _buildSportPill('Volley', Icons.sports_volleyball, Colors.green),
                _buildSportPill('Tennis', Icons.sports_tennis, Colors.purple),
              ],
            ),
            const SizedBox(height: spacingLg),

            // Role selection
            Text(
              'Il tuo ruolo',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: spacingXs),
            Wrap(
              spacing: spacingSm,
              children: [
                _buildRolePill('Atleta', Icons.person, Colors.green),
                _buildRolePill('Operatore', Icons.business, Colors.blue),
                _buildRolePill('Società', Icons.groups, Colors.orange),
              ],
            ),
            const SizedBox(height: spacingLg),

            // Terms and conditions
            Row(
              children: [
                Checkbox(
                  value: true,
                  activeColor: primary,
                  onChanged: (_) {},
                ),
                Expanded(
                  child: Text(
                    'Accetto i termini e le condizioni',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: spacingLg),

            // Register button
            buildPrimaryPill(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    emailController.text.isNotEmpty &&
                    passwordController.text.isNotEmpty &&
                    selectedSport != null &&
                    selectedRole != null) {
                  if (selectedRole == RegistrationRole.athlete) {
                    // For athlete role, redirect to the role selection screen for position and handedness
                    final user = UserModel(
                      name: nameController.text,
                      email: emailController.text,
                      sport: selectedSport!,
                      role: UserRole.athlete,
                    );
                    Navigator.of(context).pushNamed(
                      '/athlete_role',
                      arguments: user,
                    );
                  } else {
                    final user = UserModel(
                      name: nameController.text,
                      email: emailController.text,
                      sport: selectedSport!,
                      role: selectedRole!.userRole,
                    );
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (_) => _getScreenForRole(selectedRole!.userRole,
                              user: user)));
                  }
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

  Widget _getScreenForRole(UserRole role, {required UserModel user}) {
    return MainScreen(user: user);
  }
}

// Helper to convert RegistrationRole to UserRole
extension RegistrationRoleExtension on RegistrationRole {
  UserRole get userRole {
    switch (this) {
      case RegistrationRole.athlete:
        return UserRole.athlete;
      case RegistrationRole.operator:
        return UserRole.operator;
      case RegistrationRole.society:
        return UserRole.society;
    }
  }
}