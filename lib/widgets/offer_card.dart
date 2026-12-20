/// Widget per le card delle offerte di lavoro
/// Basato sui template AirBnB Redesign UI Kit e News UI Flutter UI Kit
library;

import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../theme.dart';

/// Card per visualizzare un'offerta di lavoro
/// Design ispirato a News UI (lista verticale) e AirBnB (card responsive)
class OfferCard extends StatelessWidget {
  final OfferModel offer;
  final VoidCallback? onTap;
  final bool showMatchScore;

  const OfferCard({
    super.key,
    required this.offer,
    this.onTap,
    this.showMatchScore = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: spacingLg, vertical: spacingSm),
        decoration: BoxDecoration(
          color: canvas,
          borderRadius: BorderRadius.circular(roundedMd),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con team logo e sport
            _buildHeader(context),
            
            // Contenuto
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacingLg, vertical: spacingSm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPositionAndSport(context),
                  const SizedBox(height: 8),
                  _buildDescription(context),
                  const SizedBox(height: 12),
                  _buildFooter(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: Stack(
        children: [
          // Immagine di sfondo (o placeholder)
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.vertical(top: Radius.circular(roundedMd)),
            ),
            child: const Icon(Icons.sports, size: 60, color: Colors.grey),
          ),
          
          // Gradient overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(roundedMd)),
                gradient: LinearGradient(
                  colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),
          
          // Contenuto header
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Tag sport
                Container(
                  padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(roundedXs),
                  ),
                  child: Text(
                    _getSportIcon(offer.sport),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
                Container(
                  child: Text(
                    _getSportIcon(offer.sport),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                // Match Score Elite (solo per role ELITE)
                if (offer.isEliteRole && showMatchScore && offer.matchScore != null)
                  _buildMatchScoreBadge(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchScoreBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(roundedXs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 16, color: Colors.amber),
          const SizedBox(width: 4),
          Text(
            '${offer.matchScore!.round()}%',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionAndSport(BuildContext context) {
    return Row(
      children: [
        // Position pill
        Container(
          padding: EdgeInsets.symmetric(horizontal: spacingSm, vertical: 6),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(roundedPill),
          ),
          child: Text(
            offer.position,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        const Spacer(),
        
        // Experience stars
        if (offer.experienceLevel != null)
          Row(
            children: List.generate(
              5,
              (i) => Icon(
                i < offer.experienceLevel! 
                    ? Icons.star 
                    : Icons.star_border,
                size: 16,
                color: Colors.amber,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      offer.description.length > 100
          ? '${offer.description.substring(0, 100)}...'
          : offer.description,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: inkMuted40,
            height: 1.4,
          ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Location
        Row(
          children: [
            const Icon(Icons.location_on, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              offer.location,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: inkMuted48,
                  ),
            ),
          ],
        ),
        
        // Certifications icon
        if (offer.requiredCertifications.isNotEmpty)
          const Icon(Icons.verified, size: 20, color: Colors.blue),
        
        // CTA
        buildSecondaryPill(
          onPressed: onTap ?? () {},
          child: const Text('Dettagli'),
        ),
      ],
    );
  }

  String _getSportIcon(String sport) {
    switch (sport.toLowerCase()) {
      case 'calcio':
        return '⚽ Calcio';
      case 'basket':
        return '🏀 Basket';
      case 'volley':
        return '🏐 Volley';
      case 'tennis':
        return '🎾 Tennis';
      default:
        return sport;
    }
  }
}

/// Widget per visualizzare il Match Score Detail
class MatchScoreDetail extends StatelessWidget {
  final double technicalSkills;
  final double experience;
  final double certifications;
  final double culturalFit;

  const MatchScoreDetail({
    super.key,
    required this.technicalSkills,
    required this.experience,
    required this.certifications,
    required this.culturalFit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(spacingLg),
      decoration: BoxDecoration(
        color: canvas,
        borderRadius: BorderRadius.circular(roundedMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Match Score',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          _buildScoreItem(context, 'Competenze tecniche', technicalSkills),
          const SizedBox(height: 12),
          _buildScoreItem(context, 'Esperienza', experience),
          const SizedBox(height: 12),
          _buildScoreItem(context, 'Certificazioni', certifications),
          const SizedBox(height: 12),
          _buildScoreItem(context, 'Adattabilità culturale', culturalFit),
        ],
      ),
    );
  }

  Widget _buildScoreItem(BuildContext context, String label, double score) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 4),
        Stack(
          children: [
            Container(
              height: 8,
              width: double.infinity,
                            color: Colors.grey.withValues(alpha: 0.2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 8,
              width: score / 100 * double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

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