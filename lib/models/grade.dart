class Grade {
  final int? id;
  final int studentId;
  final String subject;
  final String term; // First Term, Second Term, Final
  final double score;
  final String grade; // A, B, C, D, F
  final String? remarks;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Grade({
    this.id,
    required this.studentId,
    required this.subject,
    required this.term,
    required this.score,
    required this.grade,
    this.remarks,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'student_id': studentId,
      'subject': subject,
      'term': term,
      'score': score,
      'grade': grade,
      'remarks': remarks,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Grade.fromMap(Map<String, dynamic> map) {
    return Grade(
      id: map['id'],
      studentId: map['student_id'],
      subject: map['subject'],
      term: map['term'],
      score: map['score'].toDouble(),
      grade: map['grade'],
      remarks: map['remarks'],
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
    );
  }

  Grade copyWith({
    int? id,
    int? studentId,
    String? subject,
    String? term,
    double? score,
    String? grade,
    String? remarks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Grade(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      subject: subject ?? this.subject,
      term: term ?? this.term,
      score: score ?? this.score,
      grade: grade ?? this.grade,
      remarks: remarks ?? this.remarks,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
