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
                // TODO: Validate credentials and navigate to profile
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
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

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    String? selectedSport;
    String? selectedRole;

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
                _buildSportPill(context, 'Calcio', Icons.sports_soccer, selectedSport, Colors.blue, (val) => selectedSport = val),
                _buildSportPill(context, 'Basket', Icons.sports_basketball, selectedSport, Colors.orange, (val) => selectedSport = val),
                _buildSportPill(context, 'Volley', Icons.sports_volleyball, selectedSport, Colors.green, (val) => selectedSport = val),
                _buildSportPill(context, 'Tennis', Icons.sports_tennis, selectedSport, Colors.purple, (val) => selectedSport = val),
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
                _buildRolePill(context, 'Giocatore', Icons.person, selectedRole, Colors.green, (val) => selectedRole = val),
                _buildRolePill(context, 'Operatore', Icons.business, selectedRole, Colors.blue, (val) => selectedRole = val),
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
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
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

  Widget _buildSportPill(
    BuildContext context,
    String label,
    IconData icon,
    String? selectedValue,
    Color color,
    void Function(String?) onChanged,
  ) {
    final isSelected = selectedValue == label;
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
      onSelected: (selected) => onChanged(selected ? label : null),
    );
  }

  Widget _buildRolePill(
    BuildContext context,
    String label,
    IconData icon,
    String? selectedValue,
    Color color,
    void Function(String?) onChanged,
  ) {
    final isSelected = selectedValue == label;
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
      onSelected: (selected) => onChanged(selected ? label : null),
    );
  }
}

// --- User Profile Screen ---

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: surfaceBlack,
        foregroundColor: Colors.white,
        title: const Text('Il mio profilo'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            productTileLight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: surfacePearl,
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          'https://picsum.photos/seed/profile/200/200',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: spacingLg),
                  Text(
                    'Mario Rossi',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: spacingXs),
                  Text(
                    'Centrocampista',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: inkMuted80,
                        ),
                  ),
                  const SizedBox(height: spacingXs),
                  Text(
                    'USD Calcio - Divisione Dilettanti',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: inkMuted80,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: spacingXXl),
            _buildProfileSection(
              context,
              'Dati anagrafici',
              [
                _buildInfoRow(context, 'Nome completo', 'Mario Rossi'),
                _buildInfoRow(context, 'Data nascita', '28/03/1995'),
                _buildInfoRow(context, 'Luogo nascita', 'Roma, Italia'),
              ],
            ),
            const SizedBox(height: spacingXXl),
            _buildProfileSection(
              context,
              'Dati sportivi',
              [
                _buildInfoRow(context, 'Ruolo', 'Centrocampista'),
                _buildInfoRow(context, 'Squadra', 'USD Calcio'),
                _buildInfoRow(context, 'Anni esperienza', '8'),
              ],
            ),
            const SizedBox(height: spacingXXl),
            _buildProfileSection(
              context,
              'Certificazioni',
              [
                _buildInfoRow(context, 'Attestato Basi', 'In corso'),
                _buildInfoRow(context, 'Cert. Primo Soccorso', '2024'),
                _buildInfoRow(context, 'Licenza Allenatore', 'Base'),
              ],
            ),
            const SizedBox(height: spacingXXl),
            Row(
              children: [
                Expanded(
                  child: buildDarkUtility(
                    onPressed: () {
                      // TODO: Edit profile
                    },
                    child: const Text('Modifica'),
                  ),
                ),
                const SizedBox(width: spacingSm),
                Expanded(
                  child: buildPrimaryPill(
                    onPressed: () {
                      // TODO: Delete account
                    },
                    child: const Text('Rimuovi account'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: spacingLg),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(
    BuildContext context,
    String title,
    List<Widget> rows,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: spacingSm),
        ...rows,
      ],
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: spacingXs),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: ink,
                  ),
            ),
          ),
        ],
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