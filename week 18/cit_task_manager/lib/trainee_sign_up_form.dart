import 'package:flutter/material.dart';

String? validateRegNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Registration number is required';
  }
  if (!RegExp(r'^\d{7}$').hasMatch(value)) {
    return 'Must be exactly 7 digits';
  }
  return null;
}

class TraineeSignUpForm extends StatefulWidget {
  const TraineeSignUpForm({super.key});

  @override
  State<TraineeSignUpForm> createState() => _TraineeSignUpFormState();
}

class _TraineeSignUpFormState extends State<TraineeSignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _regNumberController = TextEditingController();
  final _phoneController = TextEditingController();
  DateTime? _startDate;

  @override
  void dispose() {
    _nameController.dispose();
    _regNumberController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _startDate = picked);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_startDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Start date is required')));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Welcome, ${_nameController.text.trim()}!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _startDate == null
        ? 'Select start date'
        : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Trainee Sign-Up')),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: (value) {
                final name = value?.trim() ?? '';
                if (name.isEmpty) return 'Full name is required';
                if (name.length < 3) return 'Use at least 3 characters';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _regNumberController,
              decoration: const InputDecoration(
                labelText: 'Registration number',
              ),
              keyboardType: TextInputType.number,
              validator: validateRegNumber,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone number'),
              keyboardType: TextInputType.phone,
              validator: (value) {
                final phone = value?.trim() ?? '';
                if (!RegExp(r'^07\d{8}$').hasMatch(phone)) {
                  return 'Must start with 07 and have 10 digits';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _pickStartDate, child: Text(dateText)),
            const SizedBox(height: 24),
            FilledButton(onPressed: _submit, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }
}
