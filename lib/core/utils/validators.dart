/// Validaciones reutilizables para los formularios.
abstract final class Validators {
  static final RegExp _emailRegExp = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? requiredField(String? value, {String field = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) return '$field es obligatorio';
    return null;
  }

  static String? email(String? value) {
    final required = requiredField(value, field: 'El correo');
    if (required != null) return required;
    if (!_emailRegExp.hasMatch(value!.trim())) return 'Correo no válido';
    return null;
  }

  static String? password(String? value) {
    final required = requiredField(value, field: 'La contraseña');
    if (required != null) return required;
    if (value!.length < 6) return 'Mínimo 6 caracteres';
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final required = requiredField(value, field: 'La confirmación');
    if (required != null) return required;
    if (value != original) return 'Las contraseñas no coinciden';
    return null;
  }
}
