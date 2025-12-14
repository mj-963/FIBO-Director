import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import '../../../models/history_entry.dart';
import '../../../models/structured_prompt.dart';
import '../../../providers/director_provider.dart';
import '../../../providers/history_provider.dart';

class HistoryPanel extends ConsumerWidget {
  const HistoryPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyState = ref.watch(historyProvider);
    final latestPerSeed = historyState.latestPerSeed;

    if (!historyState.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.cyanAccent),
      );
    }

    if (latestPerSeed.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              color: Colors.white.withValues(alpha: 0.3),
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              'No history yet',
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              'Generated images will appear here',
              style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            children: [
              Text(
                '${latestPerSeed.length} sessions',
                style: GoogleFonts.inter(color: Colors.white38, fontSize: 10),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _showClearConfirmation(context, ref),
                child: Text(
                  'Clear',
                  style: GoogleFonts.inter(color: Colors.white38, fontSize: 10),
                ),
              ),
            ],
          ),
        ),
        // History grid
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Calculate columns based on width (min 80px per tile)
              final crossAxisCount = (constraints.maxWidth / 90).floor().clamp(
                2,
                6,
              );
              return GridView.builder(
                padding: const EdgeInsets.all(6),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                  childAspectRatio: 1,
                ),
                itemCount: latestPerSeed.length,
                itemBuilder: (context, index) {
                  final entry = latestPerSeed[index];
                  final entriesForSeed =
                      historyState.entriesBySeed[entry.seed] ?? [];
                  return _HistoryTile(
                    entry: entry,
                    variationCount: entriesForSeed.length,
                    allEntries: entriesForSeed,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showClearConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          'Clear History',
          style: GoogleFonts.inter(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to clear all history? This cannot be undone.',
          style: GoogleFonts.inter(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () {
              ref.read(historyProvider.notifier).clearAll();
              Navigator.pop(context);
            },
            child: Text(
              'Clear',
              style: GoogleFonts.inter(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends ConsumerWidget {
  final HistoryEntry entry;
  final int variationCount;
  final List<HistoryEntry> allEntries;

  const _HistoryTile({
    required this.entry,
    required this.variationCount,
    required this.allEntries,
  });

  void _downloadImage(String url, String filename) {
    html.AnchorElement(href: url)
      ..setAttribute('download', filename)
      ..setAttribute('target', '_blank')
      ..click();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentSeed = ref.watch(directorStateProvider).seed;
    final isCurrentSeed = currentSeed == entry.seed;

    return GestureDetector(
      onTap: () => _loadEntry(context, ref, entry),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isCurrentSeed
                ? Colors.cyanAccent
                : Colors.white.withValues(alpha: 0.1),
            width: isCurrentSeed ? 2 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Image
              CachedNetworkImage(
                imageUrl: entry.imageUrl,
                fit: BoxFit.cover,

                progressIndicatorBuilder: (context, url, downloadProgress) {
                  return CircularProgressIndicator(
                    value: downloadProgress.progress,
                    color: Colors.cyanAccent,
                    strokeWidth: 2,
                  );
                },
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error, color: Colors.red),
              ),
              // Bottom action bar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Variations button
                      if (variationCount > 1)
                        GestureDetector(
                          onTap: () => _showVariations(context, ref),
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.layers,
                                  color: Colors.cyanAccent,
                                  size: 12,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  '$variationCount',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      // Download button
                      GestureDetector(
                        onTap: () => _downloadImage(
                          entry.imageUrl,
                          'fibo_${entry.seed}_${entry.timestamp.millisecondsSinceEpoch}.png',
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          child: const Icon(
                            Icons.download,
                            color: Colors.white70,
                            size: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _loadEntry(BuildContext context, WidgetRef ref, HistoryEntry entry) {
    try {
      final promptJson = jsonDecode(entry.structuredPromptJson);
      final structuredPrompt = StructuredPrompt.fromJson(promptJson);

      ref
          .read(directorStateProvider.notifier)
          .loadFromHistory(
            seed: entry.seed,
            imageUrl: entry.imageUrl,
            structuredPrompt: structuredPrompt,
          );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load image: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _showVariations(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) =>
          _VariationsSheet(entries: allEntries, seed: entry.seed),
    );
  }
}

class _VariationsSheet extends ConsumerWidget {
  final List<HistoryEntry> entries;
  final int seed;

  const _VariationsSheet({required this.entries, required this.seed});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Handle
        Container(
          margin: const EdgeInsets.only(top: 8),
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        // Header
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                'Variations',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                'Seed: $seed',
                style: GoogleFonts.jetBrainsMono(
                  color: Colors.cyanAccent,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white12, height: 1),
        // Grid of variations
        Flexible(
          child: GridView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return _VariationTile(entry: entry);
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _VariationTile extends ConsumerWidget {
  final HistoryEntry entry;

  const _VariationTile({required this.entry});

  void _downloadImage(String url, String filename) {
    html.AnchorElement(href: url)
      ..setAttribute('download', filename)
      ..setAttribute('target', '_blank')
      ..click();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        try {
          final promptJson = jsonDecode(entry.structuredPromptJson);
          final structuredPrompt = StructuredPrompt.fromJson(promptJson);

          ref
              .read(directorStateProvider.notifier)
              .loadFromHistory(
                seed: entry.seed,
                imageUrl: entry.imageUrl,
                structuredPrompt: structuredPrompt,
              );
          Navigator.pop(context);
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to load: $e'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white12),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: CachedNetworkImage(
                imageUrl: entry.imageUrl,
                fit: BoxFit.cover,

                progressIndicatorBuilder: (context, url, downloadProgress) {
                  return CircularProgressIndicator(
                    value: downloadProgress.progress,
                    color: Colors.cyanAccent,
                    strokeWidth: 2,
                  );
                },
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error, color: Colors.red),
              ),
            ),
            // Bottom bar with refinement badge and download
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.8),
                    ],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(7),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Refinement badge
                    if (entry.isRefinement)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'R',
                          style: GoogleFonts.inter(
                            color: Colors.orangeAccent,
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 16),
                    // Download button
                    GestureDetector(
                      onTap: () => _downloadImage(
                        entry.imageUrl,
                        'fibo_${entry.seed}_${entry.timestamp.millisecondsSinceEpoch}.png',
                      ),
                      child: const Icon(
                        Icons.download,
                        color: Colors.white70,
                        size: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
