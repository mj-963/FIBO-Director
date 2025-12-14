import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/history_entry.dart';
import '../models/structured_prompt.dart';
import '../services/history_service.dart';

/// Provider for the history service singleton
final historyServiceProvider = Provider<HistoryService>((ref) {
  return HistoryService();
});

/// State for history - holds all entries grouped by seed
class HistoryState {
  final bool isInitialized;
  final Map<int, List<HistoryEntry>> entriesBySeed;
  final List<HistoryEntry> latestPerSeed;

  HistoryState({
    this.isInitialized = false,
    this.entriesBySeed = const {},
    this.latestPerSeed = const [],
  });

  HistoryState copyWith({
    bool? isInitialized,
    Map<int, List<HistoryEntry>>? entriesBySeed,
    List<HistoryEntry>? latestPerSeed,
  }) {
    return HistoryState(
      isInitialized: isInitialized ?? this.isInitialized,
      entriesBySeed: entriesBySeed ?? this.entriesBySeed,
      latestPerSeed: latestPerSeed ?? this.latestPerSeed,
    );
  }
}

/// Notifier for managing history state
class HistoryNotifier extends Notifier<HistoryState> {
  @override
  HistoryState build() {
    return HistoryState();
  }

  /// Initialize the history service
  Future<void> init() async {
    final service = ref.read(historyServiceProvider);
    await service.init();
    _refreshState();
    state = state.copyWith(isInitialized: true);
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
    final service = ref.read(historyServiceProvider);
    await service.addEntry(
      seed: seed,
      imageUrl: imageUrl,
      prompt: prompt,
      structuredPrompt: structuredPrompt,
      isRefinement: isRefinement,
      changeDescription: changeDescription,
    );
    _refreshState();
  }

  /// Delete a specific entry
  Future<void> deleteEntry(String id) async {
    final service = ref.read(historyServiceProvider);
    await service.deleteEntry(id);
    _refreshState();
  }

  /// Delete all entries for a seed
  Future<void> deleteEntriesForSeed(int seed) async {
    final service = ref.read(historyServiceProvider);
    await service.deleteEntriesForSeed(seed);
    _refreshState();
  }

  /// Clear all history
  Future<void> clearAll() async {
    final service = ref.read(historyServiceProvider);
    await service.clearAll();
    _refreshState();
  }

  /// Refresh state from service
  void _refreshState() {
    final service = ref.read(historyServiceProvider);
    state = state.copyWith(
      entriesBySeed: service.getEntriesGroupedBySeed(),
      latestPerSeed: service.getLatestPerSeed(),
    );
  }
}

/// Provider for history state
final historyProvider = NotifierProvider<HistoryNotifier, HistoryState>(
  HistoryNotifier.new,
);
