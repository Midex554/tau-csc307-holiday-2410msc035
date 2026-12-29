import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'cgpa_screen.dart';
import 'unit_converter_screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: const Text(
            'Smart Calculator',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: AppTheme.barGradient),
          ),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz), text: 'Unit Converter'),
              Tab(icon: Icon(Icons.school), text: 'CGPA'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [
              UnitConverterScreen(),
              CgpaScreen(),
            ],
          ),
        ),
      ),
    );
  }
}