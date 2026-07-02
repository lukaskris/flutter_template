import 'package:flutter_template/features/auth/domain/entities/user.dart';

/// Data-layer representation of [User] with JSON support. Is-a [User] so it can
/// be handed straight to domain code without an extra mapping step.
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.name,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      name: (json['name'] ?? json['email'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'email': email, 'name': name};
}
