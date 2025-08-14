import 'package:flutter/material.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Sample user data
  final Map<String, String> userData = {
    'fullName': 'Juan De la Cruz',
    'email': 'JuanDelaCruz@gmail.com',
    'mobileNumber': '+63 9876543212',
    'password': '••••••',
  };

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
              _buildEditProfileButton(),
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
    return Column(
      children: [
        // Profile picture with CircleAvatar
        CircleAvatar(
          radius: 50,
          backgroundColor: ColorsConfig.darkBlue.withOpacity(0.1),
          backgroundImage: NetworkImage(
            'https://optimalw.com/wp-content/uploads/2015/10/sample-avatar.jpg',
          ),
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
        _buildInfoField('Full name', userData['fullName']!),
        _buildInfoField('Email', userData['email']!),
        _buildInfoField('Mobile Number', userData['mobileNumber']!),
        _buildInfoField('Password', userData['password']!),
      ],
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

  Widget _buildEditProfileButton() {
    return SizedBox(
      width: 200,
      height: 45,
      child: ElevatedButton(
        onPressed: () {
          // Handle edit profile
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          'Edit profile',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
