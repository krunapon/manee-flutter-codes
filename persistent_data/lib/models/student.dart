class Student {
  final String name;
  final int age;
  final String grade;
  final List<String> courses;

  Student({
    required this.name,
    required this.age,
    required this.grade,
    required this.courses,
  });

  // Factory constructor to create a Student from JSON
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      name: json['name'] as String,
      age: json['age'] as int,
      grade: json['grade'] as String,
      courses: List<String>.from(json['courses'] as List),
    );
  }

  // Method to convert Student to JSON
  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
        'grade': grade,
        'courses': courses,
      };
}
