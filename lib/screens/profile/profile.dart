import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/screens/profile/profile.controller.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Use ProfileController with GetX
  final ProfileController _profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: BoxDecoration(
            color: ColorsConfig.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User',
                      style: TextStyle(
                        color: ColorsConfig.darkBlue,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: 'Profile',
                            style: TextStyle(color: ColorsConfig.darkBlue),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Refresh button
                IconButton(
                  icon: Icon(Icons.refresh, color: Colors.grey[600]),
                  onPressed: () {
                    _profileController.fetchUserProfile();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Refreshing profile...')),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildDivider(),
              const SizedBox(height: 20),
              _buildProfileDetails(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1, color: Colors.grey.withOpacity(0.3));
  }

  Widget _buildProfileDetails() {
    return Obx(() {
      final isLoading = _profileController.isLoading.value;
      final fullName = _profileController.fullName.value;
      final email = _profileController.email.value;

      if (isLoading) {
        return Center(child: CircularProgressIndicator());
      }

      return Column(
        children: [
          // Profile picture with CircleAvatar
          CircleAvatar(
            radius: 50,
            backgroundColor: ColorsConfig.darkBlue,
            backgroundImage: AssetImage('assets/icons/dict-logo.png'),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorsConfig.darkBlue.withOpacity(0.5),
                  width: 3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),

          // User information fields
          _buildInfoField('Full name', fullName),
          _buildInfoField('Email', email),

          const SizedBox(height: 40),

          // Logout button
          _buildLogoutButton(),
        ],
      );
    });
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: 200,
      height: 45,
      child: ElevatedButton.icon(
        onPressed: () {
          // Show confirmation dialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Log Out'),
              content: Text('Are you sure you want to log out?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('CANCEL'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _profileController.logout();
                  },
                  child: Text('LOG OUT'),
                ),
              ],
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        icon: Icon(Icons.logout, color: Colors.white),
        label: Text(
          'Log Out',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoField(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Container(height: 1, color: Colors.grey.withOpacity(0.3)),
        ],
      ),
    );
  }
}
