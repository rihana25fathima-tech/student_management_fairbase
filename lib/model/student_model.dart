class StudentModel {
  final String id;
  final String name;
  final String email;
  final int age;
  final String course;

  StudentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.course,
  });

  //save
  Map<String, dynamic> toMap() {
    return {"name": name, "email": email, "age": age, "course": course};
  }

  //
  factory StudentModel.fromMap(Map<String, dynamic> map, String documnetId) {
    return StudentModel(
      id: documnetId,
      name: map["name"],
      email: map["email"],
      age: (map["age"] as num).toInt(),
      course: map["course"],
    );
  }
}
