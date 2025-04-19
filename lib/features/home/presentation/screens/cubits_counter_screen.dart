import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/features/home/presentation/blocs/blocs.dart';

class CubitsCounterScreen extends StatelessWidget {
  const CubitsCounterScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) => CounterCubit(),
        child: const _CubitCounterView(),
      );
}

class _CubitCounterView extends StatelessWidget {
  const _CubitCounterView();

  void increment(BuildContext context, [int value = 1]) {
    context.read<CounterCubit>().increment(value);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<CounterCubit>().state;
    return Scaffold(
      appBar: AppBar(
        title: Text('Cubits Counter ${cubit.transactionCount}'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<CounterCubit>().reset();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) => Text('Cubits Counter: ${state.counter}'),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: '1',
            onPressed: () => increment(context, 3),
            child: const Text('+3'),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '2',
            onPressed: () => increment(context, 2),
            child: const Text('+2'),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '3',
            onPressed: () => increment(context, 1),
            child: const Text('+1'),
          ),
        ],
      ),
    );
  }
}
