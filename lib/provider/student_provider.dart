

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_managemnt/model/student_model.dart';
import 'package:student_managemnt/service/student_service.dart';

final studentServiceProvider = Provider<StudentService>((ref) {
  return StudentService();
},);

final studentProvider = StreamProvider<List<StudentModel>>((ref) {
  final service =ref.watch(studentServiceProvider);
  return service.firestore
  .collection("students")
  .snapshots()
  .map((event) => event.docs
  .map((e) => StudentModel.fromMap(e.data(), e.id),).toList()
  );
}
);
  