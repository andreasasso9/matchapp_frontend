// Estensione utilitaria per operazioni di lista
extension FirstOrDefaultExtension<T> on List<T> {
  T? firstOrDefault({T? defaultValue}) {
    if (isNotEmpty) return first;
    return defaultValue;
  }
}

// Estensione per Iterable
extension FirstOrDefaultIterableExtension<T> on Iterable<T> {
  T? firstOrDefault({T? defaultValue}) {
    if (isNotEmpty) return first;
    return defaultValue;
  }
}

// Model utente per MatchApp
// Gestisce dati anagrafici, sport, ruolo e stato di verifica

/// Ruoli supportati nell'app
enum UserRole {
  operator('Operatore'),
  athlete('Atleta'),
  society('Società');

  final String displayName;
  const UserRole(this.displayName);
}

/// Ruoli di ruolo/mano supportati per gli atleti
enum DominantHand {
  right('Destro'),
  left('Mancino'),
  both('Entrambi');

  final String displayName;
  const DominantHand(this.displayName);
}

/// Model utente per MatchApp
class UserModel {
  final String name;
  final String email;
  final String sport;
  final UserRole role;
  final String? profileImage;
  final int? experienceLevel;
  final List<String> certifications;
  final bool isElite;
  final double? matchScore;
  final String? playerPosition;
  final DominantHand? dominantHand;

  const UserModel({
    required this.name,
    required this.email,
    required this.sport,
    required this.role,
    this.profileImage,
    this.experienceLevel,
    this.certifications = const [],
    this.isElite = false,
    this.matchScore,
    this.playerPosition,
    this.dominantHand,
  });

  /// Crea una copia dell'utente aggiornando i campi specificati
  UserModel copyWith({
    String? name,
    String? email,
    String? sport,
    UserRole? role,
    String? profileImage,
    int? experienceLevel,
    List<String>? certifications,
    bool? isElite,
    double? matchScore,
    String? playerPosition,
    DominantHand? dominantHand,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      sport: sport ?? this.sport,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      certifications: certifications ?? this.certifications,
      isElite: isElite ?? this.isElite,
      matchScore: matchScore ?? this.matchScore,
      playerPosition: playerPosition ?? this.playerPosition,
      dominantHand: dominantHand ?? this.dominantHand,
    );
  }

  /// Factory per creare un utente da JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    final roleValue = json['role'] as String?;
    final role = roleValue != null
        ? UserRole.values.firstWhere(
            (r) => r.displayName == roleValue,
            orElse: () => UserRole.operator,
          )
        : UserRole.operator;
    return UserModel(
      name: json['name'] as String,
      email: json['email'] as String,
      sport: json['sport'] as String,
      role: role,
      profileImage: json['profileImage'] as String?,
      experienceLevel: json['experienceLevel'] as int?,
      certifications: json['certifications'] != null 
          ? List<String>.from(json['certifications']) 
          : [],
      isElite: json['isElite'] as bool? ?? false,
      matchScore: json['matchScore'] != null 
          ? (json['matchScore'] as num).toDouble() 
          : null,
      playerPosition: json['playerPosition'] as String?,
      dominantHand: json['dominantHand'] != null
          ? DominantHand.values.firstWhere(
              (h) => h.displayName == json['dominantHand'],
              orElse: () => DominantHand.right,
            )
          : null,
    );
  }

  /// Converte l'utente in JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'sport': sport,
      'role': role.displayName,
      'profileImage': profileImage,
      'experienceLevel': experienceLevel,
      'certifications': certifications,
      'isElite': isElite,
      'matchScore': matchScore,
      'playerPosition': playerPosition,
      'dominantHand': dominantHand?.displayName,
    };
  }
}