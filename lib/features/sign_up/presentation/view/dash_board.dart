import 'package:flutter/material.dart';

import 'package:profile_management_app/core/widget/costum_bottom_bar.dart';
import 'package:profile_management_app/features/home/presentation/home.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/view/student_profile_list.dart';

import 'package:profile_management_app/features/my_profile/presentation/view/my_profile.dart';

class DashboardPage extends StatefulWidget {
  final String token;

  const DashboardPage({super.key, required this.token});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  // Add your pages here
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(),
      StudentProfileList(token: widget.token),
      MyProfile(token: widget.token),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Show selected page
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
