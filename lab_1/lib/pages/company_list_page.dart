import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/company.dart';
import '../data/company_data.dart';
import 'company_detail_page.dart';

class CompanyListPage extends StatefulWidget {
  const CompanyListPage({super.key});

  @override
  State<CompanyListPage> createState() => _CompanyListPageState();
}

class _CompanyListPageState extends State<CompanyListPage> {
  bool _isGrid = false;

  void _openCompanyDetail(Company company) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CompanyDetailPage(company: company)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Companies"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              // Toggle buttons for List/Grid
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => setState(() => _isGrid = false),
                      icon: const Icon(Icons.list),
                      label: const Text("List View"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !_isGrid
                            ? Colors.green
                            : Colors.grey[300],
                        foregroundColor: !_isGrid ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () => setState(() => _isGrid = true),
                      icon: const Icon(Icons.grid_view),
                      label: const Text("Grid View"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isGrid
                            ? Colors.green
                            : Colors.grey[300],
                        foregroundColor: _isGrid ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              // Display List or Grid
              Expanded(child: _isGrid ? _buildGridView() : _buildListView()),
            ],
          ),
        ),
      ),
    );
  }

  GridView _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 3 / 2,
      ),
      itemCount: companies.length,
      itemBuilder: (_, i) {
        final c = companies[i];
        return GestureDetector(
          onTap: () => _openCompanyDetail(c),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                  tag: c.title,
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: c.color.withOpacity(0.1),
                    child: FaIcon(c.icon, size: 28, color: c.color),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  c.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  ListView _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: companies.length,
      itemBuilder: (_, i) {
        final c = companies[i];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            leading: Hero(
              tag: c.title,
              child: CircleAvatar(
                radius: 24,
                backgroundColor: c.color.withOpacity(0.1),
                child: FaIcon(c.icon, color: c.color, size: 24),
              ),
            ),
            title: Text(
              c.title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _openCompanyDetail(c),
          ),
        );
      },
    );
  }
}
