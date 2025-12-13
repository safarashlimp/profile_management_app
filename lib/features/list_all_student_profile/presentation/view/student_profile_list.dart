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
//   List<Student> students = [
//     Student(
//       id: '1',
//       name: 'Ahmed Ali',
//       email: 'ahmed@example.com',
//       phone: '1234567890',
//       dateOfBirth: '01/01/2000',
//       address: 'Cairo, Egypt',
//     ),
//     Student(
//       id: '2',
//       name: 'Fatima Hassan',
//       email: 'fatima@example.com',
//       phone: '0987654321',
//       dateOfBirth: '05/03/1999',
//       address: 'Alexandria, Egypt',
//     ),
//     Student(
//       id: '3',
//       name: 'Mohammed Ibrahim',
//       email: 'mohammed@example.com',
//       phone: '5555666777',
//       dateOfBirth: '12/12/2001',
//       address: 'Giza, Egypt',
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
//                   student.phone.contains(query),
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
//                 // Update existing student
//                 final index = students.indexWhere((s) => s.id == student.id);
//                 if (index != -1) {
//                   students[index] = updatedStudent;
//                 }
//               } else {
//                 // Add new student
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
//                           hintText: 'Search by name, email, or phone',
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

//                     // const SizedBox(height: 20),

//                     // // Add Button
//                     // buildActionButton(
//                     //   'Add New Student',
//                     //   () => _navigateToEditStudent(null),
//                     //   height: 50,
//                     //   width: double.infinity,
//                     //   backgroundColor: const Color(0xFF2575FC),
//                     //   foregroundColor: Colors.white,
//                     //   icon: Icons.add,
//                     // ),
//                     const SizedBox(height: 20),

//                     // Student List or Empty State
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
//                                     // Student Name and ID
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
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
//                                                 'ID: ${student.id}',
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
//                                           backgroundColor: const Color(
//                                             0xFF6A11CB,
//                                           ).withValues(alpha: 0.2),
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
//                                       icon: Icons.calendar_today_outlined,
//                                       label: 'DOB',
//                                       value: student.dateOfBirth,
//                                     ),
//                                     const SizedBox(height: 8),
//                                     _buildDetailRow(
//                                       icon: Icons.location_on_outlined,
//                                       label: 'Address',
//                                       value: student.address,
//                                     ),

//                                     const SizedBox(height: 16),

//                                     // Action Buttons
//                                     Row(
//                                       children: [
//                                         Expanded(
//                                           child: buildActionButton(
//                                             'Edit',
//                                             () =>
//                                                 _navigateToEditStudent(student),
//                                             height: 40,
//                                             backgroundColor: const Color(
//                                               0xFF6A11CB,
//                                             ),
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
//                                             backgroundColor: const Color(
//                                               0xFF2575FC,
//                                             ),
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
//                 shape: CircleBorder(),

//                 onPressed: () {
//                   _navigateToEditStudent(null);
//                   // Navigate to Add Page
//                 },

//                 backgroundColor: Color(0xFF6A11CB),
//                 child: Icon(Icons.add, size: 32, color: Colors.white),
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
import 'package:profile_management_app/core/mixins/ui_mixin.dart';
import 'package:profile_management_app/core/models/student_model.dart';
import 'edit_student.dart';

class StudentProfileList extends StatefulWidget {
  const StudentProfileList({super.key});

  @override
  State<StudentProfileList> createState() => _StudentProfileListState();
}

class _StudentProfileListState extends State<StudentProfileList> with UiMixin {
  final TextEditingController searchController = TextEditingController();

    List<Student> students = [
    Student(
      id: '1',
      registerNumber: 'REG001',
      name: 'Ahmed Ali',
      email: 'ahmed@example.com',
      phone: '1234567890',
      dateOfBirth: DateTime(2000, 1, 1),
      sex: 'Male',
      address: 'Cairo, Egypt',
      state: 'Cairo',
      district: 'Nasr City',
    ),
    Student(
      id: '2',
      registerNumber: 'REG002',
      name: 'Fatima Hassan',
      email: 'fatima@example.com',
      phone: '0987654321',
      dateOfBirth: DateTime(1999, 3, 5),
      sex: 'Female',
      address: 'Alexandria, Egypt',
      state: 'Alexandria',
      district: 'Montaza',
    ),
    Student(
      id: '3',
      registerNumber: 'REG003',
      name: 'Mohammed Ibrahim',
      email: 'mohammed@example.com',
      phone: '5555666777',
      dateOfBirth: DateTime(2001, 12, 12),
      sex: 'Male',
      address: 'Giza, Egypt',
      state: 'Giza',
      district: 'Dokki',
    ),
  ];

  List<Student> filteredStudents = [];

  @override
  void initState() {
    super.initState();
    filteredStudents = students;
    searchController.addListener(_filterStudents);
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
        filteredStudents = students
            .where(
              (student) =>
                  student.name.toLowerCase().contains(query) ||
                  student.email.toLowerCase().contains(query) ||
                  student.phone.contains(query) ||
                  student.registerNumber.toLowerCase().contains(query),
            )
            .toList();
      }
    });
  }

  void _deleteStudent(String id) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Student'),
          content: const Text('Are you sure you want to delete this student?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  students.removeWhere((student) => student.id == id);
                  _filterStudents();
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Student deleted successfully')),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToEditStudent(Student? student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditStudent(
          student: student,
          onSave: (updatedStudent) {
            setState(() {
              if (student != null) {
                final index = students.indexWhere((s) => s.id == student.id);
                if (index != -1) students[index] = updatedStudent;
              } else {
                students.add(updatedStudent);
              }
              _filterStudents();
            });
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  student != null
                      ? 'Student updated successfully'
                      : 'Student added successfully',
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Directory'),
          elevation: 0,
          backgroundColor: const Color(0xFF6A11CB),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFF6A11CB),
                          width: 2,
                        ),
                      ),
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search by name, email, phone, or register number',
                          hintStyle: const TextStyle(color: Color(0xffA6A6A6)),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Color(0xFF6A11CB),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        style: const TextStyle(color: Color(0xff406AD7)),
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (filteredStudents.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Icon(
                                Icons.person_outline,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No students found',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Add a new student to get started',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredStudents.length,
                        itemBuilder: (context, index) {
                          final student = filteredStudents[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF6A11CB),
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Student Name and Register Number
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                student.name,
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xff406AD7),
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                'Register No: ${student.registerNumber}',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey[600],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        CircleAvatar(
                                          radius: 30,
                                          backgroundColor: const Color(0xFF6A11CB).withAlpha(50),
                                          child: Text(
                                            student.name[0].toUpperCase(),
                                            style: const TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF6A11CB),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),

                                    // Student Details
                                    _buildDetailRow(
                                      icon: Icons.email_outlined,
                                      label: 'Email',
                                      value: student.email,
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.phone_outlined,
                                      label: 'Phone',
                                      value: student.phone,
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.person_outline,
                                      label: 'Sex',
                                      value: student.sex,
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.calendar_today_outlined,
                                      label: 'DOB',
                                      value: '${student.dateOfBirth.toLocal()}'.split(' ')[0],
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.cake_outlined,
                                      label: 'Age',
                                      value: '${student.getAge()}',
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.location_on_outlined,
                                      label: 'Address',
                                      value: student.address,
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.location_city_outlined,
                                      label: 'State',
                                      value: student.state,
                                    ),
                                    const SizedBox(height: 8),
                                    _buildDetailRow(
                                      icon: Icons.map_outlined,
                                      label: 'District',
                                      value: student.district,
                                    ),
                                    const SizedBox(height: 16),

                                    // Action Buttons
                                    Row(
                                      children: [
                                        Expanded(
                                          child: buildActionButton(
                                            'Edit',
                                            () => _navigateToEditStudent(student),
                                            height: 40,
                                            backgroundColor: const Color(0xFF6A11CB),
                                            foregroundColor: Colors.white,
                                            icon: Icons.edit_outlined,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: buildActionButton(
                                            'Delete',
                                            () => _deleteStudent(student.id),
                                            height: 40,
                                            backgroundColor: const Color(0xFF2575FC),
                                            foregroundColor: Colors.white,
                                            icon: Icons.delete_outlined,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              right: 16,
              child: FloatingActionButton(
                shape: const CircleBorder(),
                onPressed: () => _navigateToEditStudent(null),
                backgroundColor: const Color(0xFF6A11CB),
                child: const Icon(Icons.add, size: 32, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF6A11CB)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xffA6A6A6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xff406AD7),
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
