import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

class Utils {
  static void showLogoutDialog(BuildContext context, VoidCallback onLogout) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: const [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 8),
              Text(
                "Logout",
                style: TextStyle(
                  fontFamily: 'Urbanist',
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: const Text(
            "Are you sure you want to logout?",
            style: TextStyle(
              fontSize: 14,
              fontFamily: 'Urbanist',
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          actionsPadding: const EdgeInsets.only(bottom: 12, right: 12),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Cancel",
                style: TextStyle(color: Colors.black87, fontFamily: 'Urbanist'),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                onLogout();
              },
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.white, fontFamily: 'Urbanist'),
              ),
            ),
          ],
        );
      },
    );
  }

  static void navigateTo({
    required Widget page,
    String? userId,
  }) {
    Get.to(
          () => page,
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 400),
      arguments: {
        "userId": userId,
      },
    );
  }

  static void navigateAll({
    required Widget page,
    String? userId,
  }) {
    Get.offAll(
          () => page,
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 400),
      arguments: {
        "userId": userId,
      },
    );
  }

}
