import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/Network/cache/cached_read.dart';

class ReadRepository {
  static final ReadRepository _instance = ReadRepository._internal();
  factory ReadRepository() => _instance;

  ReadRepository._internal();

  // -------------------------
  // 1. OLD FUNCTION: getReads
  // -------------------------
  Future<List<CachedRead>> getReads(int? limit) async {
    try {
      final reads = await ApiService.listReads(limit: limit);

      if (reads.isEmpty) {
        return [];
      }

      return reads
          .where((r) => r != null)
          .map((r) => CachedRead.fromRead(r!))
          .toList();
    } catch (e) {
      print("Error loading reads: $e");
      return [];
    }
  }

  // ------------------------------------
  // 2. NEW FUNCTION: getReadsByCategory
  // ------------------------------------
  Future<List<CachedRead>> getReadsByCategory(String category) async {
    try {
      final reads = await ApiService.getReadsByCategory(category);

      if (reads.isEmpty) {
        return [];
      }

      return reads
          .where((r) => r != null)
          .map((r) => CachedRead.fromRead(r!))
          .toList();
    } catch (e) {
      print("Error loading category reads: $e");
      return [];
    }
  }
}
