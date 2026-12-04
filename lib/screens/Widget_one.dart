import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_bloc.dart';


class WidgetOne extends StatelessWidget {
  const WidgetOne({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
        child : Column(
          children : [
             BlocBuilder<CounterBloc , int>(
               builder : (context , count) {
                 return Text(
                   'Increment value is $count' ,
                   style : const TextStyle(fontSize : 24)
                 );
               }
             ),
             ElevatedButton(
              onPressed : (){
                context.read<CounterBloc>().add(IncrementEvent());},
                child : const Text('Increment'),
             )
          ] )
      );
    
  }
}

