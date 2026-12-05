import 'package:equatable/equatable.dart';

/// Error controlado que la capa de presentación puede mostrar al usuario.
class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}
