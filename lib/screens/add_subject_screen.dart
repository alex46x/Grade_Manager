import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../widgets/custom_textfield.dart';

class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({Key? key}) : super(key: key);

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _markController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _markController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _markController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final mark = double.parse(_markController.text.trim());

      final subjectProvider = Provider.of<SubjectProvider>(context, listen: false);
      
      subjectProvider.addSubject(name, mark);

      _nameController.clear();
      _markController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$name added successfully!'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );

      subjectProvider.changeTab(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16.0),
                  Text(
                    'Add New Subject',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Fill in the fields below to add a subject score.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32.0),
                  CustomTextField(
                    controller: _nameController,
                    labelText: 'Subject Name',
                    hintText: 'e.g. Mathematics',
                    prefixIcon: Icons.book_outlined,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Subject name cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24.0),
                  CustomTextField(
                    controller: _markController,
                    labelText: 'Mark',
                    hintText: 'e.g. 85.5',
                    prefixIcon: Icons.percent_outlined,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Mark is required';
                      }
                      final numericMark = double.tryParse(value.trim());
                      if (numericMark == null) {
                        return 'Please enter a valid numeric value';
                      }
                      if (numericMark < 0 || numericMark > 100) {
                        return 'Mark must be between 0 and 100';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 40.0),
                  ElevatedButton(
                    onPressed: _submitForm,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add),
                        SizedBox(width: 8.0),
                        Text('Add Subject'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
