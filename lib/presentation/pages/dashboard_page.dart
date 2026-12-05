import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_routes.dart';
import '../../injection_container.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/home/home_cubit.dart';
import 'home_tab.dart';
import 'profile_tab.dart';

/// Dashboard con BottomNavigationBar: Inicio y Perfil.
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  static const _titles = ['Inicio', 'Perfil'];

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthBloc>().currentUser;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOut) {
          // Elimina todo el historial: no se puede volver atrás al Dashboard.
          Navigator.of(context).pushNamedAndRemoveUntil(
            AppRoutes.login,
            (route) => false,
          );
        }
      },
      child: BlocProvider(
        create: (_) => sl<HomeCubit>()..loadItems(),
        child: Scaffold(
          appBar: AppBar(title: Text(_titles[_currentIndex])),
          body: IndexedStack(
            index: _currentIndex,
            children: [
              HomeTab(userName: user?.fullName ?? 'Usuario'),
              ProfileTab(user: user),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Inicio',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
