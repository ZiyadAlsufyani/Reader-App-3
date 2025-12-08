import 'package:flutter/foundation.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/models/ModelProvider.dart'; // for Read model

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

      // OFF-MAIN-THREAD: Map large lists in background
      return await compute(_mapReads, reads);
    } catch (e) {
      print("Error loading reads: $e");
      return [];
    }
  }

  static List<CachedRead> _mapReads(List<Read?> items) {
    return items
        .where((r) => r != null)
        .map((r) => CachedRead.fromRead(r!))
        .toList();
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

      // OFF-MAIN-THREAD: Map large lists in background
      return await compute(_mapReads, reads);
    } catch (e) {
      print("Error loading category reads: $e");
      return [];
    }
  }
}
