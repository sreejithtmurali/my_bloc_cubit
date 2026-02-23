import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_bloc_cubit/counter/counter_cubit.dart';

class Counterview extends StatelessWidget {
  const Counterview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return Text("${state.count}");
        },
      ),),
      floatingActionButton: FloatingActionButton(onPressed: (){
        context.read<CounterCubit>().increment();
      },child: Text("+"),),
    );
  }
}
