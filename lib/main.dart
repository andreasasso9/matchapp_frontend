import 'package:material_ui/material_ui.dart';
import 'theme.dart';
import 'models/models.dart';
import 'screens/athlete_role_screen.dart';
import 'screens/login_form_screen.dart';
import 'screens/registration_screen.dart';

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
        '/login':(context) => const LoginFormScreen(),
        '/registration': (context) => const RegistrationScreen(),
        '/athlete_role': (context) => AthleteRoleScreen(
              user: ModalRoute.of(context)!.settings.arguments as UserModel,
            ),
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
                  Navigator.of(context).pushNamed('/login');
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