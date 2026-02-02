import 'package:flutter/material.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/features/alerts/screen/alerts_screen.dart';
import 'package:project/features/chatbot/chat_bot_screen.dart';
import 'package:project/features/home/home_screen.dart';
import 'package:project/features/sections/sections_screen.dart';


class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int selectedIndex = 0;

  final List<Widget> tabsScreen =  [
    HomeScreen(),
    SectionsScreen(),
    ChatScreen(),
   const AlertsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: tabsScreen,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.blue,
        unselectedItemColor: AppColors.gray,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          buildItem(
            isSelected: selectedIndex == 0,
            selectedIcon: Icons.home,
            unSelectedIcon: Icons.home_outlined,
            label: "Home",
          ),
          buildItem(
            isSelected: selectedIndex == 1,
            selectedIcon: Icons.grid_view_rounded,
            unSelectedIcon: Icons.grid_view,
            label: "Sections",
          ),
          buildItem(
            isSelected: selectedIndex == 2,
            selectedIcon: Icons.chat,
            unSelectedIcon: Icons.chat_outlined,
            label: "ChatBot",
          ),
          buildItem(
            isSelected: selectedIndex == 3,
            selectedIcon: Icons.notifications,
            unSelectedIcon: Icons.notifications_none,
            label: "Alerts",
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem buildItem({
    required bool isSelected,
    required IconData selectedIcon,
    required IconData unSelectedIcon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Icon(isSelected ? selectedIcon : unSelectedIcon),
      label: label,
    );
  }
}
