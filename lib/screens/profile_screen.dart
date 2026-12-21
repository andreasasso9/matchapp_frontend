import 'package:material_ui/material_ui.dart';
import '../models/user_model.dart';
import '../theme.dart';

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
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: primary,
              child: Text(
                user.name[0].toUpperCase(),
                style: const TextStyle(color: Colors.white, fontSize: 40),
              ),
            ),
          ),
          SizedBox(height: spacingMd),
          Center(
            child: Text(
              user.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          Center(
            child: Text(
              user.role.displayName,
              style: TextStyle(color: inkMuted80),
            ),
          ),
          SizedBox(height: spacingLg),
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
}
