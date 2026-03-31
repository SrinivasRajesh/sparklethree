import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/string_constants.dart';
import '../../data/models/dependent_model.dart';
import '../../../authentication/presentation/widgets/custom_text_field.dart';

class AddDependentScreen extends StatefulWidget {
  const AddDependentScreen({super.key});

  @override
  State<AddDependentScreen> createState() => _AddDependentScreenState();
}

class _AddDependentScreenState extends State<AddDependentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _diseaseController = TextEditingController();
  
  String? _selectedRelation;
  final List<String> _relations = [
    'Mother',
    'Father',
    'Wife',
    'Husband',
    'Son',
    'Daughter',
    'Friend'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _diseaseController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void _saveDependent() {
    if (_formKey.currentState!.validate()) {
      if (_selectedRelation == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(StringConstants.selectRelation)),
        );
        return;
      }
      final newDependent = Dependent(
        id: DateTime.now().toString(),
        name: _nameController.text,
        dob: _dobController.text,
        relation: _selectedRelation!,
        disease: _diseaseController.text,
      );
      Navigator.pop(context, newDependent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text(StringConstants.addDependent, style: TextStyle(fontWeight: FontWeight.bold)),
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
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: _nameController,
                label: StringConstants.firstName, // Reusing firstName for Label
                prefixIcon: Icons.person_outline,
                validator: (v) => v!.isEmpty ? StringConstants.enterName : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _dobController,
                label: StringConstants.dob,
                prefixIcon: Icons.calendar_today,
                readOnly: true,
                onTap: () => _selectDate(context),
                validator: (v) => v!.isEmpty ? StringConstants.selectDob : null,
              ),
              const SizedBox(height: 16),
              const Text(
                StringConstants.relation,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedRelation,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.family_restroom),
                  hintText: StringConstants.selectRelation,
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: _relations.map((String relation) {
                  return DropdownMenuItem<String>(
                    value: relation,
                    child: Text(relation),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedRelation = newValue;
                  });
                },
                validator: (value) => value == null ? StringConstants.enterRelation : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _diseaseController,
                label: StringConstants.disease,
                prefixIcon: Icons.medical_services_outlined,
                validator: (v) => v!.isEmpty ? StringConstants.enterDisease : null,
                maxLines: 2,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveDependent,
                child: const Text(StringConstants.saveDependent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
