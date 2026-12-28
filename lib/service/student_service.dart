import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:student_managemnt/model/student_model.dart';

class StudentService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  //add
  Future<void> addStudent(StudentModel student) async {
    await firestore.collection('students').add(student.toMap());
  }

  //getstudent
  Future<List<StudentModel>> getStudents() async {
    final snpshot = await firestore.collection('students').get();
    return snpshot.docs.map((e) {
      return StudentModel.fromMap(e.data(), e.id);
    }).toList();
  }
 //update
 Future<void>updateStudnet(StudentModel student)async{
  await firestore.collection("students")
  .doc(student.id)
  .update(student.toMap());
 }
 //delete
  Future<void>deleteStudents(String id)async{
   await firestore.collection("students")
   .doc(id).delete();
  }
}
