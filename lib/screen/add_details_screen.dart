import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_managemnt/model/student_model.dart';
import 'package:student_managemnt/provider/student_provider.dart';

class AddDetailScreen extends ConsumerStatefulWidget {
  final StudentModel? students;

  const AddDetailScreen({super.key, this.students});

  @override
  ConsumerState<AddDetailScreen> createState() => _AddDetailScreenState();
}

class _AddDetailScreenState extends ConsumerState<AddDetailScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final ageController = TextEditingController();
  final courseController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.students != null) {
      nameController.text = widget.students!.name;
      emailController.text = widget.students!.email;
      ageController.text = widget.students!.age.toString();
      courseController.text = widget.students!.course;
    }
  }

  Future<void> addStudent() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        ageController.text.trim().isEmpty ||
        courseController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    final age = int.tryParse(ageController.text.trim());

    if (age == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a valid age')));
      return;
    }

    final student = StudentModel(
      id: widget.students?.id ?? '',
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      age: age,
      course: courseController.text.trim(),
    );

    setState(() {
      isLoading = true;
    });

    try {
      final service = ref.read(studentServiceProvider);

      if (widget.students == null) {
        await service.addStudent(student);
      } else {
        await service.updateStudnet(student);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.students == null
                ? 'Student added successfully'
                : 'Student updated successfully',
          ),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    ageController.dispose();
    courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.students == null ? 'Add Student' : 'Edit Student'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Student Details',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Student Name',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Age',
                prefixIcon: const Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: courseController,
              decoration: InputDecoration(
                labelText: 'Course',
                prefixIcon: const Icon(Icons.school),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : addStudent,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : Text(
                        widget.students == null
                            ? 'Add Student'
                            : 'Update Student',
                        style: const TextStyle(fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
