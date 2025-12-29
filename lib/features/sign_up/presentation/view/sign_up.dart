import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/constants/app_colors/app_colors.dart';
import 'package:profile_management_app/core/mixins/ui_mixin.dart';
import 'package:profile_management_app/core/models/user_profile_model.dart';
import 'package:profile_management_app/core/utils/space_extention.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_event/sign_up_event.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_state/sign_up_state.dart';
import 'package:profile_management_app/features/sign_up/presentation/view/dash_board.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class SignupPage extends StatefulWidget {
//   const SignupPage({super.key});

//   @override
//   State<SignupPage> createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> with UiMixin {
//   String selectedRole = "Admin";

//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();
//   final TextEditingController mobileNumberController = TextEditingController();

//   // Store user profile data
//   UserProfile? userProfile;

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           padding: const EdgeInsets.all(40),
//           decoration: const BoxDecoration(
//             gradient: AppColors.primaryGradient, // your gradient here
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text('Sign Up',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                   20.h,
//                   buildInputTextField(
//                     label: 'Username',
//                     controller: usernameController,
//                     type: 'text',
//                     borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                   15.h,
//                   buildInputTextField(
//                     label: 'Email',
//                     controller: emailController,
//                     type: 'email',
//                     borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                   15.h,
//                   buildInputTextField(
//                     label: 'Password',
//                     controller: passwordController,
//                     type: 'password',
//                     borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                   15.h,
//                   buildInputTextField(
//                     controller: confirmPasswordController,
//                     label: 'Confirm Password',
//                     type: 'password',
//                    borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                      15.h,
//                   buildInputTextField(
//                     controller: mobileNumberController,
//                     label: 'Mobile Number',
//                     type: 'password',
//                    borderColor: AppColors.primary,
//                     labelColor: AppColors.primary,
//                     textColor: AppColors.primary,
//                     height: 50,
//                   ),
//                   30.h,
//                   buildActionButton(
//                     height: 40,
//                     width: 150,
//                     backgroundColor: AppColors.primary,
//                     foregroundColor: Color(0xFF2575FC),
//                     'Sign Up',
//                     () {
//                       // Create user profile from signup data
//                       userProfile = UserProfile(
//                         username: usernameController.text,
//                         email: emailController.text,
//                         password: passwordController.text,
//                         confirmPassword: confirmPasswordController.text,
//                         mobileNumber: mobileNumberController.text,
//                         role: selectedRole,
//                       );

//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => DashboardPage(userProfile: userProfile),
//                         ),
//                       );
//                       const SnackBar(content: Text("Signup Successful"));
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class SignupPage extends StatefulWidget {
  
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> with UiMixin {
  String selectedRole = "Admin";

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        
        body: Container(
          height: double.infinity,
             padding: const EdgeInsets.all(40),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
          child: BlocListener<SignUpBloc, SignUpState>(
            listener: (context, state) {
              state.map(
                initial: (_) {},
                loading: (_) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CircularProgressIndicator()),
                  );
                },
                loaded: (_) async {
                  Navigator.pop(context); // Close loading dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Signup Successful")),
                  );

                  final prefs = await SharedPreferences.getInstance();
                  final token = prefs.getString('auth_token') ?? '';

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => DashboardPage(token: token)),
                  );
                },
                error: (e) {
                  Navigator.pop(context); // Close loading dialog
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.failure.message)));
                },
              );
            },
            child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                   mainAxisSize: MainAxisSize.min,
                children: [
                  15.h,
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                  20.h,
                      
                  // Username
                  buildInputTextField(
                    label: 'Username',
                    controller: usernameController,
                    type: 'text',
                    borderColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    textColor: AppColors.primary,
                    height: 50,
                  ),
                  15.h,
                      
                  // Email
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
                      
                  // Password
                  buildInputTextField(
                    label: 'Password',
                    controller: passwordController,
                    type: 'password',
                    borderColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    textColor: AppColors.primary,
                    height: 50,
                  ),
                  15.h,
                      
                  // Confirm Password
                  buildInputTextField(
                    controller: confirmPasswordController,
                    label: 'Confirm Password',
                    type: 'password',
                    borderColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    textColor: AppColors.primary,
                    height: 50,
                  ),
                  15.h,
                      
                  // Mobile
                  buildInputTextField(
                    controller: mobileNumberController,
                    label: 'Mobile Number',
                    type: 'text',
                    borderColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    textColor: AppColors.primary,
                    height: 50,
                  ),
                  30.h,
                      
                  // SIGN UP BUTTON
                  buildActionButton(
                    height: 40,
                    width: 150,
                    backgroundColor: AppColors.primary,
                    foregroundColor: const Color(0xFF2575FC),
                    'Sign Up',
                    () {
                      context.read<SignUpBloc>().add(
                        SignUpEvent.fetchSignUp(
                          fullname: usernameController.text.trim(),
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                          phone: mobileNumberController.text.trim(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
