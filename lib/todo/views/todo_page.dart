
// class TodoPage extends StatelessWidget {
//   const TodoPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MultiBlocProvider(
//         providers: [
//
//           BlocProvider<TodoCubit>(
//             create: (context) => TodoCubit(TodoRepository()),
//           ),
//         ],
//         child: MyHomePage(title: 'ToDo'),
//       ),
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit2/todo_cubit.dart';
import '../cubit2/todo_state.dart';

class MyHomePage extends StatefulWidget {


  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<TodoCubit>().fetchTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 230, 202, 211),
        title: Text("Todo"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            SizedBox(
              height: 30,
            ),
            BlocBuilder<TodoCubit, TodoState>(builder: (context, state) {
              if (state is TodoLoading) {
                return const CircularProgressIndicator();
              } else if (state is TodoLoaded) {
                return Expanded(
                    child: ListView.builder(
                        itemCount: state.todos.length,
                        itemBuilder: (context, index) {
                          final todo = state.todos[index];
                          return ListTile(
                            title: Text(todo.title),
                            trailing: Icon(
                              todo.completed
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color:
                              todo.completed ? Colors.green : Colors.grey,
                            ),
                          );
                        }));
              } else if (state is TodoError) {
                return Text('Error: ${state.message}');
              } else {
                return SizedBox.shrink();
              }
            })
          ],
        ),
      ),

    );
  }
}
