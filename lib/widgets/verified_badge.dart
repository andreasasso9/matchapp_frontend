/// Widget per il badge verificato
import 'package:material_ui/material_ui.dart';
import '../theme.dart';

/// Widget per il badge verificato
class VerifiedBadge extends StatelessWidget {
  final bool isVerified;

  const VerifiedBadge({super.key, required this.isVerified});

  @override
  Widget build(BuildContext context) {
    if (!isVerified) return const SizedBox.shrink();
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 4),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(roundedPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            'Verificato',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}