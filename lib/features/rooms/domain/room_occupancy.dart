import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';

/// A room together with its derived occupancy figures. Occupancy is never
/// stored — it is computed from the active students assigned to the room.
class RoomOccupancy {
  const RoomOccupancy({
    required this.room,
    required this.occupiedBeds,
    required this.assignedStudents,
  });

  final Room room;
  final int occupiedBeds;
  final List<Student> assignedStudents;

  int get totalBeds => room.totalBeds;
  int get availableBeds {
    final free = totalBeds - occupiedBeds;
    return free < 0 ? 0 : free;
  }

  RoomStatus get status {
    if (occupiedBeds == 0) return RoomStatus.empty;
    if (occupiedBeds > totalBeds) return RoomStatus.overCapacity;
    if (occupiedBeds == totalBeds) return RoomStatus.full;
    return RoomStatus.available;
  }

  bool get isOverCapacity => status == RoomStatus.overCapacity;

  /// Bed numbers that are not assigned to an active student, e.g. `['3', '4']`.
  List<String> get emptyBedNos {
    final taken = {
      for (final student in assignedStudents)
        if ((student.bedNo ?? '').trim().isNotEmpty) student.bedNo!.trim(),
    };
    return [
      for (var bed = 1; bed <= totalBeds; bed++)
        if (!taken.contains('$bed')) '$bed',
    ];
  }
}
