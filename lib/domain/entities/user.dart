import 'package:equatable/equatable.dart';

/// Usuario de la aplicación (entidad del dominio, sin detalles técnicos).
class User extends Equatable {
  final String id;
  final String fullName;
  final String email;

  const User({required this.id, required this.fullName, required this.email});

  @override
  List<Object?> get props => [id, fullName, email];
}
