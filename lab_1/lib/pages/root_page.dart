import 'package:flutter/material.dart';
import '../home_page.dart';
import 'company_list_page.dart';
import 'time_page.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int currentPage = 0;

  final List<Widget> pages = const [HomePage(), CompanyListPage(), TimePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentPage,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.business), label: "Companies"),
          NavigationDestination(icon: Icon(Icons.timer), label: "Timer"),
        ],
        onDestinationSelected: (index) => setState(() => currentPage = index),
      ),
    );
  }
}
