

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/user_cubit.dart' show UserCubit;
import '../cubit/user_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit, UserState>(
        listener: (context, state) {
          if(state is GetUserFailure){
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            body:
            state is GetUserLoading? CircularProgressIndicator()
                :  state is GetUserSuccess? ListView(
              children: [
                const SizedBox(height: 16),
                //! Profile Picture
                CircleAvatar(
                  radius: 80,
                  backgroundImage: NetworkImage(state.user.profilePic),
                ),
                const SizedBox(height: 16),


                ListTile(
                  title: Text(state.user.name),
                  leading: const Icon(Icons.person),
                ),
                const SizedBox(height: 16),
                

                ListTile(
                  title: Text(state.user.email),
                  leading: const Icon(Icons.email),
                ),
                const SizedBox(height: 16),


                ListTile(
                  title: Text(state.user.phone),
                  leading: const Icon(Icons.phone),
                ),
                const SizedBox(height: 16),


                ListTile(
                  title: Text(state.user.address['type']),
                  leading: Icon(Icons.location_city),
                ),
                const SizedBox(height: 16),
              ],
            ): Container(),
          );
        });
  }
}
