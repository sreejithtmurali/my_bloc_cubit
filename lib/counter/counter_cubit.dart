import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitial(count: 0));

  void increment(){
    var count=state.count;
    count++;
    emit(CounterState(count: count));
  }
  void decrement(){
    var count=state.count;
    count--;
    emit(CounterState(count: count));
  }

}
