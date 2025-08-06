import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'filter_cubit.dart';

class FilterNumbersScreen extends StatelessWidget {
  const FilterNumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FilterCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Even or Odd Filter')),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              const FilterButtonsRow(),
              const SizedBox(height: 10),
              const FilteredNumbersList(),
            ],
          ),
        ),
      ),
    );
  }
}

class FilterButtonsRow extends StatelessWidget {
  const FilterButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = context.select((FilterCubit cubit) => cubit.state.selected);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildButton(context, FilterType.all, selected),
        const SizedBox(width: 8),
        _buildButton(context, FilterType.odd, selected),
        const SizedBox(width: 8),
        _buildButton(context, FilterType.even, selected),
      ],
    );
  }

  Widget _buildButton(BuildContext context, FilterType type, FilterType selected) {
    final label = type.name[0].toUpperCase() + type.name.substring(1);
    final isSelected = type == selected;

    return OutlinedButton(
      onPressed: () => context.read<FilterCubit>().applyFilter(type),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: isSelected ? Colors.orange : Colors.grey),
      ),
      child: Text(label, style: const TextStyle(color: Colors.black)),
    );
  }
}

class FilteredNumbersList extends StatelessWidget {
  const FilteredNumbersList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterCubit, FilterState>(
      builder: (context, state) {
        final numbers = state.numbers;
        final color = _getColor(state.selected);

        return Expanded(
          child: ListView.builder(
            itemCount: numbers.length,
            itemBuilder: (context, index) {
              return Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    '${numbers.elementAt(index)}',
                    style: TextStyle(color: color),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Color? _getColor(FilterType type) {
    switch (type) {
      case FilterType.even:
        return Colors.green;
      case FilterType.odd:
        return Colors.red;
      default:
        return null;
    }
  }
}
