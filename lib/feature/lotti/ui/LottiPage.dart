import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_aplication/feature/lotti/domain/bloc/lotti_bloc.dart';

class LottiPage extends StatelessWidget {
  const LottiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LottiBloc()..add(GetLottiEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Users'),
        ),
        body: BlocBuilder<LottiBloc, LottiState>(
          builder: (context, state) {
            if (state is LoadingLottiState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is LoadedLottiState) {
              if (state.list.isEmpty) {
                return const Center(
                  child: Text('No users found'),
                );
              }

              return ListView.separated(
                itemCount: state.list.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = state.list[index];

                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('${item.userName} - ${item.email}'),
                    trailing: const Icon(Icons.chevron_right),
                  );
                },
              );
            }

            if (state is ErrorCityState) {
              return const Center(
                child: Text('Error'),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
