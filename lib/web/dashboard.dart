import 'package:flutter/material.dart';
import 'package:flutter_application/variables/monthlyExpenses.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // =========================
  // THEME COLORS
  // =========================

  static const Color navy = Color(0xFF111C3D);
  static const Color cardNavy = Color(0xFF1D2A55);
  static const Color yellow = Color(0xFFFFD600);
  static const Color white = Colors.white;

  @override
  Widget build(BuildContext context) {
    String month = monthlyExpenses.keys.first;

    Map<String, dynamic> monthData = monthlyExpenses[month]!;

    Map<String, dynamic> receivedAmount = monthData['receivedAmount'];

    Map<String, dynamic> expenses = monthData['expenseAmount'];

    return Container(
      color: navy,

      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(23),

          children: [
            // ==========================================
            // CURRENT ALLOWANCE
            // ==========================================

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: cardNavy,

                borderRadius: BorderRadius.circular(18),

                border: Border.all(color: const Color(0xFF2D3B68)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // =========================
                  // TITLE
                  // =========================

                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,

                        decoration: BoxDecoration(
                          color: yellow.withOpacity(0.15),

                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.account_balance_wallet,
                          color: yellow,
                          size: 21,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Text(
                        'CURRENT ALLOWANCE: AUGUST',

                        style: TextStyle(
                          color: white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // =========================
                  // ALLOWANCE
                  // =========================
                  Text(
                    '₱${receivedAmount['allowance']}',

                    style: const TextStyle(
                      color: white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ==========================================
            // EXPENSE HEADER
            // ==========================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  'EXPENSES',

                  style: TextStyle(
                    color: white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => const AllExpensesPage(),
                      ),
                    );
                  },

                  child: const Text(
                    'See All',

                    style: TextStyle(
                      color: yellow,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            // ==========================================
            // FIRST 3 EXPENSES
            // ==========================================
            ...expenses.entries.take(3).map((expense) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),

                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 12,
                ),

                decoration: BoxDecoration(
                  color: cardNavy,

                  borderRadius: BorderRadius.circular(15),

                  border: Border.all(color: const Color(0xFF2D3B68)),
                ),

                child: Row(
                  children: [
                    // =========================
                    // EXPENSE ICON
                    // =========================

                    Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: const Color(0xFF263A82),

                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Icon(
                        _getIcon(expense.key),
                        color: yellow,
                        size: 20,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // =========================
                    // EXPENSE NAME
                    // =========================
                    Expanded(
                      child: Text(
                        _formatName(expense.key),

                        style: const TextStyle(
                          color: white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // =========================
                    // EXPENSE AMOUNT
                    // =========================
                    Text(
                      '₱${expense.value}',

                      style: const TextStyle(
                        color: white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // EXPENSE ICONS
  // ==========================================

  IconData _getIcon(String name) {
    if (name.contains('Chicken Joo')) {
      return Icons.lunch_dining;
    }

    if (name.contains('Drinks')) {
      return Icons.water_drop;
    }

    if (name.contains('School')) {
      return Icons.edit;
    }

    if (name.contains('Computer Shop')) {
      return Icons.computer;
    }

    if (name.contains('Transpo')) {
      return Icons.directions_bus;
    }

    if (name.contains('Mcdo')) {
      return Icons.fastfood;
    }

    if (name.contains('Unli Wings')) {
      return Icons.ramen_dining;
    }

    if (name.contains('Project')) {
      return Icons.task;
    }

    if (name.contains('Books')) {
      return Icons.auto_stories;
    }

    if (name.contains('Cinema')) {
      return Icons.movie;
    }

    if (name.contains('Snacks')) {
      return Icons.cookie;
    }

    if (name.contains('Others')) {
      return Icons.more_horiz;
    }

    return Icons.shopping_bag;
  }

  // ==========================================
  // FORMAT EXPENSE NAME
  // ==========================================

  String _formatName(String name) {
    return name.replaceAllMapped(
      RegExp(r'([A-Z])'),
      (match) => ' ${match.group(1)}',
    );
  }
}

// ============================================================
// ALL EXPENSES PAGE
// ============================================================

class AllExpensesPage extends StatelessWidget {
  const AllExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    String month = monthlyExpenses.keys.first;

    Map<String, dynamic> expenses = monthlyExpenses[month]!['expenseAmount'];

    return Scaffold(
      backgroundColor: DashboardPage.navy,

      appBar: AppBar(
        backgroundColor: DashboardPage.yellow,

        foregroundColor: Colors.black,

        title: const Text(
          'All Expenses',

          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: expenses.length,

        itemBuilder: (context, index) {
          String name = expenses.keys.elementAt(index);

          dynamic amount = expenses[name];

          return Container(
            margin: const EdgeInsets.only(bottom: 10),

            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),

            decoration: BoxDecoration(
              color: DashboardPage.cardNavy,

              borderRadius: BorderRadius.circular(15),

              border: Border.all(color: const Color(0xFF2D3B68)),
            ),

            child: Row(
              children: [
                // =========================
                // ICON
                // =========================

                Container(
                  width: 42,
                  height: 42,

                  decoration: BoxDecoration(
                    color: const Color(0xFF263A82),

                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Icon(_getIcon(name), color: DashboardPage.yellow),
                ),

                const SizedBox(width: 12),

                // =========================
                // EXPENSE NAME
                // =========================
                Expanded(
                  child: Text(
                    _formatName(name),

                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // =========================
                // AMOUNT
                // =========================
                Text(
                  '₱$amount',

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==========================================
  // EXPENSE ICONS
  // ==========================================

  IconData _getIcon(String name) {
    if (name.contains('Chicken Joo')) {
      return Icons.lunch_dining;
    }

    if (name.contains('Drinks')) {
      return Icons.water_drop;
    }

    if (name.contains('School')) {
      return Icons.edit;
    }

    if (name.contains('Computer Shop')) {
      return Icons.computer;
    }

    if (name.contains('Transpo')) {
      return Icons.directions_bus;
    }

    if (name.contains('Mcdo')) {
      return Icons.fastfood;
    }

    if (name.contains('Unli Wings')) {
      return Icons.ramen_dining;
    }

    if (name.contains('Project')) {
      return Icons.task;
    }

    if (name.contains('Books')) {
      return Icons.auto_stories;
    }

    if (name.contains('Cinema')) {
      return Icons.movie;
    }

    if (name.contains('Snacks')) {
      return Icons.cookie;
    }

    if (name.contains('Others')) {
      return Icons.more_horiz;
    }

    return Icons.shopping_bag;
  }

  // ==========================================
  // FORMAT EXPENSE NAME
  // ==========================================

  String _formatName(String name) {
    return name.replaceAllMapped(
      RegExp(r'([A-Z])'),
      (match) => ' ${match.group(1)}',
    );
  }
}
