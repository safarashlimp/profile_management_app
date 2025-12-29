import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/constants/app_colors/app_colors.dart';
import 'package:profile_management_app/core/mixins/ui_mixin.dart';
import 'package:profile_management_app/core/utils/space_extention.dart';
import 'package:profile_management_app/features/login_in/presentation/bloc/login_bloc.dart';
import 'package:profile_management_app/features/login_in/presentation/bloc/login_event.dart';
import 'package:profile_management_app/features/login_in/presentation/bloc/login_state.dart';
import 'package:profile_management_app/features/sign_up/presentation/view/dash_board.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:profile_management_app/features/sign_up/presentation/view/sign_up.dart';

class LoginPage extends StatefulWidget {
  // final String token;
  const LoginPage({super.key,});

  @override
  State<LoginPage> createState() => LoginPageState();
}

// class LoginPageState extends State<LoginPage> with UiMixin {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//              decoration: const BoxDecoration(
//             gradient: AppColors.primaryGradient, // your gradient here
//           ),
//           padding: const EdgeInsets.all(40),
//           child: Center(
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Login',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                   20.h,
//                   buildInputTextField(
//                     label: 'Email',
//                     controller: TextEditingController(),
//                     type: 'email',
//                     borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                   15.h,
//                   buildInputTextField(
//                     label: 'Password',
//                     controller: TextEditingController(),
//                     type: 'password',
//                     borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,

//                   ),
//                   30.h,

//                   buildActionButton(
//                     height: 40,
//                     width: 150,
//                      backgroundColor: AppColors.primary,
//                      foregroundColor: Color(0xFF2575FC) ,

//                     'Login', () {
//                     // Handle login action
//                   }),
//                   20.h,
//                   Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text(
//                   "Don’t have an account? ",
//                   style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                       Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => SignupPage()),
//                       );

//                   },
//                   child: const Text(
//                       "Signup",
//                       style: TextStyle(
//               color: AppColors.primary,     // your theme color
//               fontWeight: FontWeight.bold,
//               fontSize: 14,
//                       ),
//                   ),
//                 ),
//               ],
//                       )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
class LoginPageState extends State<LoginPage> with UiMixin {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            state.when(
              initial: () {},
              loading: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Logging in...")));
              },
              loaded: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Successful!")),
                );

                final prefs = await SharedPreferences.getInstance();
                final token = prefs.getString('auth_token') ?? '';
                print("LOGIN SUCCESS TOKEN => ${token.length}");
  if (token.isEmpty) {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Token not found")),
    );
    return;
  }
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronously
                  context,
                  MaterialPageRoute(builder: (_) => DashboardPage(token: token)),
                );
              },
              error: (failure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(failure.message)));
              },
            );
          },
          child: Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
            padding: const EdgeInsets.all(40),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                    20.h,

                    // ================= EMAIL =================
                    buildInputTextField(
                      label: 'Email',
                      controller: emailController,
                      type: 'email',
                      borderColor: AppColors.primary,
                      labelColor: AppColors.primary,
                      textColor: AppColors.primary,
                      height: 50,
                    ),

                    15.h,

                    // ================= PASSWORD =================
                    buildInputTextField(
                      label: 'Password',
                      controller: passwordController,
                      type: 'password',
                      borderColor: AppColors.primary,
                      labelColor: AppColors.primary,
                      textColor: AppColors.primary,
                      height: 50,
                    ),
                    30.h,

                    // ================= LOGIN BUTTON =================
                    buildActionButton(
                      height: 40,
                      width: 150,
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF2575FC),
                      'Login',
                      () {
                        context.read<LoginBloc>().add(
                          LoginEvent.fetchLogin(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          ),
                        );
                      },
                    ),

                    20.h,

                    // ================= SIGNUP LINK =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don’t have an account? ",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupPage(),
                              ),
                            );
                          },
                          child: const Text(
                            "Signup",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
