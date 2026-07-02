import 'package:equatable/equatable.dart';

/// Pure domain entity. Lives in the domain layer — no Flutter, no Dio, no
/// storage imports here.
class User extends Equatable {
  const User({required this.id, required this.email, required this.name});

  final String id;
  final String email;
  final String name;

  @override
  List<Object?> get props => [id, email, name];
}
