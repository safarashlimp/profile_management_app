// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:profile_management_app/core/mixins/ui_mixin.dart';
// import 'package:profile_management_app/core/models/user_profile_model.dart';


// class UpdateProfileView extends StatefulWidget {
//   final UserProfile? userProfile;
  
//   const UpdateProfileView({super.key, this.userProfile});

//   @override
//   State<UpdateProfileView> createState() => _UpdateProfileViewState();
// }

// class _UpdateProfileViewState extends State<UpdateProfileView> with UiMixin {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController mobileController = TextEditingController();
//   final TextEditingController dateController = TextEditingController();
//   bool hasProfile = true;

//   File? _imageFile;
//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     // Pre-fill if updating an existing profile
//     if (widget.userProfile != null) {
//       nameController.text = widget.userProfile?.fullName ?? '';
//       emailController.text = widget.userProfile?.email ?? '';
//       mobileController.text = widget.userProfile?.mobileNumber ?? '';
//       dateController.text = widget.userProfile?.dateOfBirth ?? '';
      
//       if (widget.userProfile?.profileImagePath != null &&
//           widget.userProfile!.profileImagePath!.isNotEmpty) {
//         _imageFile = File(widget.userProfile!.profileImagePath!);
//       }
      
//       hasProfile = true;
//     } else {
//       hasProfile = false;
//     }
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     mobileController.dispose();
//     dateController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );
//     if (pickedFile != null) {
//       setState(() {
//         _imageFile = File(pickedFile.path);
//       });
//     }
//   }

//   Widget _buildTextField({
//     String? label,
//     required TextEditingController controller,
//     IconData? icon,
//     String type = 'text', // "text", "number", "mobile"
//     String? Function(String?)? validator, // optional validator
//   }) {
//     // Determine keyboard type
//     TextInputType keyboardType = TextInputType.text;
//     if (type == 'number') {
//       keyboardType = TextInputType.number;
//     } else if (type == 'mobile') {
//       keyboardType = TextInputType.phone;
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFormField(
//           controller: controller,
//           cursorColor: Colors.white,
//           keyboardType: keyboardType,
//           style: const TextStyle(color: Color(0xff406AD7), fontSize: 18),
//           validator: validator,
//           decoration: InputDecoration(
//             enabledBorder: const UnderlineInputBorder(
//               borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//             ),
//             focusedBorder: const UnderlineInputBorder(
//               borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//             ),
//             labelText: label,
//             labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
//             suffixIcon: icon != null
//                 ? Icon(icon, color: Color(0xff406AD7), size: 22)
//                 : null,
//             contentPadding: const EdgeInsets.only(bottom: 8.0),
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           child: Column(
//             children: [
//               // Profile Picture
//               Padding(
//                 padding: const EdgeInsets.only(top: 114),
//                 child: Center(
//                   child: Container(
//                     width: 140, // slightly larger than avatar radius * 2
//                     height: 140,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: const SweepGradient(
//                         colors: [
//                           Color(0xFF2575FC), // blue
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC), // blue
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC), // blue
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC),
//                         ],
//                         stops: [0.0, 1 / 6, 2 / 6, 3 / 6, 4 / 6, 5 / 6, 1.0],
//                       ),
//                     ),
//                     padding: const EdgeInsets.all(6), // border thickness
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white, // gap color
//                       ),
//                       padding: const EdgeInsets.all(4),
//                       child: InkWell(
//                         onTap: _pickImage,
//                         child: CircleAvatar(
//                           radius: 60,
//                           backgroundColor: Colors.grey[200],
//                           backgroundImage: _imageFile != null
//                               ? FileImage(_imageFile!)
//                               : const AssetImage('assets/boy 1.png')
//                                     as ImageProvider,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),

//               // Text Fields
//               _buildTextField(
//                 label: "Full Name",
//                 controller: nameController,
//                 icon: Icons.perm_contact_cal_outlined,
//                 type: "text",
//                 //  validator: Validator.validateName
//               ),
//               SizedBox(height: 35),
//               _buildTextField(
//                 label: "Email",
//                 controller: emailController,
//                 icon: Icons.email_outlined,
//                 type: "text",
//                 // validator: Validator.validateEmail
//               ),
//               SizedBox(height: 35),
//               _buildTextField(
//                 label: 'Phone',
//                 controller: mobileController,
//                 icon: Icons.phone_outlined,
//                 type: "mobile",
//                 // validator: Validator.validateMobile
//               ),
//               SizedBox(height: 35),
//               _buildDateField(
//                 'DOB',
//                 dateController,
//                 icon: Icons.calendar_month_outlined,
//               ),
//               SizedBox(height: 20),

//               SizedBox(height: 35),

// hasProfile
//     ? buildActionButton(
//         'Edit Profile',
//         () {
//           // Navigator.push(
//           //   context,
//           //   MaterialPageRoute(
//           //     builder: (_) => UpdateProfilePage(hasProfile: true),
//           //   ),
//           // );
//         },
//         height: 46,
//         width: 195,
//         icon: Icons.edit_outlined,
//         backgroundColor:  Color(0xFF6A11CB),
//         foregroundColor: Colors.white,
//       )
//     : buildActionButton(
//         'Add Profile',
//         () {
//           // Navigator.push(
//           //   context,
//           //   MaterialPageRoute(
//           //     builder: (_) => UpdateProfilePage(hasProfile: false),
//           //   ),
//           // );
//         },
//         height: 46,
//         width: 195,
//         icon: Icons.add,
//         backgroundColor: Color(0xff406AD7),
//         foregroundColor: Colors.white,
//       ),


//               SizedBox(height: 20),

//               SizedBox(height: 35),
//               // buildActionButton(
//               //   'Logout',
//               //   () {},
//               //   height: 46,
//               //   width: 195,
//               //   icon: Icons.logout,
//               //   backgroundColor: Color(0xFF2575FC),
//               //   foregroundColor: Color(0xffffffff),
//               //   labelStyle: TextStyle(
//               //     fontSize: 15,
//               //     fontWeight: FontWeight.w400,
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDateField(
//     String label,
//     TextEditingController controller, {
//     IconData icon = Icons.calendar_today,
//   }) {
//     final greenColor = Color(0xFF6A11CB); // Green underline
//     final blueColor = Color(0xFF406AD7); // Cursor & icon

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFormField(
//           controller: controller,
//           readOnly: true,
//           cursorColor: blueColor,
//           style: const TextStyle(
//             color: Color(0xff406AD7),
//             fontSize: 16,
//           ), // Selected date in black
//           onTap: () async {
//             FocusScope.of(context).requestFocus(FocusNode()); // Close keyboard
//             final DateTime? pickedDate = await showDatePicker(
//               context: context,
//               initialDate: DateTime.now(),
//               firstDate: DateTime(1900),
//               lastDate: DateTime(2100),
//               builder: (context, child) {
//                 return Theme(
//                   data: Theme.of(context).copyWith(
//                     colorScheme: ColorScheme.light(
//                       primary: blueColor, // Header & buttons
//                       onPrimary: Colors.white, // Button text
//                       onSurface: blueColor, // Calendar text
//                     ),
//                     textButtonTheme: TextButtonThemeData(
//                       style: TextButton.styleFrom(foregroundColor: blueColor),
//                     ),
//                     dialogTheme: DialogThemeData(backgroundColor: Colors.white),
//                   ),
//                   child: child!,
//                 );
//               },
//             );

//             if (pickedDate != null) {
//               controller.text =
//                   "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
//             }
//           },
//           decoration: InputDecoration(
//             enabledBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: greenColor, width: 1.5),
//             ),
//             focusedBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: greenColor, width: 2.5),
//             ),
//             labelText: label,
//             labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
//             suffixIcon: Icon(icon, color: blueColor, size: 22),
//             contentPadding: const EdgeInsets.only(bottom: 8.0),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:profile_management_app/core/mixins/ui_mixin.dart';

import 'package:profile_management_app/features/my_profile/domain/entities/profile_entity.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_bloc/profile_bloc.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_event/profile_event.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_state/profile_state.dart';

class UpdateProfileView extends StatefulWidget {
  final ProfileEntity? userProfile;
  final String token;

  const UpdateProfileView({super.key, this.userProfile, required this.token});

  @override
  State<UpdateProfileView> createState() => _UpdateProfileViewState();
}

class _UpdateProfileViewState extends State<UpdateProfileView> with UiMixin {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  bool get hasProfile => widget.userProfile != null;

  @override
  void initState() {
    super.initState();
   
    if (hasProfile) {
      final data = widget.userProfile!.data; // DataEntity
      nameController.text = data.fullName;
      emailController.text = data.email;
      mobileController.text = data.phone;
      dateController.text = data.dateOfBirth;

      if (data.profilePic.isNotEmpty) {
        _imageFile = File(data.profilePic);
      }
    }
  }
  

  Future<void> _pickImage() async {
    final pickedFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () => ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Saving...'))),
          loaded: (profile) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('Profile Updated')));
            Navigator.pop(context);
          },
          error: (failure) => ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(failure.message))),
        );
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                // Profile Picture
                Padding(
                  padding: const EdgeInsets.only(top: 114),
                  child: Center(
                    child: InkWell(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: _imageFile != null
                            ? FileImage(_imageFile!)
                            : const AssetImage('assets/boy 1.png')
                                as ImageProvider,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                _buildTextField('Full Name', nameController, Icons.person),
                const SizedBox(height: 35),
                _buildTextField('Email', emailController, Icons.email),
                const SizedBox(height: 35),
                _buildTextField('Phone', mobileController, Icons.phone),
                const SizedBox(height: 35),
                _buildDateField('DOB', dateController, icon: Icons.calendar_month),
                const SizedBox(height: 35),

                buildActionButton(
                  hasProfile ? 'Edit Profile' : 'Add Profile',
                  () {
                    final data = {
                      "full_name": nameController.text,
                      "email": emailController.text,
                      "mobile": mobileController.text,
                      "dob": dateController.text,
                    };
                  if (hasProfile && widget.userProfile != null) {
  context.read<ProfileBloc>().add(
    ProfileEvent.updateProfile(
      id: widget.userProfile!.data.id,
// ✅ provide the profile ID here
      data: data,
      photo: _imageFile,
      token: widget.token,
    ),
  );
                    } else {
                      context.read<ProfileBloc>().add(ProfileEvent.addProfile(
                            data: data,
                            photo: _imageFile,
                            token: widget.token,
                          ));
                    }
                  },
                  height: 46,
                  width: 195,
                  icon: hasProfile ? Icons.edit_outlined : Icons.add,
                  backgroundColor:
                      hasProfile ? const Color(0xFF6A11CB) : const Color(0xff406AD7),
                  foregroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      cursorColor: const Color(0xFF406AD7),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
        suffixIcon: Icon(icon, color: const Color(0xFF406AD7)),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF6A11CB), width: 1.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.5),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, TextEditingController controller,
      {IconData icon = Icons.calendar_today}) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      cursorColor: const Color(0xFF406AD7),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
        suffixIcon: Icon(icon, color: const Color(0xFF406AD7)),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF6A11CB), width: 1.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.5),
        ),
      ),
      onTap: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        final picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          builder: (context, child) => Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: const Color(0xFF406AD7),
                onPrimary: Colors.white,
                onSurface: const Color(0xFF406AD7),
              ),
            ),
            child: child!,
          ),
        );
        if (picked != null) {
          controller.text =
              "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
        }
      },
    );
  }

}