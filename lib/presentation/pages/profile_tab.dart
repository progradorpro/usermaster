import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../domain/entities/user.dart';
import '../blocs/auth/auth_bloc.dart';

/// Pestaña Perfil: avatar, nombre, correo y botón de cerrar sesión.
class ProfileTab extends StatelessWidget {
  final User? user;

  const ProfileTab({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              CircleAvatar(
                radius: 56,
                backgroundColor: colors.primaryContainer,
                child: Icon(
                  Icons.person,
                  size: 64,
                  color: colors.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                user?.fullName ?? 'Usuario',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                user?.email ?? 'sin correo',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                label: 'Cerrar sesión',
                icon: Icons.logout,
                color: AppColors.danger,
                onPressed: () =>
                    context.read<AuthBloc>().add(const LogoutRequested()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
