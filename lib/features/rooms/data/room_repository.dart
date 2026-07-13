import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../domain/room_occupancy.dart';

/// Business operations for rooms & beds, including derived occupancy.
class RoomRepository {
  RoomRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<Room>> watchRooms() => _db.roomsDao.watchAll();

  /// Streams rooms with live-computed occupancy by combining the rooms and
  /// active students streams.
  Stream<List<RoomOccupancy>> watchOccupancy() {
    return _db.roomsDao.watchAll().asyncMap((rooms) async {
      final result = <RoomOccupancy>[];
      for (final room in rooms) {
        final students = await _db.studentsDao.activeInRoom(room.roomNo);
        result.add(
          RoomOccupancy(
            room: room,
            occupiedBeds: students.length,
            assignedStudents: students,
          ),
        );
      }
      return result;
    });
  }

  Future<RoomOccupancy?> occupancyFor(int roomId) async {
    final room = await _db.roomsDao.findById(roomId);
    if (room == null) return null;
    final students = await _db.studentsDao.activeInRoom(room.roomNo);
    return RoomOccupancy(
      room: room,
      occupiedBeds: students.length,
      assignedStudents: students,
    );
  }

  Future<void> addRoom({
    required String roomNo,
    String? floorSection,
    required int totalBeds,
    String? notes,
  }) async {
    if (roomNo.trim().isEmpty) {
      throw const ValidationException('Room number is required.');
    }
    if (totalBeds <= 0) {
      throw const ValidationException('Total beds must be at least 1.');
    }
    if (await _db.roomsDao.roomNoExists(roomNo)) {
      throw ValidationException('Room "$roomNo" already exists.');
    }
    final id = await _db.roomsDao.createRoom(
      RoomsCompanion.insert(
        roomNo: roomNo.trim(),
        floorSection: Value(floorSection),
        totalBeds: Value(totalBeds),
        notes: Value(notes),
      ),
    );
    await _audit.log(
      action: 'room_created',
      entityType: 'Room',
      entityId: '$id',
      newValue: roomNo,
    );
  }

  Future<void> updateRoom(
    Room existing, {
    required String roomNo,
    String? floorSection,
    required int totalBeds,
    String? notes,
  }) async {
    if (totalBeds <= 0) {
      throw const ValidationException('Total beds must be at least 1.');
    }
    if (await _db.roomsDao.roomNoExists(roomNo, excludeId: existing.id)) {
      throw ValidationException('Room "$roomNo" already exists.');
    }
    await _db.roomsDao.updateRoom(
      existing.copyWith(
        roomNo: roomNo.trim(),
        floorSection: Value(floorSection),
        totalBeds: totalBeds,
        notes: Value(notes),
        updatedAt: DateTime.now(),
      ),
    );
    await _audit.log(
      action: 'room_updated',
      entityType: 'Room',
      entityId: '${existing.id}',
      newValue: roomNo,
    );
  }

  /// Prevents deleting a room that still has active students assigned.
  Future<void> deleteRoom(Room room) async {
    final students = await _db.studentsDao.activeInRoom(room.roomNo);
    if (students.isNotEmpty) {
      throw ValidationException(
        'Cannot delete "${room.roomNo}" — ${students.length} active student(s) are assigned.',
      );
    }
    await _db.roomsDao.deleteRoom(room.id);
    await _audit.log(
      action: 'room_deleted',
      entityType: 'Room',
      entityId: '${room.id}',
      oldValue: room.roomNo,
    );
  }
}
