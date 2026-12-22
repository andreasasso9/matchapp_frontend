import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme.dart';
import '../widgets/verified_badge.dart';

class ProfileScreen extends StatelessWidget {
  final UserModel user;

  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilo'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: EdgeInsets.all(spacingLg),
        children: [
          // Profile header with avatar and role
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: primary,
                  child: Text(
                    user.name[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 40),
                  ),
                ),
                const SizedBox(height: spacingMd),
                Text(
                  user.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: spacingXs),
                Text(
                  'Ruolo: ${user.role.displayName}',
                  style: TextStyle(color: primary, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                if (user.playerPosition != null || user.dominantHand != null) ...[
                  const SizedBox(height: spacingXs),
                  if (user.playerPosition != null)
                    Text('Posizione: ${user.playerPosition}', style: const TextStyle(color: inkMuted80)),
                  if (user.dominantHand != null)
                    Text('Mano/Piede: ${user.dominantHand!.displayName}', style: const TextStyle(color: inkMuted80)),
                ],
                if (user.isElite)
                  const VerifiedBadge(isVerified: true),
              ],
            ),
          ),
          const SizedBox(height: spacingLg),

          // Role-specific profile sections
          _buildProfileSection(context),

          const Divider(),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(user.email),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Impostazioni'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    // Costruisce sezioni del profilo basate sul ruolo
    switch (user.role) {
      case UserRole.athlete:
        return _buildAthleteProfile(context);
      case UserRole.operator:
        return _buildOperatorProfile(context);
      case UserRole.society:
        return _buildSocietyProfile(context);
    }
  }

  Widget _buildAthleteProfile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dati Personali',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.person),
          title: const Text('Nome'),
          subtitle: Text(user.name),
        ),
        ListTile(
          leading: const Icon(Icons.sports),
          title: const Text('Sport'),
          subtitle: Text(user.sport),
        ),
        ListTile(
          leading: const Icon(Icons.star),
          title: const Text('Livello esperienza'),
          subtitle: user.experienceLevel != null
              ? Text('${user.experienceLevel} anni')
              : const Text('Non specificato'),
        ),
        ListTile(
          leading: const Icon(Icons.verified),
          title: const Text('Badge Verificato'),
          subtitle: user.isElite
              ? const Text('Certificato e visibile sul profilo')
              : const Text('In attesa di validazione'),
        ),
        const Divider(),
        Text(
          'Video Evidenze',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.fiber_manual_record),
          title: const Text('Carica video highlights'),
          subtitle: const Text('Solo piani ELITE/TALENT'),
          onTap: () {
            // TODO: Apri caricamento video
          },
        ),
      ],
    );
  }

  Widget _buildOperatorProfile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dati Professionali',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.business),
          title: const Text('Ruolo'),
          subtitle: Text(user.role.displayName),
        ),
        ListTile(
          leading: const Icon(Icons.sports_soccer),
          title: const Text('Sport principale'),
          subtitle: Text(user.sport),
        ),
        ListTile(
          leading: const Icon(Icons.star),
          title: const Text('Livello esperienza'),
          subtitle: user.experienceLevel != null
              ? Text('${user.experienceLevel} stelle')
              : const Text('Non specificato'),
        ),
        ListTile(
          leading: const Icon(Icons.article),
          title: const Text('Certificazioni'),
          subtitle: user.certifications.isNotEmpty
              ? Text('${user.certifications.length} certificate')
              : const Text('Nessuna certificazione'),
        ),
        ListTile(
          leading: const Icon(Icons.trending_up),
          title: const Text('Match Score'),
          subtitle: user.matchScore != null
              ? Text('${user.matchScore!.toInt()}% compatibilità')
              : const Text('Non calcolato'),
        ),
        const Divider(),
        Text(
          'Disponibilità',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.location_on),
          title: const Text('Disponibilità geografica'),
          subtitle: const Text('Da definire'),
        ),
      ],
    );
  }

  Widget _buildSocietyProfile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dati Società',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.group),
          title: const Text('Nome società'),
          subtitle: Text(user.name),
        ),
        ListTile(
          leading: const Icon(Icons.sports),
          title: const Text('Sport principale'),
          subtitle: Text(user.sport),
        ),
        ListTile(
          leading: const Icon(Icons.money),
          title: const Text('Budget ingaggi'),
          subtitle: const Text('Da specificare'),
        ),
        ListTile(
          leading: const Icon(Icons.contacts),
          title: const Text('Contatti'),
          subtitle: const Text('Da specificare'),
        ),
        const Divider(),
        Text(
          'Pubblicazioni',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ListTile(
          leading: const Icon(Icons.work),
          title: const Text('Offerte pubblicate'),
          subtitle: const Text('Da visualizzare'),
        ),
      ],
    );
  }
}