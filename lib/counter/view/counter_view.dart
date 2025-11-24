
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';
import '../cubit/counter_state.dart';

class CounterHome extends StatefulWidget {


  const CounterHome({super.key});

  @override
  State<CounterHome> createState() => _CounterHomeState();
}

class _CounterHomeState extends State<CounterHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 230, 202, 211),
          title: Text("Counter"),
        ),
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocBuilder<CounterCubit, CounterState>(builder: (context, state) {
                    return Text(
                      state.count.toString(),
                      style: const TextStyle(fontSize: 25),
                    );
                  }),

                ]
            )
        ),
        floatingActionButton: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CounterCubit>().increment();
                },
                tooltip: 'Increment',
                child: const Icon(Icons.add),
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CounterCubit>().decrement();
                },
                tooltip: 'dectement',
                child: const Icon(Icons.minimize),
              ),
            ])
    );
  }
}









// class Count extends StatelessWidget {
//   const Count({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Cubit Counter',
//       home: MultiBlocProvider(
//         providers: [
//           BlocProvider<CounterCubit>(
//             create: (context) => CounterCubit(),
//           ),
//          ],
//         child: CounterHome(title: 'Cubit Counter'),
//       ),
//     );
//   }
// }
