import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/dashboard_bloc.dart';
import '../widgets/item_card.dart';
import '../widgets/loading_indicator.dart';
import 'create_update_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<DashboardBloc>().add(FetchItems());

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateUpdateScreen()),
          );
          if (result == true) {
            context.read<DashboardBloc>().add(RefreshItems());
          }
        },
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) return LoadingIndicator();
          if (state is DashboardError) {
            return Center(child: Text(state.message));
          }
          if (state is DashboardLoaded) {
            return RefreshIndicator(
              onRefresh: () async =>
                  context.read<DashboardBloc>().add(RefreshItems()),
              child: ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (context, index) =>
                    ItemCard(item: state.items[index]),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
