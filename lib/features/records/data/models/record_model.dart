class MedicalRecord {
  final String id;
  final String category; // Prescription, Lab Report, Vaccination, Visit Summary
  final DateTime date;
  final String provider;
  final String notes;
  final String? filePath; // Placeholder for future file upload support

  MedicalRecord({
    required this.id,
    required this.category,
    required this.date,
    required this.provider,
    required this.notes,
    this.filePath,
  });
}
