import 'package:bloc/bloc.dart';


abstract class CounterEvent {}
class IncrementEvent extends CounterEvent {}
class DecerementEvent extends CounterEvent {}
class CounterBloc extends Bloc<CounterEvent , int>{
   CounterBloc() : super(0){
    on<IncrementEvent>((event , emit){
      emit(state + 1);
    });
    on<DecerementEvent>((event , emit){
      emit(state - 1);
    });


}

}