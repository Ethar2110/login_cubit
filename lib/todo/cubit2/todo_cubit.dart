
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logincubit/todo/cubit2/todo_state.dart';

import '../repository/todo_repository.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository repository;

  TodoCubit(this.repository) : super(TodoInitial());

  Future<void> fetchTodos() async {
    try {
      emit(TodoLoading());
      final todos = await repository.getAll();
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }
}
