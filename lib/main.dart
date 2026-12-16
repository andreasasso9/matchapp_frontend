import 'package:material_ui/material_ui.dart';
import 'theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MatchApp',
      theme: appleTheme(),
      home: const OpeningScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/registration': (context) => const RegistrationScreen(),
      },
    );
  }
}

// --- Opening Screen (custom, no FlutterLogin) ---

class OpeningScreen extends StatelessWidget {
  const OpeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('MatchApp'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(spacingXl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App logo/brand area
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(spacingXXl),
                color: canvasParchment,
                child: const Icon(
                  Icons.sports,
                  size: 80,
                  color: primary,
                ),
              ),
              const SizedBox(height: spacingXXl),

              // Title
              Text(
                'Trova il tuo team',
                style: Theme.of(context).textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: spacingSm),

              // Subtitle
              Text(
                'Unisciti alla community del recruiting tecnico sportivo',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: spacingLg),

              // Primary pill: Registrati
              buildPrimaryPill(
                onPressed: () {
                  Navigator.of(context).pushNamed('/registration');
                },
                child: const Text('Registrati'),
              ),
              const SizedBox(height: spacingSm),

              // Secondary pill: Login
              buildSecondaryPill(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LoginFormScreen()),
                  );
                },
                child: const Text('Login'),
              ),
              const SizedBox(height: spacingLg),

              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(color: dividerSoft, thickness: 1),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacingSm),
                    child: Text(
                      'oppure',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  Expanded(
                    child: Divider(color: dividerSoft, thickness: 1),
                  ),
                ],
              ),
              const SizedBox(height: spacingLg),

              // Social auth buttons (pearl capsules)
              buildPearlCapsule(
                onPressed: () {
                  // TODO: Continue with Google
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.share, size: 20, color: inkMuted80),
                    SizedBox(width: 8),
                    Text('Continua con Google'),
                  ],
                ),
              ),
              const SizedBox(height: spacingSm),
              buildPearlCapsule(
                onPressed: () {
                  // TODO: Continue with Apple
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.apple, size: 20, color: inkMuted80),
                    SizedBox(width: 8),
                    Text('Continua con Apple'),
                  ],
                ),
              ),
              const Spacer(),

              // Footer links
              Text(
                'Già un membro?',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: spacingXs),
              buildDarkUtility(
                onPressed: () {
                  // Already on opening/login screen
                },
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Login Form Screen (custom, no FlutterLogin) ---

class LoginFormScreen extends StatelessWidget {
  const LoginFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('Login'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(spacingXl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Benvenuto indietro',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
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
                  hintText: 'Inserisci la tua password',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: spacingLg),

            // Login button (primary pill)
            buildPrimaryPill(
              onPressed: () {
                final user = UserModel(
                  name: 'Mario Rossi',
                  email: emailController.text,
                  sport: 'Calcio',
                  role: 'Giocatore',
                );
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => HomeScreen(user: user)),
                );
              },
              child: const Text('Accedi'),
            ),
            const SizedBox(height: spacingLg),

            // Register link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Non hai un account?',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(width: spacingXs),
                buildDarkUtility(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/registration');
                  },
                  child: const Text('Registrati'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --- Registration Screen ---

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
  String? selectedRole;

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
                _buildRolePill('Giocatore', Icons.person, Colors.green),
                _buildRolePill('Operatore', Icons.business, Colors.blue),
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
                  final user = UserModel(
                    name: nameController.text,
                    email: emailController.text,
                    sport: selectedSport!,
                    role: selectedRole!,
                  );
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => HomeScreen(user: user)),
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
    final isSelected = selectedRole == label;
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
      onSelected: (selected) => setState(() => selectedRole = selected ? label : null),
    );
  }
}

class UserModel {
  final String name;
  final String email;
  final String sport;
  final String role;

  UserModel({required this.name, required this.email, required this.sport, required this.role});
}

// --- Home Screen ---
class HomeScreen extends StatelessWidget {
  final UserModel user;
  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: Text('Benvenuto, ${user.name}'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(spacingLg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Sei loggato come: ${user.role}', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: spacingMd),
              Text('Sport preferito: ${user.sport}', style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Job Offers Screen ---

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('Offerte di lavoro'),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(spacingSm),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: spacingLg,
          mainAxisSpacing: spacingSection,
          childAspectRatio: 0.85,
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          final isDark = index % 2 == 1;
          return productTile(
            isDark: isDark,
            child: Card(
              color: isDark ? surfaceTile2 : canvas,
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: EdgeInsets.all(spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 100,
                      width: double.infinity,
                      color: isDark ? surfaceTile1 : surfaceTile2,
                      margin: EdgeInsets.only(bottom: spacingLg),
                    ),
                    Text(
                      'Offerta calcio',
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      'Position: Midfielder',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: spacingXs),
                    buildSecondaryPill(
                      onPressed: () {
                        // TODO: View offer details
                      },
                      child: const Text('Visualizza'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}