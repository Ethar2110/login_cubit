

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logincubit/registiration/view/profile.dart';
import 'package:logincubit/registiration/view/sign_in_view.dart';

import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';
import '../custom_widgets/pick_image_widget.dart';
import '../custom_widgets/text_field.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: BlocConsumer<UserCubit, UserState>(
            listener: (context, state) {
              if(state is SignUpSuccess){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfileScreen()));
              } else if (state is SignUpFailure){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage)));

              }
            },
            builder: (context, state) {
              return Form(
                key: context.read<UserCubit>().signUpFormKey,
                child: Scaffold(
                  body: Stack(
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
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                      SafeArea(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 40),

                              Center(
                                child: Text(
                                  "Sign Up",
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
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 40),

                              Center(child: const PickImageWidget()),
                              const SizedBox(height: 15),

                              const Text("Name",
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              CustomInputField(
                                prifixIcon: Icons.person,
                                hintText: 'Your name',
                                isDense: true,
                                controller:
                                context.read<UserCubit>().signUpName,
                              ),

                              const SizedBox(height: 16),

                              const Text("Email",
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              CustomInputField(
                                prifixIcon: Icons.email,
                                hintText: 'Your email',
                                isDense: true,
                                controller:
                                context.read<UserCubit>().signUpEmail,
                              ),

                              const SizedBox(height: 16),

                              const Text("Phone Number",
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              CustomInputField(
                                prifixIcon: Icons.phone,
                                hintText: 'Your phone number ex:01234567890',
                                isDense: true,
                                controller:
                                context.read<UserCubit>().signUpPhoneNumber,
                              ),

                              const SizedBox(height: 16),

                              const Text("Password",
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              CustomInputField(
                                prifixIcon: Icons.lock,
                                hintText: 'Your password',
                                isDense: true,
                                obscureText: true,
                                suffixIcon: true,
                                controller:
                                context.read<UserCubit>().signUpPassword,
                              ),

                              const SizedBox(height: 16),

                              const Text("Confirm Password",
                                  style: TextStyle(color: Colors.white)),
                              const SizedBox(height: 8),
                              CustomInputField(
                                prifixIcon: Icons.lock,
                                hintText: 'Confirm Your password',
                                isDense: true,
                                obscureText: true,
                                suffixIcon: true,
                                controller:
                                context.read<UserCubit>().confirmPassword,
                              ),

                              const SizedBox(height: 34),

                              Center(
                                child:state is SignUpLoading
                                    ? CircularProgressIndicator()
                                    : ElevatedButton(
                                  onPressed: () {
                                    context.read<UserCubit>().signUp();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 150, vertical: 15),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    backgroundColor: const Color(0x48046FF4).withOpacity(0.2),
                                  ),
                                  child: const Text(
                                    "Sign Up",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),


                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("OR  ",
                                      style: TextStyle(color: Colors.white , fontSize: 12)),
                                  const Text("You Already Have An Account? ",
                                      style: TextStyle(color: Colors.white, fontSize: 12)),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  SignInView()));
                                    },
                                    child: const Text(
                                      "Sign In",
                                      style: TextStyle(color: Colors.blue , fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }));
  }
}
