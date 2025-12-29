// // import 'package:flutter/material.dart';
// // import 'package:profile_management_app/core/mixins/ui_mixin.dart';
// // import 'package:profile_management_app/core/models/student_model.dart';
// // import 'edit_student.dart';

// // class StudentProfileList extends StatefulWidget {
// //   const StudentProfileList({super.key});

// //   @override
// //   State<StudentProfileList> createState() => _StudentProfileListState();
// // }

// // class _StudentProfileListState extends State<StudentProfileList> with UiMixin {
// //   final TextEditingController searchController = TextEditingController();
// //   List<Student> students = [
// //     Student(
// //       id: '1',
// //       name: 'Ahmed Ali',
// //       email: 'ahmed@example.com',
// //       phone: '1234567890',
// //       dateOfBirth: '01/01/2000',
// //       address: 'Cairo, Egypt',
// //     ),
// //     Student(
// //       id: '2',
// //       name: 'Fatima Hassan',
// //       email: 'fatima@example.com',
// //       phone: '0987654321',
// //       dateOfBirth: '05/03/1999',
// //       address: 'Alexandria, Egypt',
// //     ),
// //     Student(
// //       id: '3',
// //       name: 'Mohammed Ibrahim',
// //       email: 'mohammed@example.com',
// //       phone: '5555666777',
// //       dateOfBirth: '12/12/2001',
// //       address: 'Giza, Egypt',
// //     ),
// //   ];

// //   List<Student> filteredStudents = [];

// //   @override
// //   void initState() {
// //     super.initState();
// //     filteredStudents = students;
// //     searchController.addListener(_filterStudents);
// //   }

// //   @override
// //   void dispose() {
// //     searchController.dispose();
// //     super.dispose();
// //   }

// //   void _filterStudents() {
// //     final query = searchController.text.toLowerCase();
// //     setState(() {
// //       if (query.isEmpty) {
// //         filteredStudents = students;
// //       } else {
// //         filteredStudents = students
// //             .where(
// //               (student) =>
// //                   student.name.toLowerCase().contains(query) ||
// //                   student.email.toLowerCase().contains(query) ||
// //                   student.phone.contains(query),
// //             )
// //             .toList();
// //       }
// //     });
// //   }

// //   void _deleteStudent(String id) {
// //     showDialog(
// //       context: context,
// //       builder: (BuildContext context) {
// //         return AlertDialog(
// //           title: const Text('Delete Student'),
// //           content: const Text('Are you sure you want to delete this student?'),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.of(context).pop(),
// //               child: const Text('Cancel'),
// //             ),
// //             TextButton(
// //               onPressed: () {
// //                 setState(() {
// //                   students.removeWhere((student) => student.id == id);
// //                   _filterStudents();
// //                 });
// //                 Navigator.of(context).pop();
// //                 ScaffoldMessenger.of(context).showSnackBar(
// //                   const SnackBar(content: Text('Student deleted successfully')),
// //                 );
// //               },
// //               child: const Text('Delete'),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }

// //   void _navigateToEditStudent(Student? student) {
// //     Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) => EditStudent(
// //           student: student,
// //           onSave: (updatedStudent) {
// //             setState(() {
// //               if (student != null) {
// //                 // Update existing student
// //                 final index = students.indexWhere((s) => s.id == student.id);
// //                 if (index != -1) {
// //                   students[index] = updatedStudent;
// //                 }
// //               } else {
// //                 // Add new student
// //                 students.add(updatedStudent);
// //               }
// //               _filterStudents();
// //             });
// //             Navigator.of(context).pop();
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(
// //                 content: Text(
// //                   student != null
// //                       ? 'Student updated successfully'
// //                       : 'Student added successfully',
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return SafeArea(
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: const Text('Student Directory'),
// //           elevation: 0,
// //           backgroundColor: const Color(0xFF6A11CB),
// //         ),
// //         body: Stack(
// //           children: [
// //             SingleChildScrollView(
// //               child: Padding(
// //                 padding: const EdgeInsets.all(16.0),
// //                 child: Column(
// //                   children: [
// //                     // Search Bar
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         borderRadius: BorderRadius.circular(10),
// //                         border: Border.all(
// //                           color: const Color(0xFF6A11CB),
// //                           width: 2,
// //                         ),
// //                       ),
// //                       child: TextField(
// //                         controller: searchController,
// //                         decoration: InputDecoration(
// //                           hintText: 'Search by name, email, or phone',
// //                           hintStyle: const TextStyle(color: Color(0xffA6A6A6)),
// //                           prefixIcon: const Icon(
// //                             Icons.search,
// //                             color: Color(0xFF6A11CB),
// //                           ),
// //                           border: InputBorder.none,
// //                           contentPadding: const EdgeInsets.symmetric(
// //                             horizontal: 16,
// //                             vertical: 12,
// //                           ),
// //                         ),
// //                         style: const TextStyle(color: Color(0xff406AD7)),
// //                       ),
// //                     ),

// //                     // const SizedBox(height: 20),

// //                     // // Add Button
// //                     // buildActionButton(
// //                     //   'Add New Student',
// //                     //   () => _navigateToEditStudent(null),
// //                     //   height: 50,
// //                     //   width: double.infinity,
// //                     //   backgroundColor: const Color(0xFF2575FC),
// //                     //   foregroundColor: Colors.white,
// //                     //   icon: Icons.add,
// //                     // ),
// //                     const SizedBox(height: 20),

// //                     // Student List or Empty State
// //                     if (filteredStudents.isEmpty)
// //                       Center(
// //                         child: Padding(
// //                           padding: const EdgeInsets.symmetric(vertical: 40),
// //                           child: Column(
// //                             children: [
// //                               Icon(
// //                                 Icons.person_outline,
// //                                 size: 64,
// //                                 color: Colors.grey[400],
// //                               ),
// //                               const SizedBox(height: 16),
// //                               Text(
// //                                 'No students found',
// //                                 style: Theme.of(context).textTheme.titleLarge,
// //                               ),
// //                               const SizedBox(height: 8),
// //                               Text(
// //                                 'Add a new student to get started',
// //                                 style: TextStyle(color: Colors.grey[600]),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       )
// //                     else
// //                       ListView.builder(
// //                         shrinkWrap: true,
// //                         physics: const NeverScrollableScrollPhysics(),
// //                         itemCount: filteredStudents.length,
// //                         itemBuilder: (context, index) {
// //                           final student = filteredStudents[index];
// //                           return Padding(
// //                             padding: const EdgeInsets.only(bottom: 16),
// //                             child: Container(
// //                               decoration: BoxDecoration(
// //                                 borderRadius: BorderRadius.circular(12),
// //                                 border: Border.all(
// //                                   color: const Color(0xFF6A11CB),
// //                                   width: 1.5,
// //                                 ),
// //                                 color: Colors.white,
// //                               ),
// //                               child: Padding(
// //                                 padding: const EdgeInsets.all(16),
// //                                 child: Column(
// //                                   crossAxisAlignment: CrossAxisAlignment.start,
// //                                   children: [
// //                                     // Student Name and ID
// //                                     Row(
// //                                       mainAxisAlignment:
// //                                           MainAxisAlignment.spaceBetween,
// //                                       children: [
// //                                         Expanded(
// //                                           child: Column(
// //                                             crossAxisAlignment:
// //                                                 CrossAxisAlignment.start,
// //                                             children: [
// //                                               Text(
// //                                                 student.name,
// //                                                 style: const TextStyle(
// //                                                   fontSize: 18,
// //                                                   fontWeight: FontWeight.bold,
// //                                                   color: Color(0xff406AD7),
// //                                                 ),
// //                                               ),
// //                                               const SizedBox(height: 4),
// //                                               Text(
// //                                                 'ID: ${student.id}',
// //                                                 style: TextStyle(
// //                                                   fontSize: 12,
// //                                                   color: Colors.grey[600],
// //                                                 ),
// //                                               ),
// //                                             ],
// //                                           ),
// //                                         ),
// //                                         CircleAvatar(
// //                                           radius: 30,
// //                                           backgroundColor: const Color(
// //                                             0xFF6A11CB,
// //                                           ).withValues(alpha: 0.2),
// //                                           child: Text(
// //                                             student.name[0].toUpperCase(),
// //                                             style: const TextStyle(
// //                                               fontSize: 24,
// //                                               fontWeight: FontWeight.bold,
// //                                               color: Color(0xFF6A11CB),
// //                                             ),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),

// //                                     const SizedBox(height: 12),

// //                                     // Student Details
// //                                     _buildDetailRow(
// //                                       icon: Icons.email_outlined,
// //                                       label: 'Email',
// //                                       value: student.email,
// //                                     ),
// //                                     const SizedBox(height: 8),
// //                                     _buildDetailRow(
// //                                       icon: Icons.phone_outlined,
// //                                       label: 'Phone',
// //                                       value: student.phone,
// //                                     ),
// //                                     const SizedBox(height: 8),
// //                                     _buildDetailRow(
// //                                       icon: Icons.calendar_today_outlined,
// //                                       label: 'DOB',
// //                                       value: student.dateOfBirth,
// //                                     ),
// //                                     const SizedBox(height: 8),
// //                                     _buildDetailRow(
// //                                       icon: Icons.location_on_outlined,
// //                                       label: 'Address',
// //                                       value: student.address,
// //                                     ),

// //                                     const SizedBox(height: 16),

// //                                     // Action Buttons
// //                                     Row(
// //                                       children: [
// //                                         Expanded(
// //                                           child: buildActionButton(
// //                                             'Edit',
// //                                             () =>
// //                                                 _navigateToEditStudent(student),
// //                                             height: 40,
// //                                             backgroundColor: const Color(
// //                                               0xFF6A11CB,
// //                                             ),
// //                                             foregroundColor: Colors.white,
// //                                             icon: Icons.edit_outlined,
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 12),
// //                                         Expanded(
// //                                           child: buildActionButton(
// //                                             'Delete',
// //                                             () => _deleteStudent(student.id),
// //                                             height: 40,
// //                                             backgroundColor: const Color(
// //                                               0xFF2575FC,
// //                                             ),
// //                                             foregroundColor: Colors.white,
// //                                             icon: Icons.delete_outlined,
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Positioned(
// //               bottom: 16,

// //               right: 16,
// //               child: FloatingActionButton(
// //                 shape: CircleBorder(),

// //                 onPressed: () {
// //                   _navigateToEditStudent(null);
// //                   // Navigate to Add Page
// //                 },

// //                 backgroundColor: Color(0xFF6A11CB),
// //                 child: Icon(Icons.add, size: 32, color: Colors.white),
// //               ),
            
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDetailRow({
// //     required IconData icon,
// //     required String label,
// //     required String value,
// //   }) {
// //     return Row(
// //       children: [
// //         Icon(icon, size: 18, color: const Color(0xFF6A11CB)),
// //         const SizedBox(width: 8),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 label,
// //                 style: const TextStyle(
// //                   fontSize: 10,
// //                   color: Color(0xffA6A6A6),
// //                   fontWeight: FontWeight.w500,
// //                 ),
// //               ),
// //               const SizedBox(height: 2),
// //               Text(
// //                 value,
// //                 style: const TextStyle(
// //                   fontSize: 14,
// //                   color: Color(0xff406AD7),
// //                   fontWeight: FontWeight.w500,
// //                 ),
// //                 maxLines: 1,
// //                 overflow: TextOverflow.ellipsis,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:profile_management_app/core/mixins/ui_mixin.dart';
// import 'package:profile_management_app/core/models/student_model.dart';
// import 'edit_student.dart';

// class StudentProfileList extends StatefulWidget {
//   const StudentProfileList({super.key});

//   @override
//   State<StudentProfileList> createState() => _StudentProfileListState();
// }

// class _StudentProfileListState extends State<StudentProfileList> with UiMixin {
//   final TextEditingController searchController = TextEditingController();

//     List<Student> students = [
//     Student(
//       id: '1',
//       registerNumber: 'REG001',
//       name: 'Ahmed Ali',
//       email: 'ahmed@example.com',
//       phone: '1234567890',
//       dateOfBirth: DateTime(2000, 1, 1),
//       sex: 'Male',
//       address: 'Cairo, Egypt',
//       state: 'Cairo',
//       district: 'Nasr City',
//     ),
//     Student(
//       id: '2',
//       registerNumber: 'REG002',
//       name: 'Fatima Hassan',
//       email: 'fatima@example.com',
//       phone: '0987654321',
//       dateOfBirth: DateTime(1999, 3, 5),
//       sex: 'Female',
//       address: 'Alexandria, Egypt',
//       state: 'Alexandria',
//       district: 'Montaza',
//     ),
//     Student(
//       id: '3',
//       registerNumber: 'REG003',
//       name: 'Mohammed Ibrahim',
//       email: 'mohammed@example.com',
//       phone: '5555666777',
//       dateOfBirth: DateTime(2001, 12, 12),
//       sex: 'Male',
//       address: 'Giza, Egypt',
//       state: 'Giza',
//       district: 'Dokki',
//     ),
//   ];

//   List<Student> filteredStudents = [];

//   @override
//   void initState() {
//     super.initState();
//     filteredStudents = students;
//     searchController.addListener(_filterStudents);
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }

//   void _filterStudents() {
//     final query = searchController.text.toLowerCase();
//     setState(() {
//       if (query.isEmpty) {
//         filteredStudents = students;
//       } else {
//         filteredStudents = students
//             .where(
//               (student) =>
//                   student.name.toLowerCase().contains(query) ||
//                   student.email.toLowerCase().contains(query) ||
//                   student.phone.contains(query) ||
//                   student.registerNumber.toLowerCase().contains(query),
//             )
//             .toList();
//       }
//     });
//   }

//   void _deleteStudent(String id) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Delete Student'),
//           content: const Text('Are you sure you want to delete this student?'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('Cancel'),
//             ),
//             TextButton(
//               onPressed: () {
//                 setState(() {
//                   students.removeWhere((student) => student.id == id);
//                   _filterStudents();
//                 });
//                 Navigator.of(context).pop();
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Student deleted successfully')),
//                 );
//               },
//               child: const Text('Delete'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _navigateToEditStudent(Student? student) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => EditStudent(
//           student: student,
//           onSave: (updatedStudent) {
//             setState(() {
//               if (student != null) {
//                 final index = students.indexWhere((s) => s.id == student.id);
//                 if (index != -1) students[index] = updatedStudent;
//               } else {
//                 students.add(updatedStudent);
//               }
//               _filterStudents();
//             });
//             Navigator.of(context).pop();
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   student != null
//                       ? 'Student updated successfully'
//                       : 'Student added successfully',
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Student Directory'),
//           elevation: 0,
//           backgroundColor: const Color(0xFF6A11CB),
//         ),
//         body: Stack(
//           children: [
//             SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     // Search Bar
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           color: const Color(0xFF6A11CB),
//                           width: 2,
//                         ),
//                       ),
//                       child: TextField(
//                         controller: searchController,
//                         decoration: InputDecoration(
//                           hintText: 'Search by name, email, phone, or register number',
//                           hintStyle: const TextStyle(color: Color(0xffA6A6A6)),
//                           prefixIcon: const Icon(
//                             Icons.search,
//                             color: Color(0xFF6A11CB),
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 12,
//                           ),
//                         ),
//                         style: const TextStyle(color: Color(0xff406AD7)),
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     if (filteredStudents.isEmpty)
//                       Center(
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 40),
//                           child: Column(
//                             children: [
//                               Icon(
//                                 Icons.person_outline,
//                                 size: 64,
//                                 color: Colors.grey[400],
//                               ),
//                               const SizedBox(height: 16),
//                               Text(
//                                 'No students found',
//                                 style: Theme.of(context).textTheme.titleLarge,
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 'Add a new student to get started',
//                                 style: TextStyle(color: Colors.grey[600]),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     else
//                       ListView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: filteredStudents.length,
//                         itemBuilder: (context, index) {
//                           final student = filteredStudents[index];
//                           return Padding(
//                             padding: const EdgeInsets.only(bottom: 16),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 border: Border.all(
//                                   color: const Color(0xFF6A11CB),
//                                   width: 1.5,
//                                 ),
//                                 color: Colors.white,
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(16),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     // Student Name and Register Number
//                                     Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 student.name,
//                                                 style: const TextStyle(
//                                                   fontSize: 18,
//                                                   fontWeight: FontWeight.bold,
//                                                   color: Color(0xff406AD7),
//                                                 ),
//                                               ),
//                                               const SizedBox(height: 4),
//                                               Text(
//                                                 'Register No: ${student.registerNumber}',
//                                                 style: TextStyle(
//                                                   fontSize: 12,
//                                                   color: Colors.grey[600],
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         CircleAvatar(
//                                           radius: 30,
//                                           backgroundColor: const Color(0xFF6A11CB).withAlpha(50),
//                                           child: Text(
//                                             student.name[0].toUpperCase(),
//                                             style: const TextStyle(
//                                               fontSize: 24,
//                                               fontWeight: FontWeight.bold,
//                                               color: Color(0xFF6A11CB),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 12),

//                                     // Student Details
//                                     _buildDetailRow(
//                                       icon: Icons.email_outlined,
//                                       label: 'Email',
//                                       value: student.email,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.phone_outlined,
//                                       label: 'Phone',
//                                       value: student.phone,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.person_outline,
//                                       label: 'Sex',
//                                       value: student.sex,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.calendar_today_outlined,
//                                       label: 'DOB',
//                                       value: '${student.dateOfBirth.toLocal()}'.split(' ')[0],
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.cake_outlined,
//                                       label: 'Age',
//                                       value: '${student.getAge()}',
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.location_on_outlined,
//                                       label: 'Address',
//                                       value: student.address,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.location_city_outlined,
//                                       label: 'State',
//                                       value: student.state,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.map_outlined,
//                                       label: 'District',
//                                       value: student.district,
//                                     ),
//                                     const SizedBox(height: 16),

//                                     // Action Buttons
//                                     Row(
//                                       children: [
//                                         Expanded(
//                                           child: buildActionButton(
//                                             'Edit',
//                                             () => _navigateToEditStudent(student),
//                                             height: 40,
//                                             backgroundColor: const Color(0xFF6A11CB),
//                                             foregroundColor: Colors.white,
//                                             icon: Icons.edit_outlined,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 12),
//                                         Expanded(
//                                           child: buildActionButton(
//                                             'Delete',
//                                             () => _deleteStudent(student.id),
//                                             height: 40,
//                                             backgroundColor: const Color(0xFF2575FC),
//                                             foregroundColor: Colors.white,
//                                             icon: Icons.delete_outlined,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//             Positioned(
//               bottom: 16,
//               right: 16,
//               child: FloatingActionButton(
//                 shape: const CircleBorder(),
//                 onPressed: () => _navigateToEditStudent(null),
//                 backgroundColor: const Color(0xFF6A11CB),
//                 child: const Icon(Icons.add, size: 32, color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailRow({
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, size: 18, color: const Color(0xFF6A11CB)),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 10,
//                   color: Color(0xffA6A6A6),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Color(0xff406AD7),
//                   fontWeight: FontWeight.w500,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:profile_management_app/core/mixins/ui_mixin.dart';
import 'package:profile_management_app/core/models/student_model.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/entities/students_entity.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_bloc/students_bloc.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_event/students_event.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_state/students_state.dart';

import 'edit_student.dart';

class StudentProfileList extends StatefulWidget {
  final String token;
  final StudentsEntity ?student;

  const StudentProfileList({super.key, this.student, required this.token});

  @override
  State<StudentProfileList> createState() => _StudentProfileListState();
}

class _StudentProfileListState extends State<StudentProfileList>
    with UiMixin {
  final TextEditingController searchController = TextEditingController();

  List<StudentsEntity> students = [];
  List<StudentsEntity> filteredStudents = [];

  @override
  void initState() {
    super.initState();
    _fetchStudents();
    searchController.addListener(_filterStudents);
  }

  void _fetchStudents() {
    context.read<StudentsBloc>().add(
          StudentsEvent.getStudents(token: widget.token),
        );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterStudents() {
    final query = searchController.text.toLowerCase();

    setState(() {
      if (query.isEmpty) {
        filteredStudents = students;
      } else {
        filteredStudents = students.where((student) {
          return student.data.fullName.toLowerCase().contains(query) ||

              student.data.email.toLowerCase().contains(query) ||
              student.data.mobileNumber.contains(query) ||
              student.data.registerNumber.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _deleteStudent(StudentsEntity student) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Student'),
        content: const Text('Are you sure you want to delete this student?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<StudentsBloc>().add(
                    StudentsEvent.deleteStudent(
                      id: student.data.id, 
                      token: widget.token,
                    ),
                  );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _navigateToEditStudent(StudentsEntity? student) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditStudent(
        //  student: student,
          token: widget.token,
        ),
      ),
    );

    if (result == true) {
      _fetchStudents(); // 🔄 refresh list
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Directory'),
          backgroundColor: const Color(0xFF6A11CB),
        ),
        body: BlocConsumer<StudentsBloc, StudentsState>(
          listener: (context, state) {
            state.whenOrNull(
              error: (failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(failure.message)),
                );
              },
              loaded: (students) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Operation successful')),
                );
              },
            );
          },
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: (students) => Center(child: CircularProgressIndicator(),),
              // loading: () => const Center(child: CircularProgressIndicator()),
              error: (failure) => Center(child: Text(failure.message)),
              loaded: (students) {
               // final bloc = context.read<StudentsBloc>();
             // this.students = students;
  filteredStudents = students;

                return _buildContent();
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: const Color(0xFF6A11CB),
          onPressed: () => _navigateToEditStudent(null),
          child: const Icon(Icons.add, color: Colors.white, size: 32),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSearchBar(),
          const SizedBox(height: 20),
          filteredStudents.isEmpty
              ? _buildEmptyState()
              : _buildStudentList(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF6A11CB), width: 2),
      ),
      child: TextField(
        controller: searchController,
        decoration: const InputDecoration(
          hintText: 'Search by name, email, phone, register number',
          prefixIcon: Icon(Icons.search, color: Color(0xFF6A11CB)),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(Icons.person_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text('No students found'),
        ],
      ),
    );
  }

  Widget _buildStudentList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredStudents.length,
      itemBuilder: (context, index) {
        final student = filteredStudents[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildStudentCard(student),
        );
      },
    );
  }

  Widget _buildStudentCard(StudentsEntity student) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF6A11CB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(student.data.fullName,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff406AD7))),
          const SizedBox(height: 6),
          Text('Register No: ${student.data.registerNumber}'),
          const SizedBox(height: 12),
          _buildDetailRow(
              icon: Icons.email, label: 'Email', value: student.data.email),
          _buildDetailRow(
              icon: Icons.phone, label: 'Phone', value: student.data.mobileNumber),
          _buildDetailRow(
              icon: Icons.cake, label: 'Age', value: '${student.data.age}'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: buildActionButton(
                  'Edit',
                  () => _navigateToEditStudent(student),
                  height: 40,
                  backgroundColor: const Color(0xFF6A11CB),
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: buildActionButton(
                  'Delete',
                  () => _deleteStudent(student),
                  height: 40,
                  backgroundColor: const Color(0xFF2575FC),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF6A11CB)),
          const SizedBox(width: 8),
          Text('$label: $value'),
        ],
      ),
    );
  }
}
