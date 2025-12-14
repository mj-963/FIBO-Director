import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logging/logging.dart';
import '../models/history_entry.dart';
import '../models/structured_prompt.dart';

class HistoryService {
  static const String _boxName = 'generation_history';
  final _log = Logger('HistoryService');
  Box<HistoryEntry>? _box;

  /// Initialize Hive and open the history box
  Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(HistoryEntryAdapter());
    }

    _box = await Hive.openBox<HistoryEntry>(_boxName);
    _log.info('History service initialized with ${_box!.length} entries');
  }

  /// Add a new entry to history
  Future<void> addEntry({
    required int seed,
    required String imageUrl,
    required String prompt,
    required StructuredPrompt structuredPrompt,
    bool isRefinement = false,
    String? changeDescription,
  }) async {
    if (_box == null) {
      _log.warning('History box not initialized');
      return;
    }

    final entry = HistoryEntry(
      id: '${seed}_${DateTime.now().millisecondsSinceEpoch}',
      seed: seed,
      imageUrl: imageUrl,
      prompt: prompt,
      structuredPromptJson: jsonEncode(structuredPrompt.toJson()),
      timestamp: DateTime.now(),
      isRefinement: isRefinement,
      changeDescription: changeDescription,
    );

    await _box!.put(entry.id, entry);
    _log.info('Added history entry: ${entry.id}, seed: $seed, refinement: $isRefinement');
  }

  /// Get all history entries sorted by timestamp (newest first)
  List<HistoryEntry> getAllEntries() {
    if (_box == null) return [];

    final entries = _box!.values.toList();
    entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return entries;
  }

  /// Get entries grouped by seed
  Map<int, List<HistoryEntry>> getEntriesGroupedBySeed() {
    final entries = getAllEntries();
    final grouped = <int, List<HistoryEntry>>{};

    for (var entry in entries) {
      grouped.putIfAbsent(entry.seed, () => []);
      grouped[entry.seed]!.add(entry);
    }

    // Sort each group by timestamp (newest first)
    for (var seed in grouped.keys) {
      grouped[seed]!.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }

    return grouped;
  }

  /// Get entries for a specific seed
  List<HistoryEntry> getEntriesForSeed(int seed) {
    if (_box == null) return [];

    return _box!.values
        .where((entry) => entry.seed == seed)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get the most recent entry for each seed (for thumbnail display)
  List<HistoryEntry> getLatestPerSeed() {
    final grouped = getEntriesGroupedBySeed();
    final latest = <HistoryEntry>[];

    for (var entries in grouped.values) {
      if (entries.isNotEmpty) {
        latest.add(entries.first);
      }
    }

    // Sort by timestamp (newest first)
    latest.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return latest;
  }

  /// Delete a specific entry
  Future<void> deleteEntry(String id) async {
    await _box?.delete(id);
    _log.info('Deleted history entry: $id');
  }

  /// Delete all entries for a seed
  Future<void> deleteEntriesForSeed(int seed) async {
    if (_box == null) return;

    final keysToDelete = _box!.values
        .where((entry) => entry.seed == seed)
        .map((entry) => entry.id)
        .toList();

    for (var key in keysToDelete) {
      await _box!.delete(key);
    }
    _log.info('Deleted ${keysToDelete.length} entries for seed: $seed');
  }

  /// Clear all history
  Future<void> clearAll() async {
    await _box?.clear();
    _log.info('Cleared all history');
  }

  /// Get total entry count
  int get entryCount => _box?.length ?? 0;
}
