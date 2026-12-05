import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../blocs/home/home_cubit.dart';
import '../widgets/recent_item_card.dart';

/// Pestaña Inicio: saludo y lista de elementos recientes.
class HomeTab extends StatelessWidget {
  final String userName;

  const HomeTab({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () => context.read<HomeCubit>().loadItems(),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Hola, $userName 👋',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Esto es lo más reciente de tu cuenta',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              ...switch (state) {
                HomeLoading() => [
                    const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ],
                HomeError(:final message) => [Center(child: Text(message))],
                HomeLoaded(:final items) =>
                  items.map((item) => RecentItemCard(item: item)).toList(),
              },
            ],
          ),
        );
      },
    );
  }
}
