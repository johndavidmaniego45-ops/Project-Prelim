import 'package:flutter/material.dart';
import 'package:flutter_application/component/drawer.dart';
import 'package:flutter_application/web/dashboard.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prelim Project',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFD600)),
        useMaterial3: true,
      ),

      home: const HomepageContent(),
    );
  }
}

class HomepageContent extends StatelessWidget {
  const HomepageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // =========================
      // YELLOW APP BAR
      // =========================
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD600),
        foregroundColor: Colors.black,

        centerTitle: true,

        title: const Text(
          'PRELIM PROJECT',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),

      // =========================
      // DRAWER
      // =========================
      drawer: const DrawerContent(),

      // =========================
      // DASHBOARD
      // =========================
      body: const DashboardPage(),
    );
  }
}
