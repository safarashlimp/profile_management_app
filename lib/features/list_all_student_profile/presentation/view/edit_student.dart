// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:profile_management_app/core/mixins/ui_mixin.dart';
// // import 'package:profile_management_app/core/models/student_model.dart';

// // class EditStudent extends StatefulWidget {
// //   final Student? student;
// //   final Function(Student) onSave;

// //   const EditStudent({
// //     super.key,
// //     this.student,
// //     required this.onSave,
// //   });

// //   @override
// //   State<EditStudent> createState() => _EditStudentState();
// // }

// // class _EditStudentState extends State<EditStudent> with UiMixin {
// //   late TextEditingController idController;
// //   late TextEditingController nameController;
// //   late TextEditingController emailController;
// //   late TextEditingController phoneController;
// //   late TextEditingController dobController;
// //   late TextEditingController addressController;

// //   File? _imageFile;
// //   final ImagePicker _picker = ImagePicker();

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeControllers();
// //   }

// //   void _initializeControllers() {
// //     idController = TextEditingController(text: widget.student?.id ?? '');
// //     nameController = TextEditingController(text: widget.student?.name ?? '');
// //     emailController = TextEditingController(text: widget.student?.email ?? '');
// //     phoneController =
// //         TextEditingController(text: widget.student?.phone ?? '');
// //     dobController =
// //         TextEditingController(text: widget.student?.dateOfBirth ?? '');
// //     addressController =
// //         TextEditingController(text: widget.student?.address ?? '');

// //     if (widget.student?.profileImagePath != null &&
// //         widget.student!.profileImagePath.isNotEmpty) {
// //       _imageFile = File(widget.student!.profileImagePath);
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     idController.dispose();
// //     nameController.dispose();
// //     emailController.dispose();
// //     phoneController.dispose();
// //     dobController.dispose();
// //     addressController.dispose();
// //     super.dispose();
// //   }

// //   Future<void> _pickImage() async {
// //     final pickedFile = await _picker.pickImage(
// //       source: ImageSource.gallery,
// //       imageQuality: 80,
// //     );
// //     if (pickedFile != null) {
// //       setState(() {
// //         _imageFile = File(pickedFile.path);
// //       });
// //     }
// //   }

// //   Widget _buildTextField({
// //     String? label,
// //     required TextEditingController controller,
// //     IconData? icon,
// //     String type = 'text',
// //     bool readOnly = false,
// //   }) {
// //     TextInputType keyboardType = TextInputType.text;
// //     if (type == 'number') {
// //       keyboardType = TextInputType.number;
// //     } else if (type == 'mobile') {
// //       keyboardType = TextInputType.phone;
// //     } else if (type == 'email') {
// //       keyboardType = TextInputType.emailAddress;
// //     }

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         TextFormField(
// //           controller: controller,
// //           readOnly: readOnly,
// //           cursorColor: Colors.white,
// //           keyboardType: keyboardType,
// //           style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
// //           decoration: InputDecoration(
// //             enabledBorder: const UnderlineInputBorder(
// //               borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
// //             ),
// //             focusedBorder: const UnderlineInputBorder(
// //               borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
// //             ),
// //             labelText: label,
// //             labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
// //             suffixIcon: icon != null
// //                 ? Icon(icon, color: Color(0xff406AD7), size: 22)
// //                 : null,
// //             contentPadding: const EdgeInsets.only(bottom: 8.0),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildDateField(
// //     String label,
// //     TextEditingController controller, {
// //     IconData icon = Icons.calendar_today,
// //   }) {
// //     final greenColor = Color(0xFF6A11CB);
// //     final blueColor = Color(0xFF406AD7);

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         TextFormField(
// //           controller: controller,
// //           readOnly: true,
// //           cursorColor: blueColor,
// //           style: const TextStyle(
// //             color: Color(0xff406AD7),
// //             fontSize: 16,
// //           ),
// //           onTap: () async {
// //             FocusScope.of(context).requestFocus(FocusNode());
// //             final DateTime? pickedDate = await showDatePicker(
// //               context: context,
// //               initialDate: DateTime.now(),
// //               firstDate: DateTime(1900),
// //               lastDate: DateTime(2100),
// //               builder: (context, child) {
// //                 return Theme(
// //                   data: Theme.of(context).copyWith(
// //                     colorScheme: ColorScheme.light(
// //                       primary: blueColor,
// //                       onPrimary: Colors.white,
// //                       onSurface: blueColor,
// //                     ),
// //                     textButtonTheme: TextButtonThemeData(
// //                       style: TextButton.styleFrom(foregroundColor: blueColor),
// //                     ),
// //                     dialogTheme: DialogThemeData(backgroundColor: Colors.white),
// //                   ),
// //                   child: child!,
// //                 );
// //               },
// //             );

// //             if (pickedDate != null) {
// //               controller.text =
// //                   "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
// //             }
// //           },
// //           decoration: InputDecoration(
// //             enabledBorder: UnderlineInputBorder(
// //               borderSide: BorderSide(color: greenColor, width: 1.5),
// //             ),
// //             focusedBorder: UnderlineInputBorder(
// //               borderSide: BorderSide(color: greenColor, width: 2.5),
// //             ),
// //             labelText: label,
// //             labelStyle: const TextStyle(color: Color(0xffA6A6A6), fontSize: 12),
// //             suffixIcon: Icon(icon, color: blueColor, size: 22),
// //             contentPadding: const EdgeInsets.only(bottom: 8.0),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   void _saveStudent() {
// //     if (nameController.text.isEmpty ||
// //         emailController.text.isEmpty ||
// //         phoneController.text.isEmpty) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('Please fill all required fields')),
// //       );
// //       return;
// //     }

// //     final updatedStudent = Student(
// //       id: idController.text.isEmpty
// //           ? DateTime.now().millisecondsSinceEpoch.toString()
// //           : idController.text,
// //       name: nameController.text,
// //       email: emailController.text,
// //       phone: phoneController.text,
// //       dateOfBirth: dobController.text,
// //       address: addressController.text,
// //       profileImagePath: _imageFile?.path ?? '',
// //     );

// //     widget.onSave(updatedStudent);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isEditMode = widget.student != null;

// //     return SafeArea(
// //       top: false,
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: Text(isEditMode ? 'Edit Student' : 'Add Student'),
// //           backgroundColor: const Color(0xFF6A11CB),
// //           elevation: 0,
// //           leading: IconButton(
// //             icon: const Icon(Icons.arrow_back),
// //             onPressed: () => Navigator.of(context).pop(),
// //           ),
// //         ),
// //         body: SingleChildScrollView(
// //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
// //           child: Column(
// //             children: [
// //               // Profile Picture
// //               if (isEditMode)
// //                 Padding(
// //                   padding: const EdgeInsets.only(top: 24),
// //                   child: Center(
// //                     child: Container(
// //                       width: 140,
// //                       height: 140,
// //                       decoration: BoxDecoration(
// //                         shape: BoxShape.circle,
// //                         gradient: const SweepGradient(
// //                           colors: [
// //                             Color(0xFF2575FC),
// //                             Color(0xFF6A11CB),
// //                             Color(0xFF2575FC),
// //                             Color(0xFF6A11CB),
// //                             Color(0xFF2575FC),
// //                             Color(0xFF6A11CB),
// //                             Color(0xFF2575FC),
// //                           ],
// //                           stops: [0.0, 1 / 6, 2 / 6, 3 / 6, 4 / 6, 5 / 6, 1.0],
// //                         ),
// //                       ),
// //                       padding: const EdgeInsets.all(6),
// //                       child: Container(
// //                         decoration: const BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           color: Colors.white,
// //                         ),
// //                         padding: const EdgeInsets.all(4),
// //                         child: InkWell(
// //                           onTap: _pickImage,
// //                           child: CircleAvatar(
// //                             radius: 60,
// //                             backgroundColor: Colors.grey[200],
// //                             backgroundImage: _imageFile != null
// //                                 ? FileImage(_imageFile!)
// //                                 : const AssetImage('assets/boy 1.png')
// //                                       as ImageProvider,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               if (isEditMode) const SizedBox(height: 32),

// //               // ID Field (Read-only for edit mode)
// //               if (isEditMode)
// //                 Column(
// //                   children: [
// //                     _buildTextField(
// //                       label: "Student ID",
// //                       controller: idController,
// //                       icon: Icons.badge_outlined,
// //                       type: "text",
// //                       readOnly: true,
// //                     ),
// //                     const SizedBox(height: 20),
// //                   ],
// //                 ),

// //               // Name Field
// //               _buildTextField(
// //                 label: "Full Name",
// //                 controller: nameController,
// //                 icon: Icons.person_outline,
// //                 type: "text",
// //               ),
// //               const SizedBox(height: 20),

// //               // Email Field
// //               _buildTextField(
// //                 label: "Email",
// //                 controller: emailController,
// //                 icon: Icons.email_outlined,
// //                 type: "email",
// //               ),
// //               const SizedBox(height: 20),

// //               // Phone Field
// //               _buildTextField(
// //                 label: 'Phone Number',
// //                 controller: phoneController,
// //                 icon: Icons.phone_outlined,
// //                 type: "mobile",
// //               ),
// //               const SizedBox(height: 20),

// //               // Date of Birth Field
// //               _buildDateField(
// //                 'Date of Birth',
// //                 dobController,
// //                 icon: Icons.calendar_month_outlined,
// //               ),
// //               const SizedBox(height: 20),

// //               // Address Field
// //               _buildTextField(
// //                 label: "Address",
// //                 controller: addressController,
// //                 icon: Icons.location_on_outlined,
// //                 type: "text",
// //               ),

// //               const SizedBox(height: 40),

// //               // Save Button
// //              Row(
// //   children: [
// //     Expanded(
// //       child: buildActionButton(
// //         isEditMode ? 'Update' : 'Save',
// //         _saveStudent,
// //         height: 50,
// //         backgroundColor: const Color(0xFF6A11CB),
// //         foregroundColor: Colors.white,
// //       ),
// //     ),

// //     const SizedBox(width: 16),

// //     Expanded(
// //       child: buildActionButton(
// //         'Cancel',
// //         () => Navigator.of(context).pop(),
// //         height: 50,
// //         backgroundColor: const Color(0xFF2575FC),
// //         foregroundColor: Colors.white,
// //       ),
// //     ),
// //   ],
// // ),


// //               const SizedBox(height: 30),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:profile_management_app/core/mixins/ui_mixin.dart';
// import 'package:profile_management_app/core/models/student_model.dart';

// class EditStudent extends StatefulWidget {
//   final Student? student;
//   final Function(Student) onSave;

//   const EditStudent({super.key, this.student, required this.onSave});

//   @override
//   State<EditStudent> createState() => _EditStudentState();
// }

// class _EditStudentState extends State<EditStudent> with UiMixin {
//   late TextEditingController idController;
//   late TextEditingController registerController;
//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController dobController;
//   late TextEditingController ageController;
//   late TextEditingController addressController;

//   String sexValue = 'Male';
//   String stateValue = 'Cairo';
//   String districtValue = 'Nasr City';

//   File? _imageFile;
//   final ImagePicker _picker = ImagePicker();

//   final List<String> sexOptions = ['Male', 'Female', 'Other'];
//   final List<String> stateOptions = ['Cairo', 'Alexandria', 'Giza'];
//   final Map<String, List<String>> districtOptions = {
//     'Cairo': ['Nasr City', 'Maadi', 'Heliopolis'],
//     'Alexandria': ['Montaza', 'Smouha', 'Stanley'],
//     'Giza': ['Dokki', 'Haram', 'Agouza'],
//   };

//   @override
//   void initState() {
//     super.initState();
//     _initializeControllers();
//   }

//   void _initializeControllers() {
//     idController = TextEditingController(text: widget.student?.id ?? '');
//     registerController =
//         TextEditingController(text: widget.student?.registerNumber ?? '');
//     nameController = TextEditingController(text: widget.student?.name ?? '');
//     emailController = TextEditingController(text: widget.student?.email ?? '');
//     phoneController =
//         TextEditingController(text: widget.student?.phone ?? '');
    
//     // Format DOB for display
//     String dobText = '';
//     if (widget.student?.dateOfBirth != null) {
//       final dob = widget.student!.dateOfBirth;
//       dobText =
//           "${dob.day.toString().padLeft(2, '0')}/${dob.month.toString().padLeft(2, '0')}/${dob.year}";
//     }
//     dobController = TextEditingController(text: dobText);
//     ageController = TextEditingController(
//         text: widget.student != null ? widget.student!.getAge().toString() : '');
    
//     addressController =
//         TextEditingController(text: widget.student?.address ?? '');
//     sexValue = widget.student?.sex ?? 'Male';
//     stateValue = widget.student?.state ?? 'Cairo';
//     districtValue = widget.student?.district ?? 'Nasr City';

//     if (widget.student?.profileImagePath != null &&
//         widget.student!.profileImagePath.isNotEmpty) {
//       _imageFile = File(widget.student!.profileImagePath);
//     }
//   }

//   @override
//   void dispose() {
//     idController.dispose();
//     registerController.dispose();
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     dobController.dispose();
//     ageController.dispose();
//     addressController.dispose();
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

//   int _calculateAge(DateTime dob) {
//     final today = DateTime.now();
//     int age = today.year - dob.year;
//     if (today.month < dob.month ||
//         (today.month == dob.month && today.day < dob.day)) {
//       age--;
//     }
//     return age;
//   }

//   void _updateAge() {
//     if (dobController.text.isNotEmpty) {
//       try {
//         final dobParts = dobController.text.split('/');
//         if (dobParts.length == 3) {
//           final dob = DateTime(int.parse(dobParts[2]), int.parse(dobParts[1]),
//               int.parse(dobParts[0]));
//           final age = _calculateAge(dob);
//           ageController.text = age.toString();
//         }
//       } catch (e) {
//         ageController.text = '';
//       }
//     }
//   }

//   void _saveStudent() {
//     if (nameController.text.isEmpty ||
//         emailController.text.isEmpty ||
//         phoneController.text.isEmpty ||
//         registerController.text.isEmpty ||
//         dobController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please fill all required fields')),
//       );
//       return;
//     }

//     try {
//       final dobParts = dobController.text.split('/');
//       final dob = DateTime(int.parse(dobParts[2]), int.parse(dobParts[1]),
//           int.parse(dobParts[0]));

//       final updatedStudent = Student(
//         id: idController.text.isEmpty
//             ? DateTime.now().millisecondsSinceEpoch.toString()
//             : idController.text,
//         registerNumber: registerController.text,
//         name: nameController.text,
//         sex: sexValue,
//         email: emailController.text,
//         phone: phoneController.text,
//         dateOfBirth: dob,
//         address: addressController.text,
//         state: stateValue,
//         district: districtValue,
//         profileImagePath: _imageFile?.path ?? '',
//       );

//       widget.onSave(updatedStudent);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Invalid date format. Use DD/MM/YYYY')),
//       );
//     }
//   }

//   Widget _buildDateField(
//     String label,
//     TextEditingController controller, {
//     IconData icon = Icons.calendar_today,
//   }) {
//     final greenColor = const Color(0xFF6A11CB);
//     final blueColor = const Color(0xFF406AD7);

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
//           ),
//           onTap: () async {
//             FocusScope.of(context).requestFocus(FocusNode());
//             final DateTime? pickedDate = await showDatePicker(
//               context: context,
//               initialDate: DateTime.now(),
//               firstDate: DateTime(1900),
//               lastDate: DateTime(2100),
//               builder: (context, child) {
//                 return Theme(
//                   data: Theme.of(context).copyWith(
//                     colorScheme: ColorScheme.light(
//                       primary: blueColor,
//                       onPrimary: Colors.white,
//                       onSurface: blueColor,
//                     ),
//                     textButtonTheme: TextButtonThemeData(
//                       style: TextButton.styleFrom(foregroundColor: blueColor),
//                     ),
//                     dialogTheme: const DialogThemeData(
//                         backgroundColor: Colors.white),
//                   ),
//                   child: child!,
//                 );
//               },
//             );

//             if (pickedDate != null) {
//               controller.text =
//                   "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
//               _updateAge();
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

//   @override
//   Widget build(BuildContext context) {
//     final isEditMode = widget.student != null;

//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(isEditMode ? 'Edit Student' : 'Add Student'),
//           backgroundColor: const Color(0xFF6A11CB),
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back),
//             onPressed: () => Navigator.of(context).pop(),
//           ),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           child: Column(
//             children: [
//               // Profile Picture
//               Padding(
//                 padding: const EdgeInsets.only(top: 24),
//                 child: Center(
//                   child: Container(
//                     width: 140,
//                     height: 140,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: const SweepGradient(
//                         colors: [
//                           Color(0xFF2575FC),
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC),
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC),
//                         ],
//                       ),
//                     ),
//                     padding: const EdgeInsets.all(6),
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white,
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
//                                   as ImageProvider,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),

//               // Register Number
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Register Number',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: registerController,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.confirmation_number_outlined,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Full Name
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Full Name',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: nameController,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.person_outline,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Email
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Email',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.email_outlined,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Phone
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Phone Number',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: phoneController,
//                     keyboardType: TextInputType.phone,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.phone_outlined,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Sex Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Sex',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   DropdownButtonFormField<String>(
//                     value: sexValue,
//                     items: sexOptions
//                         .map((e) => DropdownMenuItem(
//                               value: e,
//                               child: Text(e),
//                             ))
//                         .toList(),
//                     onChanged: (val) {
//                       setState(() {
//                         sexValue = val ?? 'Male';
//                       });
//                     },
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Date of Birth
//               _buildDateField(
//                 'Date of Birth',
//                 dobController,
//                 icon: Icons.calendar_month_outlined,
//               ),
//               const SizedBox(height: 20),

//               // Age (Read-only)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Age',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: ageController,
//                     readOnly: true,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.cake_outlined,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Address
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Address',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: addressController,
//                     style: const TextStyle(color: Color(0xff406AD7), fontSize: 16),
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       suffixIcon: const Icon(
//                         Icons.location_on_outlined,
//                         color: Color(0xff406AD7),
//                         size: 22,
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // State Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'State',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   DropdownButtonFormField<String>(
//                     value: stateValue,
//                     items: stateOptions
//                         .map((e) => DropdownMenuItem(
//                               value: e,
//                               child: Text(e),
//                             ))
//                         .toList(),
//                     onChanged: (val) {
//                       setState(() {
//                         stateValue = val ?? 'Cairo';
//                         // Reset district to first option of new state
//                         districtValue = districtOptions[stateValue]!.first;
//                       });
//                     },
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // District Dropdown (depends on state)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'District',
//                     style: TextStyle(
//                       color: Color(0xffA6A6A6),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   DropdownButtonFormField<String>(
//                     value: districtValue,
//                     items: (districtOptions[stateValue] ?? [])
//                         .map((e) => DropdownMenuItem(
//                               value: e,
//                               child: Text(e),
//                             ))
//                         .toList(),
//                     onChanged: (val) {
//                       setState(() {
//                         districtValue = val ?? 'Nasr City';
//                       });
//                     },
//                     decoration: InputDecoration(
//                       enabledBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 2.0),
//                       ),
//                       focusedBorder: const UnderlineInputBorder(
//                         borderSide: BorderSide(color: Color(0xFF6A11CB), width: 3.0),
//                       ),
//                       contentPadding: const EdgeInsets.only(bottom: 8.0),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 40),

//               // Buttons
//               Row(
//                 children: [
//                   Expanded(
//                     child: buildActionButton(
//                       isEditMode ? 'Update' : 'Save',
//                       _saveStudent,
//                       height: 50,
//                       backgroundColor: const Color(0xFF6A11CB),
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: buildActionButton(
//                       'Cancel',
//                       () => Navigator.of(context).pop(),
//                       height: 50,
//                       backgroundColor: const Color(0xFF2575FC),
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:profile_management_app/core/mixins/ui_mixin.dart';
import 'package:profile_management_app/core/models/student_model.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_bloc/students_bloc.dart';

import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_event/students_event.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_state/students_state.dart';

class EditStudent extends StatefulWidget {
  final Student? student;
  final String token;

  const EditStudent({
    super.key,
    this.student,
    required this.token,
  });

  @override
  State<EditStudent> createState() => _EditStudentState();
}

class _EditStudentState extends State<EditStudent> with UiMixin {
  late TextEditingController registerController;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController dobController;
  late TextEditingController ageController;
  late TextEditingController addressController;

  String sexValue = 'Male';
  String stateValue = 'Cairo';
  String districtValue = 'Nasr City';

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  final sexOptions = ['Male', 'Female', 'Other'];
  final stateOptions = ['kerala', 'u p', 'tamil nadu'];

  final Map<String, List<String>> districtOptions = {
    'kerala': ['malappuram', 'kozhikode', 'kochi'],
    'tamil nadu': ['madura', 'abcd', 'aaaaa'],
    'u p': ['asasas', 'Haram', 'rtrtrt'],
  };

  @override
  void initState() {
    super.initState();

    registerController =
        TextEditingController(text: widget.student?.registerNumber ?? '');
    nameController =
        TextEditingController(text: widget.student?.name ?? '');
    emailController =
        TextEditingController(text: widget.student?.email ?? '');
    phoneController =
        TextEditingController(text: widget.student?.phone ?? '');
    addressController =
        TextEditingController(text: widget.student?.address ?? '');

    sexValue = widget.student?.sex ?? 'Male';
    stateValue = widget.student?.state ?? 'kerala';
    districtValue = widget.student?.district ?? 'malappuram';

    dobController = TextEditingController(
      text: widget.student?.dateOfBirth != null
          ? "${widget.student!.dateOfBirth.day.toString().padLeft(2, '0')}/${widget.student!.dateOfBirth.month.toString().padLeft(2, '0')}/${widget.student!.dateOfBirth.year}"
          : '',
    );

    ageController = TextEditingController(
      text: widget.student?.getAge().toString() ?? '',
    );

    if (widget.student?.profileImagePath != null &&
        widget.student!.profileImagePath.isNotEmpty) {
      _imageFile = File(widget.student!.profileImagePath);
    }
  }

  @override
  void dispose() {
    registerController.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dobController.dispose();
    ageController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      setState(() => _imageFile = File(picked.path));
    }
  }

  void _saveStudent() {
    final data = {
      "register_number": registerController.text,
      "full_name": nameController.text,
      "sex": sexValue,
      "email": emailController.text,
      "phone": phoneController.text,
      "dob": dobController.text,
      "address": addressController.text,
      "state": stateValue,
      "district": districtValue,
    };

    final bloc = context.read<StudentsBloc>();

    if (widget.student != null) {
      bloc.add(
        StudentsEvent.updateStudent(
          id: int.parse(widget.student!.id),
          data: data,
          profilePic: _imageFile,
          token: widget.token,
        ),
      );
    } else {
      bloc.add(
        StudentsEvent.addStudent(
          data: data,
          profilePic: _imageFile,
          token: widget.token,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.student != null;

    return BlocListener<StudentsBloc, StudentsState>(
      listener: (context, state) {
        state.whenOrNull(
          loaded: (students) {
            Navigator.pop(context, true);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isEdit
                      ? 'Student updated successfully'
                      : 'Student added successfully',
                ),
              ),
            );
          },
          error: (failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            );
          },
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEdit ? 'Edit Student' : 'Add Student'),
          backgroundColor: const Color(0xFF6A11CB),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: _imageFile != null
                      ? FileImage(_imageFile!)
                      : const AssetImage('assets/boy 1.png')
                          as ImageProvider,
                ),
              ),
              const SizedBox(height: 20),
              _field('Register Number', registerController),
              _field('Full Name', nameController),
              _field('Email', emailController),
              _field('Phone', phoneController),
              _field('DOB (DD/MM/YYYY)', dobController),
              _field('Age', ageController, readOnly: true),
              _field('Address', addressController),

              DropdownButtonFormField<String>(
                value: sexValue,
                items: sexOptions
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => sexValue = v!),
              ),

              DropdownButtonFormField<String>(
                value: stateValue,
                items: stateOptions
                    .map((e) =>
                        DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    stateValue = v!;
                    districtValue = districtOptions[stateValue]!.first;
                  });
                },
              ),

              DropdownButtonFormField(
                value: districtValue,
                items: districtOptions[stateValue]!
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => districtValue = v!),
              ),

              const SizedBox(height: 30),

              buildActionButton(
                isEdit ? 'Update' : 'Save',
                _saveStudent,
                height: 50,
                backgroundColor: const Color(0xFF6A11CB),
                foregroundColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller,
      {bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
