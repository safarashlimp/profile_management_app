import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/mixins/ui_mixin.dart';

import 'package:profile_management_app/features/my_profile/domain/entities/profile_entity.dart';
import 'update_profile.dart';

// class MyProfile extends StatelessWidget with UiMixin {
//   final UserProfile? userProfile;

//   const MyProfile({
//     super.key,
//     this.userProfile,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Case 1: No profile yet - show empty state with Create Profile button
//     if (userProfile == null ||
//         (userProfile!.fullName == null && userProfile!.mobileNumber == null)) {
//       return _buildEmptyState(context);
//     }

//     // Case 2: Profile exists - show view with Edit button
//     return _buildProfileView(context);
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         body: Stack(children: [
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.person_outline,
//                     size: 80,
//                     color: Colors.grey[400],
//                   ),
//                   const SizedBox(height: 24),
//                   Text(
//                     'No Profile Yet',
//                     style: Theme.of(context).textTheme.headlineSmall,
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     'Create your profile to get started',
//                     style: TextStyle(color: Colors.grey[600], fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 40),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: buildActionButton(
//                       'Create Profile',
//                       () => Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => UpdateProfileView(userProfile: userProfile),
//                         ),
//                       ),
//                       height: 50,
//                       backgroundColor: const Color(0xFF6A11CB),
//                       foregroundColor: Colors.white,
//                       icon: Icons.add,
//                     ),
//                   ),
                
//                 //    buildActionButton(
//                 //   'Logout',
//                 //   () {},
//                 //   height: 46,
//                 //   width: 195,
//                 //   icon: Icons.logout,
//                 //   backgroundColor: Color(0xFF2575FC),
//                 //   foregroundColor: Color(0xffffffff),
//                 //   labelStyle: TextStyle(
//                 //     fontSize: 15,
//                 //     fontWeight: FontWeight.w400,
//                 //   ),
//                 // ),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(child:    buildActionButton(
//                 'Logout',
//                 () {},
//                 height: 46,
//                 width: 195,
//                 icon: Icons.logout,
//                 backgroundColor: Color(0xFF2575FC),
//                 foregroundColor: Color(0xffffffff),
//                 labelStyle: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),bottom: 30,right: 16,left: 16,)
//         ]),
//       ),
//     );
//   }

//   Widget _buildProfileView(BuildContext context) {
//     return SafeArea(
//       top: false,
//       child: Scaffold(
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
//                           Color(0xFF6A11CB),
//                           Color(0xFF2575FC),
//                         ],
//                         stops: [0.0, 1 / 6, 2 / 6, 3 / 6, 4 / 6, 5 / 6, 1.0],
//                       ),
//                     ),
//                     padding: const EdgeInsets.all(6),
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white,
//                       ),
//                       padding: const EdgeInsets.all(4),
//                       child: CircleAvatar(
//                         radius: 60,
//                         backgroundColor: Colors.grey[200],
//                         backgroundImage:
//                             userProfile?.profileImagePath != null &&
//                                     userProfile!.profileImagePath!.isNotEmpty
//                                 ? FileImage(File(userProfile!.profileImagePath!))
//                                 : const AssetImage('assets/boy 1.png')
//                                       as ImageProvider,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),

//               // Profile Details - Read Only
//               Text(
//                 'Profile Details',
//                 style: Theme.of(context).textTheme.titleLarge,
//               ),
//               const SizedBox(height: 20),

//               _buildDetailRow(
//                 label: 'Full Name',
//                 value: userProfile?.fullName ?? '-',
//                 icon: Icons.person_outline,
//               ),
//               const SizedBox(height: 16),

//               _buildDetailRow(
//                 label: 'Email',
//                 value: userProfile?.email ?? '-',
//                 icon: Icons.email_outlined,
//               ),
//               const SizedBox(height: 16),

//               _buildDetailRow(
//                 label: 'Phone Number',
//                 value: userProfile?.mobileNumber ?? '-',
//                 icon: Icons.phone_outlined,
//               ),
//               const SizedBox(height: 16),

//               _buildDetailRow(
//                 label: 'Date of Birth',
//                 value: userProfile?.dateOfBirth ?? '-',
//                 icon: Icons.calendar_today_outlined,
//               ),

//               const SizedBox(height: 40),

//               // Action Buttons
//               buildActionButton(
//                 'Edit Profile',
//                 () => Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => UpdateProfileView(userProfile: userProfile),
//                   ),
//                 ),
//                 height: 50,
//                 width: double.infinity,
//                 backgroundColor: const Color(0xFF6A11CB),
//                 foregroundColor: Colors.white,
//                 icon: Icons.edit_outlined,
//               ),

//               const SizedBox(height: 15),

//               // buildActionButton(
//               //   'Logout',
//               //   () {
//               //     Navigator.of(context).pop();
//               //   },
//               //   height: 50,
//               //   width: double.infinity,
//               //   backgroundColor: const Color(0xFF2575FC),
//               //   foregroundColor: Colors.white,
//               // ),

//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailRow({
//     required String label,
//     required String value,
//     required IconData icon,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFF6A11CB), width: 1.5),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             color: const Color(0xFF6A11CB),
//             size: 24,
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: Color(0xffA6A6A6),
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Color(0xff406AD7),
//                     fontWeight: FontWeight.w500,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
                
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_bloc/profile_bloc.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_event/profile_event.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_state/profile_state.dart';



class MyProfile extends StatefulWidget {
  final String token;

  const MyProfile({super.key, required this.token});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> with UiMixin {
  @override
  void initState() {
    super.initState();
    // Trigger profile fetch using the top-level bloc
    context.read<ProfileBloc>().add(ProfileEvent.getProfile(token: widget.token));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (failure) => Center(
            child: Text(
              failure.message,
              style: const TextStyle(color: Colors.red),
            ),
          ),
          loaded: (profile) {
            if (profile == null ||
                profile.data.fullName.isEmpty &&
                profile.data.phone.isEmpty) {
              return _buildEmptyState(context);
            }
            return _buildProfileView(context, profile);
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline, size: 80, color: Colors.grey[400]),
                const SizedBox(height: 24),
                Text(
                  'No Profile Yet',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Create your profile to get started',
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: buildActionButton(
                    'Create Profile',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateProfileView(token: widget.token),
                      ),
                    ),
                    height: 50,
                    backgroundColor: const Color(0xFF6A11CB),
                    foregroundColor: Colors.white,
                    icon: Icons.add,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileView(BuildContext context, ProfileEntity userProfile) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Center(
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const SweepGradient(
                        colors: [
                          Color(0xFF2575FC),
                          Color(0xFF6A11CB),
                          Color(0xFF2575FC),
                          Color(0xFF6A11CB),
                          Color(0xFF2575FC),
                          Color(0xFF6A11CB),
                          Color(0xFF2575FC),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(4),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: userProfile.data.profilePic.isNotEmpty
                            ? FileImage(File(userProfile.data.profilePic))
                            : const AssetImage('assets/boy 1.png') as ImageProvider,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text('Profile Details', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              _buildDetailRow(label: 'Full Name', value: userProfile.data.fullName, icon: Icons.person_outline),
              const SizedBox(height: 16),
              _buildDetailRow(label: 'Email', value: userProfile.data.email, icon: Icons.email_outlined),
              const SizedBox(height: 16),
              _buildDetailRow(label: 'Phone Number', value: userProfile.data.phone, icon: Icons.phone_outlined),
              const SizedBox(height: 16),
              _buildDetailRow(label: 'Date of Birth', value: userProfile.data.dateOfBirth, icon: Icons.calendar_today_outlined),
              const SizedBox(height: 40),
              buildActionButton(
                'Edit Profile',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UpdateProfileView(token: widget.token, userProfile: userProfile),
                  ),
                ),
                height: 50,
                width: double.infinity,
                backgroundColor: const Color(0xFF6A11CB),
                foregroundColor: Colors.white,
                icon: Icons.edit_outlined,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({required String label, required String value, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF6A11CB), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6A11CB), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Color(0xffA6A6A6), fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16, color: Color(0xff406AD7), fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// class MyProfile extends StatefulWidget {
//     final ProfileEntity? userProfile;
//   final String token;

//   const MyProfile({super.key, required this.token, required this.userProfile});

//   @override
//   State<MyProfile> createState() => _MyProfileState();
// }

// class _MyProfileState extends State<MyProfile>  with UiMixin{
  
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ProfileBloc, ProfileState>(
//       builder: (context, state) {
//         return state.when(
//           initial: () => const Center(child: CircularProgressIndicator()),
//           loading: () => const Center(child: CircularProgressIndicator()),
//           error: (failure) => Center(
//             child: Text(
//               failure.message,
//               style: const TextStyle(color: Colors.red),
//             ),
//           ),
//          loaded: (profile) {
        
//       final isEmptyProfile = profile == null ||
//     ((profile.data.fullName.isEmpty) &&
//         (profile.data.phone.isEmpty));
    
//       if (isEmptyProfile) {
//         return _buildEmptyState(context);
//       }
//       return _buildProfileView(context, profile);
//     },
    
//         );
//       },
//     );
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         body: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.person_outline, size: 80, color: Colors.grey[400]),
//                 const SizedBox(height: 24),
//                 Text(
//                   'No Profile Yet',
//                   style: Theme.of(context).textTheme.headlineSmall,
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'Create your profile to get started',
//                   style: TextStyle(color: Colors.grey[600], fontSize: 16),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 40),
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: buildActionButton(
//                     'Create Profile',
//                     () => Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => UpdateProfileView(token: widget.token),
//                       ),
//                     ),
//                     height: 50,
//                     backgroundColor: const Color(0xFF6A11CB),
//                     foregroundColor: Colors.white,
//                     icon: Icons.add,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileView(BuildContext context, ProfileEntity userProfile) {
//     return SafeArea(
//       top: false,
//       child: Scaffold(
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
//                       child: CircleAvatar(
//                         radius: 60,
//                         backgroundColor: Colors.grey[200],
//                         backgroundImage:
//                             userProfile.data.profilePic.isNotEmpty
//                                 ? FileImage(File(userProfile.data.profilePic))
//                                 : const AssetImage('assets/boy 1.png')
//                                     as ImageProvider,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),

//               Text('Profile Details',
//                   style: Theme.of(context).textTheme.titleLarge),
//               const SizedBox(height: 20),

//               _buildDetailRow(
//                   label: 'Full Name',
//                   value: userProfile.data.fullName,
//                   icon: Icons.person_outline),
//               const SizedBox(height: 16),
//               _buildDetailRow(
//                   label: 'Email',
//                   value: userProfile.data.email,
//                   icon: Icons.email_outlined),
//               const SizedBox(height: 16),
//               _buildDetailRow(
//                   label: 'Phone Number',
//                   value: userProfile.data.phone,
//                   icon: Icons.phone_outlined),
//               const SizedBox(height: 16),
//               _buildDetailRow(
//                   label: 'Date of Birth',
//                   value: userProfile.data.dateOfBirth,
//                   icon: Icons.calendar_today_outlined),
//               const SizedBox(height: 40),

//               buildActionButton(
//                 'Edit Profile',
//                 () => Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => UpdateProfileView(
//                         token: widget.token, userProfile: userProfile),
//                   ),
//                 ),
//                 height: 50,
//                 width: double.infinity,
//                 backgroundColor: const Color(0xFF6A11CB),
//                 foregroundColor: Colors.white,
//                 icon: Icons.edit_outlined,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailRow({
//     required String label,
//     required String value,
//     required IconData icon,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFF6A11CB), width: 1.5),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: const Color(0xFF6A11CB), size: 24),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(label,
//                     style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xffA6A6A6),
//                         fontWeight: FontWeight.w500)),
//                 const SizedBox(height: 4),
//                 Text(value,
//                     style: const TextStyle(
//                         fontSize: 16,
//                         color: Color(0xff406AD7),
//                         fontWeight: FontWeight.w500),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

