import 'package:hive/hive.dart';

part 'history_entry.g.dart';

@HiveType(typeId: 0)
class HistoryEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int seed;

  @HiveField(2)
  final String imageUrl;

  @HiveField(3)
  final String prompt;

  @HiveField(4)
  final String structuredPromptJson;

  @HiveField(5)
  final DateTime timestamp;

  @HiveField(6)
  final bool isRefinement;

  @HiveField(7)
  final String? changeDescription;

  HistoryEntry({
    required this.id,
    required this.seed,
    required this.imageUrl,
    required this.prompt,
    required this.structuredPromptJson,
    required this.timestamp,
    this.isRefinement = false,
    this.changeDescription,
  });
}
