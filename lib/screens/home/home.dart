import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:eTemplatePad/screens/upload/upload.dart';
import 'package:eTemplatePad/screens/history/history.dart';
import 'package:eTemplatePad/screens/profile/profile.dart';
import 'package:eTemplatePad/screens/home/home_content.dart';
import 'package:eTemplatePad/screens/home/home.controller.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Use HomeController with GetX for tab management
  late HomeController homeController;
  // We'll initialize the actual controller in initState
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize controller and ensure it exists
    homeController = Get.put(HomeController());
    _controller = PersistentTabController(initialIndex: 0);

    // Assign the controller to the HomeController for access from other screens
    homeController.tabController = _controller;
  }

  @override
  void dispose() {
    // Dispose of the tab controller when the widget is disposed
    _controller.dispose();
    super.dispose();
  }

  List<Widget> _buildScreens() {
    return [
      // Home Screen Content
      HomeContent(),
      Upload(),
      History(),
      Profile(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(Icons.home_outlined),
        title: "Home",
        activeColorPrimary: ColorsConfig.darkBlue,
        inactiveColorPrimary: Colors.black,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.add_circle_outline),
        title: "Upload",
        activeColorPrimary: ColorsConfig.darkBlue,
        inactiveColorPrimary: Colors.black,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.history),
        title: "History",
        activeColorPrimary: ColorsConfig.darkBlue,
        inactiveColorPrimary: Colors.black,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.account_circle_outlined),
        title: "Profile",
        activeColorPrimary: ColorsConfig.darkBlue,
        inactiveColorPrimary: Colors.black,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      backgroundColor: Colors.white,
      decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(10.0),
        colorBehindNavBar: Colors.white,
      ),
      navBarStyle: NavBarStyle.style3,
    );
  }
}
