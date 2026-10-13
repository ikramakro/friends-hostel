import '../database/app_database.dart';

/// Walks the hostel in floor order: Ground, Floor F, Hall A, Floor C, Hall B.
///
/// Room numbers are compared numerically (`G2` before `G10`), not as text.
class RoomOrder {
  RoomOrder._();

  static final _pattern = RegExp(
    r'^(HA|HB|G|F|C)(\d*)(.*)$',
    caseSensitive: false,
  );

  static const _groupOrder = {
    'G': 0,
    'F': 1,
    'HA': 2,
    'C': 3,
    'HB': 4,
  };

  static const _unassignedGroup = 100;
  static const _otherGroup = 50;
  static const _afterNumbered = 1 << 20;

  static int compareRooms(String? a, String? b) {
    final ka = _key(a);
    final kb = _key(b);
    final byGroup = ka.$1.compareTo(kb.$1);
    if (byGroup != 0) return byGroup;
    final byNumber = ka.$2.compareTo(kb.$2);
    if (byNumber != 0) return byNumber;
    final bySuffix = ka.$3.compareTo(kb.$3);
    if (bySuffix != 0) return bySuffix;
    return ka.$4.compareTo(kb.$4);
  }

  /// Hostel walk, then bed number, then name — used by every printable list.
  static int compareWalk(
    String? roomA,
    String? roomB, {
    String? bedA,
    String? bedB,
    String? nameA,
    String? nameB,
  }) {
    final rooms = compareRooms(roomA, roomB);
    if (rooms != 0) return rooms;
    final beds = _bed(bedA).compareTo(_bed(bedB));
    if (beds != 0) return beds;
    return (nameA ?? '').trim().toLowerCase().compareTo(
          (nameB ?? '').trim().toLowerCase(),
        );
  }

  static int compareStudents(Student a, Student b) => compareWalk(
        a.roomNo,
        b.roomNo,
        bedA: a.bedNo,
        bedB: b.bedNo,
        nameA: a.name,
        nameB: b.name,
      );

  static void sortStudents(List<Student> students) =>
      students.sort(compareStudents);

  static void sortRooms(List<Room> rooms) =>
      rooms.sort((a, b) => compareRooms(a.roomNo, b.roomNo));

  static int _bed(String? bed) {
    final n = int.tryParse((bed ?? '').trim());
    return n ?? _afterNumbered;
  }

  /// (group, number, suffix, originalUpper)
  static (int, int, String, String) _key(String? roomNo) {
    final raw = (roomNo ?? '').trim();
    if (raw.isEmpty || raw == '-') {
      return (_unassignedGroup, 0, '', '');
    }
    final upper = raw.toUpperCase();
    final match = _pattern.firstMatch(upper);
    if (match == null) {
      return (_otherGroup, _afterNumbered, upper, upper);
    }
    final prefix = match.group(1)!.toUpperCase();
    final group = _groupOrder[prefix] ?? _otherGroup;
    final digits = match.group(2) ?? '';
    final number =
        digits.isEmpty ? _afterNumbered : int.parse(digits);
    final suffix = match.group(3) ?? '';
    return (group, number, suffix, upper);
  }
}
