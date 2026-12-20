import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../theme.dart';
import '../widgets/offer_card.dart';
import 'offer_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<OfferModel> favorites;

  const FavoritesScreen({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferiti'),
      ),
      body: favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 64, color: inkMuted40),
                  SizedBox(height: 16),
                  Text(
                    'Nessun preferito',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: inkMuted80),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(spacingLg),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final offer = favorites[index];
                return OfferCard(
                  offer: offer,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OfferDetailScreen(offer: offer, isFavorite: true),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
