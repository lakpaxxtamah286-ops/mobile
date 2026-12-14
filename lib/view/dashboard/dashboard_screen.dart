import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:mobileapp/view/profile/profile_screen.dart';
import 'package:mobileapp/view/dashboard/add_products.dart';

import 'add_products.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int selectedIndex = 0;

  PageController controller = PageController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProducts()),
          );
        },
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      extendBody: true,

      bottomNavigationBar: CrystalNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index){
          setState(() {
            selectedIndex = index;
            controller.jumpToPage(index);
        });},


        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.black.withValues(alpha: 0.35),
        borderWidth: 2,
        outlineBorderColor: Colors.white,

        items: [
          CrystalNavigationBarItem(
            icon: Icons.home_rounded,
            unselectedIcon: Icons.home_outlined,
            selectedColor: Colors.white,
            label: 'Home',
          ),

          CrystalNavigationBarItem(
            icon: Icons.search_rounded,
            unselectedIcon: Icons.search,
            selectedColor: Colors.white,
            label: 'Search',
          ),

          CrystalNavigationBarItem(
            icon: Icons.notifications_active_rounded,
            unselectedIcon: Icons.notifications_none_rounded,
            selectedColor: Colors.white,
            label: 'Notification',
          ),

          CrystalNavigationBarItem(
            icon: Icons.account_circle_rounded,
            unselectedIcon: Icons.person_outline_rounded,
            selectedColor: Colors.white,
            label: 'Profile',
          ),
        ],
      ),

      
        body: PageView(
          physics: NeverScrollableScrollPhysics(),

          onPageChanged: (index){
            setState(() {
              selectedIndex = index;
            });
          },
          controller: controller,
          scrollDirection: Axis.horizontal,
          children: [
            Container(
              width: double.infinity,
              color: Colors.red,
              child: const Center(child: Text("1")),
            ),

            Container(
              width: double.infinity,
              color: Colors.yellow,
              child: const Center(child: Text("2")),
            ),

            Container(
              width: double.infinity,
              color: Colors.grey,
              child: const Center(child: Text("3")),
            ),

            ProfileScreen()
      ],
     ),
    );
  }
}