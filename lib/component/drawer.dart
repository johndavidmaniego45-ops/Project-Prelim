import 'package:flutter/material.dart';
import 'package:flutter_application/web/profile.dart';

Map<int, Map<String, dynamic>> drawerContent = {
  0: {'leading': Icons.home, 'title': 'Dashboard'},
  1: {'leading': Icons.account_circle, 'title': 'Profile'},
};

class DrawerContent extends StatelessWidget {
  const DrawerContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 305,

      // ==========================================
      // DRAWER BACKGROUND
      // ==========================================
      backgroundColor: const Color(0xFF111C3D),

      child: Column(
        children: [
          // ==========================================
          // YELLOW HEADER
          // ==========================================

          Container(
            height: 190,
            width: double.infinity,

            decoration: const BoxDecoration(
              color: Color(0xFFFFD600),

              borderRadius: BorderRadius.only(bottomRight: Radius.circular(45)),
            ),

            child: Padding(
              padding: const EdgeInsets.only(left: 25, top: 34),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // ==========================================
                  // BLUE CIRCLE + WHITE WALLET ICON
                  // ==========================================

                  Container(
                    width: 60,
                    height: 60,

                    decoration: const BoxDecoration(
                      color: Color(0xFF1F3B8F),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ==========================================
                  // TITLE
                  // ==========================================
                  const Text(
                    'Prelim Project',

                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ==========================================
          // MENU
          // ==========================================
          const SizedBox(height: 18),

          ...drawerContent.entries.map((entry) {
            final item = entry.value;

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 2,
              ),

              leading: Icon(
                item['leading'],
                color: const Color(0xFFFFD600),
                size: 23,
              ),

              title: Text(
                item['title'],

                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),

              onTap: () {
                // ==========================================
                // HOME
                // ==========================================

                if (entry.key == 0) {
                  Navigator.pop(context);
                }

                // ==========================================
                // PROFILE
                // ==========================================

                if (entry.key == 1) {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                }
              },
            );
          }),
        ],
      ),
    );
  }
}
