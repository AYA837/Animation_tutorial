import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/screens/counter_bloc.dart';

import 'Widget_one.dart';
import 'Widget_two.dart';

class LectureNine extends StatelessWidget {
  const LectureNine({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create : (_) => CounterBloc(),
        child : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            const Text('Bloc Events manipulation'),
            WidgetOne(),
            const SizedBox(height: 45,),
            WidgetTwo(),
        

          ],),
        )
      )
    );
  }
}