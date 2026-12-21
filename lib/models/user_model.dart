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
  });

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
    };
  }
}