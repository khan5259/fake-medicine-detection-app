import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// MedicineSearchScreen allows users to search medicines by name, brand,
/// manufacturer, or registration number.
/// MVP requirement: Search by medicine name, brand, manufacturer, registration number.
class MedicineSearchScreen extends StatefulWidget {
  const MedicineSearchScreen({super.key});

  @override
  State<MedicineSearchScreen> createState() => _MedicineSearchScreenState();
}

class _MedicineSearchScreenState extends State<MedicineSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // MVP: Curated mock data - in production this comes from the backend
  final List<Map<String, String>> _medicines = [
    {
      'name': 'Paracetamol',
      'brand': 'Panadol',
      'manufacturer': 'GSK Consumer Healthcare',
      'regNo': 'DRAP-REG-001234',
    },
    {
      'name': 'Amoxicillin',
      'brand': 'Amoxil',
      'manufacturer': 'PharmaCo Ltd',
      'regNo': 'DRAP-REG-005678',
    },
    {
      'name': 'Ibuprofen',
      'brand': 'Brufen',
      'manufacturer': 'Abbott Laboratories',
      'regNo': 'DRAP-REG-009876',
    },
  ];

  List<Map<String, String>> get _filteredResults {
    if (_searchQuery.isEmpty) return _medicines;
    return _medicines.where((m) {
      final query = _searchQuery.toLowerCase();
      return m['name']!.toLowerCase().contains(query) ||
          m['brand']!.toLowerCase().contains(query) ||
          m['manufacturer']!.toLowerCase().contains(query) ||
          m['regNo']!.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Medicine')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name, brand, manufacturer, or registration number',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          Expanded(
            child: _filteredResults.isEmpty
                ? const Center(child: Text('No medicines found'))
                : ListView.builder(
                    itemCount: _filteredResults.length,
                    itemBuilder: (context, index) {
                      final m = _filteredResults[index];
                      return ListTile(
                        leading: const Icon(Icons.medication, color: AppTheme.primaryColor),
                        title: Text(
                          '${m['name']} (${m['brand']})',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${m['manufacturer']} | Reg: ${m['regNo']}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          // Navigate to medicine detail screen
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('View details for ${m['brand']}'),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}