class Student {
  final int? id;
  final String studentId;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final DateTime dateOfBirth;
  final String gender;
  final String address;
  final String grade;
  final String section;
  final String parentName;
  final String parentPhone;
  final String parentEmail;
  final String? profileImage;
  final DateTime enrollmentDate;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Student({
    this.id,
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    required this.grade,
    required this.section,
    required this.parentName,
    required this.parentPhone,
    required this.parentEmail,
    this.profileImage,
    required this.enrollmentDate,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  String get fullName => '$firstName $lastName';
  int get age => DateTime.now().year - dateOfBirth.year;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'student_id': studentId,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'gender': gender,
      'address': address,
      'grade': grade,
      'section': section,
      'parent_name': parentName,
      'parent_phone': parentPhone,
      'parent_email': parentEmail,
      'profile_image': profileImage,
      'enrollment_date': enrollmentDate.toIso8601String(),
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      studentId: map['student_id'],
      firstName: map['first_name'],
      lastName: map['last_name'],
      email: map['email'],
      phone: map['phone'],
      dateOfBirth: DateTime.parse(map['date_of_birth']),
      gender: map['gender'],
      address: map['address'],
      grade: map['grade'],
      section: map['section'],
      parentName: map['parent_name'],
      parentPhone: map['parent_phone'],
      parentEmail: map['parent_email'],
      profileImage: map['profile_image'],
      enrollmentDate: DateTime.parse(map['enrollment_date']),
      isActive: map['is_active'] == 1,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
    );
  }

  Student copyWith({
    int? id,
    String? studentId,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? gender,
    String? address,
    String? grade,
    String? section,
    String? parentName,
    String? parentPhone,
    String? parentEmail,
    String? profileImage,
    DateTime? enrollmentDate,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Student(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      grade: grade ?? this.grade,
      section: section ?? this.section,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      parentEmail: parentEmail ?? this.parentEmail,
      profileImage: profileImage ?? this.profileImage,
      enrollmentDate: enrollmentDate ?? this.enrollmentDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
