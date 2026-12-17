// Model per un'offerta di lavoro
// Basato su News UI Flutter UI Kit e AirBnB Redesign UI Kit

/// Model per un'offerta di lavoro
class OfferModel {
  final String id;
  final String teamName;
  final String teamLogoUrl;
  final String sport;
  final String position;
  final String description;
  final String location;
  final String? contractType;
  final int? experienceLevel; // 1-5 stelle
  final double? matchScore; // 0-100
  final List<String> requiredCertifications;
  final DateTime postedDate;
  final bool isEliteRole;

  const OfferModel({
    required this.id,
    required this.teamName,
    required this.teamLogoUrl,
    required this.sport,
    required this.position,
    required this.description,
    required this.location,
    this.contractType,
    this.experienceLevel,
    this.matchScore,
    required this.requiredCertifications,
    required this.postedDate,
    required this.isEliteRole,
  });

  /// Factory per creare un'offerta da JSON
  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] as String,
      teamName: json['teamName'] as String,
      teamLogoUrl: json['teamLogoUrl'] as String? ?? '',
      sport: json['sport'] as String,
      position: json['position'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      contractType: json['contractType'] as String?,
      experienceLevel: json['experienceLevel'] as int?,
      matchScore: json['matchScore'] as double?,
      requiredCertifications: List<String>.from(json['requiredCertifications'] ?? []),
      postedDate: DateTime.parse(json['postedDate'] as String),
      isEliteRole: json['isEliteRole'] as bool? ?? false,
    );
  }

  /// Converte l'offerta in JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teamName': teamName,
      'teamLogoUrl': teamLogoUrl,
      'sport': sport,
      'position': position,
      'description': description,
      'location': location,
      'contractType': contractType,
      'experienceLevel': experienceLevel,
      'matchScore': matchScore,
      'requiredCertifications': requiredCertifications,
      'postedDate': postedDate.toIso8601String(),
      'isEliteRole': isEliteRole,
    };
  }
}

/// Model per la visualizzazione del Match Score breakdown
class MatchScoreBreakdown {
  final double technicalSkills;
  final double experience;
  final double certifications;
  final double culturalFit;
  final int totalScore; // Somma ponderata

  MatchScoreBreakdown({
    required this.technicalSkills,
    required this.experience,
    required this.certifications,
    required this.culturalFit,
  }) : totalScore = (technicalSkills * 0.4 + 
                      experience * 0.3 + 
                      certifications * 0.2 + 
                      culturalFit * 0.1).round();

  factory MatchScoreBreakdown.fromJson(Map<String, dynamic> json) {
    return MatchScoreBreakdown(
      technicalSkills: (json['technicalSkills'] as num).toDouble(),
      experience: (json['experience'] as num).toDouble(),
      certifications: (json['certifications'] as num).toDouble(),
      culturalFit: (json['culturalFit'] as num).toDouble(),
    );
  }
}