import 'package:equatable/equatable.dart';

/// Pure Dart authenticated user representation (never exposes Firebase `User`).
final class AuthUser extends Equatable {
  const AuthUser({required this.uid, this.email, this.displayName});

  final String uid;
  final String? email;
  final String? displayName;

  @override
  List<Object?> get props => [uid, email, displayName];
}
