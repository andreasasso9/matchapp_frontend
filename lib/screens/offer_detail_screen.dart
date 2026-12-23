// Offerta Detail Screen - Schermata dettaglio per un'offerta di lavoro
// Basata sui template News UI Flutter UI Kit e AirBnB Redesign UI Kit

import 'package:material_ui/material_ui.dart';
import '../models/offer_model.dart';
import '../theme.dart';

/// Schermata dettaglio per un'offerta di lavoro
/// Mostra: informazioni complete, match score, certificazioni richieste, azioni
class OfferDetailScreen extends StatefulWidget {
  final OfferModel offer;
  final VoidCallback? onFavoriteToggle;
  final bool isFavorite;

  const OfferDetailScreen({
    super.key,
    required this.offer,
    required this.isFavorite,
    this.onFavoriteToggle,
  });

  @override
  State<OfferDetailScreen> createState() => _OfferDetailScreenState();
}

class _OfferDetailScreenState extends State<OfferDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    widget.onFavoriteToggle?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar con titolo e azioni
      appBar: AppBar(
        title: Text(widget.offer.teamName),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.bookmark : Icons.bookmark_outline,
              color: _isFavorite ? primary : inkMuted48,
            ),
            onPressed: _toggleFavorite,
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {
              // TODO: Condividere offerta
            },
          ),
        ],
      ),

      // Body con dettagli
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con immagine/cover e info base
            _buildHeader(context),

            // Padding per lo scroll
            Padding(
              padding: EdgeInsets.all(spacingLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titolo e posizione
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.offer.position,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: primary,
                              ),
                        ),
                      ),
                      if (widget.offer.isEliteRole)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: spacingSm,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(roundedPill),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.workspace_premium,
                                size: 14,
                                color: primary,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Elite',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: spacingXs),

                  // Sport e location
                  Row(
                    children: [
                      Icon(
                        _getSportIcon(widget.offer.sport),
                        size: 16,
                        color: inkMuted80,
                      ),
                      SizedBox(width: 4),
                      Text(
                        widget.offer.sport,
                        style: TextStyle(
                          color: inkMuted80,
                        ),
                      ),
                      SizedBox(width: spacingMd),
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: inkMuted80,
                      ),
                      SizedBox(width: 4),
                      Text(
                        widget.offer.location,
                        style: TextStyle(
                          color: inkMuted80,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: spacingLg),

                  // Match Score
                  if (widget.offer.matchScore != null) ...[
                    _buildMatchScoreSection(context),
                    SizedBox(height: spacingLg),
                  ],

                  // Descrizione
                  _buildDescriptionSection(context),

                  // Certificazioni richieste
                  if (widget.offer.requiredCertifications.isNotEmpty) ...[
                    SizedBox(height: spacingLg),
                    _buildCertificationsSection(context),
                  ],

                  // Contratto e esperienza
                  _buildContractInfoSection(context),

                  // Spacer per scorrere fino al fondo
                  SizedBox(height: spacingXl),
                ],
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button per candidarsi
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showApplicationConfirmationDialog(context);
        },
        label: const Text('Candidati'),
        icon: const Icon(Icons.send),
        backgroundColor: primary,
        foregroundColor: canvas,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primary.withValues(alpha: 0.8), primary.withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              children: [
                // Team Logo
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: canvas,
                    borderRadius: BorderRadius.circular(roundedMd),
                  ),
                  child: Icon(
                    _getSportIcon(widget.offer.sport),
                    size: 32,
                    color: primary,
                  ),
                ),
                SizedBox(width: spacingMd),
                // Nome squadra e data pubblicazione
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.offer.teamName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: canvas,
                          ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: canvas.withValues(alpha: 0.7),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Pubblicato ${_formatDate(widget.offer.postedDate)}',
                          style: TextStyle(
                            color: canvas.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchScoreSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(spacingMd),
      decoration: BoxDecoration(
        color: canvasParchment,
        borderRadius: BorderRadius.circular(roundedMd),
        border: Border.all(
          color: primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icona match score
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.psychology,
              size: 28,
              color: primary,
            ),
          ),
          SizedBox(width: spacingMd),
          // Testo match score
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Match Score',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Il tuo punteggio di compatibilità con questa offerta',
                  style: TextStyle(
                    fontSize: 12,
                    color: inkMuted80,
                  ),
                ),
              ],
            ),
          ),
          // Valore match score
          Container(
            padding: EdgeInsets.symmetric(horizontal: spacingMd, vertical: spacingSm),
            decoration: BoxDecoration(
              color: widget.offer.matchScore! >= 80 ? Colors.green.withValues(alpha: 0.1) : Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(roundedPill),
            ),
            child: Text(
              '${widget.offer.matchScore!.toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: widget.offer.matchScore! >= 80 ? Colors.green : Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Descrizione',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        SizedBox(height: spacingSm),
        Text(
          widget.offer.description,
          style: TextStyle(
            fontSize: 15,
            color: ink,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCertificationsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.workspace_premium_outlined,
              size: 18,
              color: primary,
            ),
            SizedBox(width: spacingXs),
            Text(
              'Certificazioni richieste',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
          ],
        ),
        SizedBox(height: spacingSm),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.offer.requiredCertifications.map((cert) {
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: spacingMd,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(roundedXs),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 16,
                    color: primary,
                  ),
                  SizedBox(width: 6),
                  Text(
                    cert,
                    style: TextStyle(
                      fontSize: 14,
                      color: primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildContractInfoSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(spacingMd),
      decoration: BoxDecoration(
        color: canvasParchment,
        borderRadius: BorderRadius.circular(roundedMd),
      ),
      child: Row(
        children: [
          // Contratto
          _buildInfoRow(
            icon: Icons.work_outline,
            label: 'Contratto',
            value: widget.offer.contractType ?? 'Non specificato',
          ),
          SizedBox(width: spacingLg),
          // Livello esperienza
          _buildInfoRow(
            icon: Icons.star_outline,
            label: 'Esperienza',
            value: widget.offer.experienceLevel != null ? '${widget.offer.experienceLevel} stelle' : 'Non specificato',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: primary),
              SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: inkMuted80,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: ink,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getSportIcon(String sport) {
    switch (sport.toLowerCase()) {
      case 'calcio':
        return Icons.sports_soccer;
      case 'basket':
        return Icons.sports_basketball;
      case 'volley':
        return Icons.sports_volleyball;
      case 'tennis':
        return Icons.sports_tennis;
      case 'pallavolo':
        return Icons.sports_volleyball;
      default:
        return Icons.sports;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'oggi';
    } else if (difference.inDays == 1) {
      return 'ieri';
    } else if (difference.inDays < 7) {
      return 'una settimana fa';
    } else if (difference.inDays < 30) {
      return '${difference.inDays ~/ 7} settimane fa';
    } else if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30} mesi fa';
    } else {
      return '${difference.inDays ~/ 365} anni fa';
    }
  }

  void _showApplicationConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Conferma candidatura'),
          content: const Text('Sei sicuro di voler candidarti per questa offerta?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annulla'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Candidatura in corso...'),
                    ),
                  );
                }
              },
              child: const Text('Candidati'),
            ),
          ],
        );
      },
    );
  }
}
