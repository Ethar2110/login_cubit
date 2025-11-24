
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logincubit/registiration/view/profile.dart';
import 'package:logincubit/registiration/view/sign_up_view.dart';

import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';
import '../custom_widgets/text_field.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: BlocConsumer<UserCubit, UserState>(listener: (context, state) {
            if (state is SignInSuccess) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("success")));
              context.read<UserCubit>().getUserProfile();
              Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
            } else if (state is SignInFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.errorMessage)));
            }
          }, builder: (context, state) {
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.center,
                        radius: 0.70,
                        colors: [
                          Color(0xFF8A2BCF),
                          Color(0xFF4B1C7D),
                          Color(0xFF222233),
                        ],
                        stops: [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                ),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.2),
                  ),
                ),
                Center(
                  child: Padding(
                      padding: const EdgeInsets.only(right: 16, left: 16),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                "Sign In ",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        offset: Offset(1, 0),
                                        blurRadius: 5,
                                        color: Colors.white,
                                      ),
                                    ]),
                              ),
                            ),
                            Form(
                              key: context.read<UserCubit>().signInFormKey,
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    const SizedBox(height: 16),

                                    const Text(
                                      "Email",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    CustomInputField(
                                      //labelText: 'Email',
                                      hintText: 'Your email',
                                      prifixIcon: Icons.email,
                                      controller:
                                      context.read<UserCubit>().signInEmail,
                                    ),
                                    const SizedBox(height: 16),

                                    const Text(
                                      "Password",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    CustomInputField(
                                      //labelText: 'Password',
                                      hintText: 'Your password',
                                      prifixIcon: Icons.lock,
                                      obscureText: true,
                                      suffixIcon: true,
                                      controller: context
                                          .read<UserCubit>()
                                          .signInPassword,
                                    ),

                                    SizedBox(
                                      height: 34,
                                    ),
                                    Center(
                                      child: state is SignInLoading
                                          ? CircularProgressIndicator()
                                          : ElevatedButton(
                                        onPressed: () {
                                          context
                                              .read<UserCubit>()
                                              .signIn();
                                        },
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 40,
                                              vertical: 12,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(5),
                                            ),
                                            backgroundColor:
                                            Color(0x48046FF4)),
                                        child: Text(
                                          "Sign In",
                                          style: TextStyle(
                                              color: Colors.white),
                                        ),
                                      ),
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "OR  ",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        Text(
                                          "Don't have an account? ",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        TextButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          SignUpView()));
                                            },
                                            child: Text(
                                              "Sign Up",
                                              style:
                                              TextStyle(color: Colors.white),
                                            ))
                                      ],
                                    )
                                  ]),
                            )
                          ])),
                )
              ],
            );
          })),
    );
  }
}
