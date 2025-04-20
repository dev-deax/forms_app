part of 'counter_bloc.dart';

class CounterBlocState extends Equatable {
  final int counter;
  final int transactionCount;

  const CounterBlocState({required this.counter, required this.transactionCount});

  @override
  List<Object> get props => [counter, transactionCount];

  CounterBlocState copyWith({int? counter, int? transactionCount}) => CounterBlocState(
        counter: counter ?? this.counter,
        transactionCount: transactionCount ?? this.transactionCount,
      );
}
