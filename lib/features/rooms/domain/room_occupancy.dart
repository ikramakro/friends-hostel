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
}
