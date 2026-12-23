import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../models/models.dart';
import 'main_screen.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                // Simula login con ruolo basato sull'email
                String roleStr = 'operator'; // default
                if (emailController.text.contains('@society')) {
                  roleStr = 'society';
                } else if (emailController.text.contains('@operator')) {
                  roleStr = 'operator';
                } else {
                  roleStr = 'athlete';
                }
                
                final user = UserModel(
                  name: 'Mario',
                  surname: 'Rossi',
                  email: emailController.text,
                  sport: 'Calcio',
                  role: UserRole.values.firstWhere(
                    (r) => r.displayName == roleStr,
                    orElse: () => UserRole.operator,
                  ),
                );
                
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                      builder: (_) => _getScreenForRole(user.role, user: user)),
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
                    Navigator.of(context).pop();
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
  
  Widget _getScreenForRole(UserRole role, {required UserModel user}) {
    return MainScreen(user: user);
  }
}