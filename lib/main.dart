import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logincubit/registiration/cache/cache_helper.dart';
import 'package:logincubit/registiration/core/api/dio_consumer.dart';
import 'package:logincubit/registiration/cubit/user_cubit.dart';
import 'package:logincubit/registiration/view/sign_in_view.dart';
import 'package:logincubit/todo/cubit2/todo_cubit.dart';
import 'package:logincubit/todo/repository/todo_repository.dart';

import 'counter/cubit/counter_cubit.dart';
import 'registiration/repo/model/user_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CounterCubit>(
          create: (context) => CounterCubit(),
        ),
        BlocProvider<TodoCubit>(
          create: (context) => TodoCubit(TodoRepository()),
        ),
        BlocProvider<UserCubit>(
          create: (context) => UserCubit(UserRepository(api :  DioConsumer(dio: Dio()))),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SignInView(),
      ),
    );
  }
}
