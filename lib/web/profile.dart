import 'package:flutter/material.dart';
import 'package:flutter_application/variables/studentProfile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color navy = Color(0xFF111C3D);
  static const Color cardNavy = Color(0xFF1D2A55);
  static const Color yellow = Color(0xFFFFD600);
  static const Color white = Colors.white;
  static const Color gray = Color(0xFF9BA5C0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,

      // ==========================================
      // HEADER
      // ==========================================
      appBar: AppBar(
        backgroundColor: yellow,
        foregroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),

      // ==========================================
      // STUDENT LIST
      // ==========================================
      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: studentProfiles.length,

        itemBuilder: (context, index) {
          String memberKey = studentProfiles.keys.elementAt(index);

          Map<String, dynamic> student = studentProfiles[memberKey]!;

          Map<String, dynamic> name = student['fullName'];

          String fullName =
              '${name['first_name']} '
              '${name['middle_initial']}. '
              '${name['last_name']}';

          return Container(
            margin: const EdgeInsets.only(bottom: 15),

            decoration: BoxDecoration(
              color: cardNavy,

              borderRadius: BorderRadius.circular(15),

              border: Border.all(color: const Color(0xFF2D3B68)),
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),

              // ==================================
              // STUDENT NAME
              // ==================================
              title: Text(
                fullName,

                style: const TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              // ==================================
              // VIEW BUTTON
              // ==================================
              trailing: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: yellow,

                  side: const BorderSide(color: yellow),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          StudentProfilePage(student: student),
                    ),
                  );
                },

                child: const Text(
                  'View',

                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// STUDENT PROFILE PAGE
// ============================================================

class StudentProfilePage extends StatelessWidget {
  final Map<String, dynamic> student;

  const StudentProfilePage({super.key, required this.student});

  static const Color navy = Color(0xFF111C3D);
  static const Color cardNavy = Color(0xFF1D2A55);
  static const Color yellow = Color(0xFFFFD600);
  static const Color white = Colors.white;
  static const Color gray = Color(0xFF9BA5C0);

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> name = student['fullName'];

    Map<String, dynamic> contact = student['contact_info'];

    Map<String, dynamic> address = student['address'];

    Map<String, dynamic> expenses = student['expenses'];

    String fullName =
        '${name['first_name']} '
        '${name['middle_initial']}. '
        '${name['last_name']}';

    return Scaffold(
      backgroundColor: navy,

      // ==========================================
      // HEADER
      // ==========================================
      appBar: AppBar(
        backgroundColor: yellow,
        foregroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          'Student Profile',

          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
        ),
      ),

      // ==========================================
      // PROFILE DETAILS
      // ==========================================
      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          // ========================================
          // PROFILE CARD
          // ========================================

          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(vertical: 30),

            decoration: BoxDecoration(
              color: cardNavy,

              borderRadius: BorderRadius.circular(18),

              border: Border.all(color: const Color(0xFF2D3B68)),
            ),

            child: Column(
              children: [
                // PROFILE IMAGE

                Container(
                  padding: const EdgeInsets.all(4),

                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: yellow,
                  ),

                  child: CircleAvatar(
                    radius: 65,

                    backgroundImage: AssetImage(student['image']),
                  ),
                ),

                const SizedBox(height: 18),

                // NAME
                Text(
                  fullName,

                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    color: white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Student Profile',

                  style: TextStyle(color: gray, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ========================================
          // FULL NAME
          // ========================================
          _sectionCard(
            title: 'Full Name',
            icon: Icons.person,

            children: [
              _infoRow('Last Name', name['last_name']),

              _infoRow('First Name', name['first_name']),

              _infoRow('Middle Initial', name['middle_initial']),
            ],
          ),

          const SizedBox(height: 15),

          // ========================================
          // CONTACT INFORMATION
          // ========================================
          _sectionCard(
            title: 'Contact Information',
            icon: Icons.email,

            children: [_infoRow('Email', contact['email'])],
          ),

          const SizedBox(height: 15),

          // ========================================
          // ADDRESS
          // ========================================
          _sectionCard(
            title: 'Address',
            icon: Icons.location_on,

            children: [
              _infoRow('Region', address['region']),

              _infoRow('Province', address['province']),

              _infoRow('City', address['city']),

              _infoRow('Barangay', address['barangay']),

              _infoRow('Home Address', address['home_address']),
            ],
          ),

          const SizedBox(height: 15),

          // ========================================
          // EXPENSES
          // ========================================
          _sectionCard(
            title: 'Expenses',
            icon: Icons.payments,

            children: [
              ...expenses.entries.map((expense) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),

                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,

                        decoration: BoxDecoration(
                          color: yellow.withOpacity(0.12),

                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.payments,
                          color: yellow,
                          size: 20,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          expense.key,

                          style: const TextStyle(color: white, fontSize: 14),
                        ),
                      ),

                      Text(
                        '₱${expense.value}',

                        style: const TextStyle(
                          color: white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION CARD
  // ============================================================

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: cardNavy,

        borderRadius: BorderRadius.circular(15),

        border: Border.all(color: const Color(0xFF2D3B68)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,

                decoration: BoxDecoration(
                  color: yellow.withOpacity(0.15),

                  borderRadius: BorderRadius.circular(10),
                ),

                child: Icon(icon, color: yellow, size: 21),
              ),

              const SizedBox(width: 12),

              Text(
                title,

                style: const TextStyle(
                  color: white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Container(height: 1, color: const Color(0xFF34436F)),

          const SizedBox(height: 5),

          ...children,
        ],
      ),
    );
  }

  // ============================================================
  // INFORMATION ROW
  // ============================================================

  Widget _infoRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(
            width: 125,

            child: Text(
              label,

              style: const TextStyle(color: gray, fontSize: 13),
            ),
          ),

          Expanded(
            child: Text(
              '$value',

              style: const TextStyle(
                color: white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
