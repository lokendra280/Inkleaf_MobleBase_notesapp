import 'package:equatable/equatable.dart';

/// The signed-in person, as shown on the Settings profile card.
class AppUser extends Equatable {
  const AppUser({required this.id, this.name, this.email, this.photoUrl});

  final String id;
  final String? name;
  final String? email;
  final String? photoUrl;

  /// Name if there is one, else the email, else nothing.
  String? get displayName => (name?.trim().isNotEmpty ?? false) ? name!.trim() : email;

  /// Up to two initials for the avatar fallback.
  String get initials {
    final source = displayName?.trim() ?? '';
    if (source.isEmpty) return '?';
    final parts = source.split(RegExp(r'[\s@._-]+')).where((p) => p.isNotEmpty).toList();
    final letters = parts.take(2).map((p) => String.fromCharCode(p.runes.first).toUpperCase()).join();
    return letters.isEmpty ? '?' : letters;
  }

  @override
  List<Object?> get props => [id, name, email, photoUrl];
}
