import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data_cubit.dart';
import 'data_state.dart';

class CubitUsageScreen extends StatelessWidget {
  const CubitUsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DataCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Cubit Usage")),
        body: BlocBuilder<DataCubit, DataState>(
          builder: (context, state) {
            if (state is DataInitial) {
              return const Center(child: Text("Press the button to load data"));
            } else if (state is DataLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DataLoaded) {
              return ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(state.items[index]),
                ),
              );
            } else if (state is DataEmpty) {
              return const Center(child: Text("No data found."));
            } else if (state is DataError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.read<DataCubit>().fetchData(),
          child: const Icon(Icons.download),
        ),
      ),
    );
  }
}
