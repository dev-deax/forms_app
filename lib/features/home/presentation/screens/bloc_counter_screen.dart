import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/features/home/presentation/blocs/blocs.dart';

class BlocCounterScreen extends StatelessWidget {
  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) => CounterBloc(),
        child: const _BlocCounterView(),
      );
}

class _BlocCounterView extends StatelessWidget {
  const _BlocCounterView();

  void increment(BuildContext context, [int value = 1]) {
    context.read<CounterBloc>().add(CounterIncreased(value));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: context.select((CounterBloc bloc) => Text('Bloc Counter: ${bloc.state.transactionCount}')),
          actions: [
            IconButton(
              onPressed: () => context.read<CounterBloc>().add(const CounterReset()),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: Center(
          child: context.select((CounterBloc bloc) => Text('Bloc Counter: ${bloc.state.counter}')),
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
              onPressed: () => increment(context),
              child: const Text('+1'),
            ),
          ],
        ),
      );
}
