import '../database/app_database.dart';

/// Resolves the current student name for bills and payments.
///
/// Fee rows keep a name snapshot from when the bill was generated. After an
/// admission update (e.g. Idress → Muhammad Idrees) the live student record
/// is the source of truth for every list.
class StudentNames {
  StudentNames._();

  static Map<String, String> index(Iterable<Student> students) => {
        for (final student in students) student.studentId: student.name,
      };

  static String resolve(
    Map<String, String> names,
    String studentId,
    String snapshot,
  ) {
    final live = names[studentId]?.trim();
    if (live != null && live.isNotEmpty) return live;
    return snapshot;
  }
}
