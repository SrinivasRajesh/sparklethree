import 'package:flutter/material.dart';

class SharingScreen extends StatefulWidget {
  const SharingScreen({super.key});

  @override
  State<SharingScreen> createState() => _SharingScreenState();
}

class _SharingScreenState extends State<SharingScreen> {
  // Simulated list of shareable records
  final List<Map<String, dynamic>> _shareableRecords = [
    {'id': '1', 'title': 'Blood Test - City Lab', 'isShared': true, 'sharedWith': 'Dr. Smith'},
    {'id': '2', 'title': 'Prescription - Vitamin D', 'isShared': false, 'sharedWith': ''},
    {'id': '3', 'title': 'Visit Summary - General Hospital', 'isShared': true, 'sharedWith': 'Caregiver (Mom)'},
  ];

  // State for role-based access
  bool _providerAccess = true;
  bool _caregiverAccess = false;

  void _toggleSharing(int index) {
    setState(() {
      _shareableRecords[index]['isShared'] = !_shareableRecords[index]['isShared'];
      if (!_shareableRecords[index]['isShared']) {
        _shareableRecords[index]['sharedWith'] = '';
      } else {
        _shareableRecords[index]['sharedWith'] = 'Provider/Caregiver';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Secure Sharing', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryColor, primaryColor.withOpacity(0.8)],
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Informational Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.security, color: Colors.deepPurple),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Manage who has access to your medical records. You can revoke access at any time.',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Your Records',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _shareableRecords.length,
              itemBuilder: (context, index) {
                final record = _shareableRecords[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: SwitchListTile(
                    title: Text(record['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      record['isShared'] 
                        ? 'Shared with: ${record['sharedWith']}' 
                        : 'Not shared',
                      style: TextStyle(color: record['isShared'] ? Colors.green : Colors.grey),
                    ),
                    value: record['isShared'],
                    onChanged: (val) => _toggleSharing(index),
                    activeColor: primaryColor,
                    secondary: Icon(
                      record['isShared'] ? Icons.share : Icons.lock_outline,
                      color: record['isShared'] ? primaryColor : Colors.grey,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Role-Based Access (Simulation)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildRoleTile(
              Icons.medical_services, 
              'Provider Access', 
              'Full access to records', 
              _providerAccess,
              (val) => setState(() => _providerAccess = val),
            ),
            _buildRoleTile(
              Icons.volunteer_activism, 
              'Caregiver Access', 
              'View-only access', 
              _caregiverAccess,
              (val) => setState(() => _caregiverAccess = val),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleTile(IconData icon, String title, String subtitle, bool isEnabled, ValueChanged<bool> onChanged) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Switch(
          value: isEnabled,
          onChanged: onChanged,
          activeColor: Colors.deepPurple,
        ),
      ),
    );
  }
}
