import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fibo_director/ui/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import '../../../models/history_entry.dart';
import '../../../models/structured_prompt.dart';
import '../../../providers/director_provider.dart';
import '../../../providers/history_provider.dart';
import 'hdr_panel.dart';

class PreviewPanel extends ConsumerWidget {
  const PreviewPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(directorStateProvider);
    final isHdrMode = state.hdrState != HdrState.idle;

    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // Main preview or HDR panel
          if (isHdrMode)
            const Positioned.fill(child: HdrPanel())
          else
            Center(
              child: state.isLoading
                  ? const ShimmerLoader()
                  : state.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: state.imageUrl!,
                      fit: BoxFit.contain,

                      progressIndicatorBuilder:
                          (context, url, downloadProgress) {
                            return CircularProgressIndicator(
                              value: downloadProgress.progress,
                              color: Colors.white,
                              strokeWidth: 2,
                            );
                          },
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error, color: Colors.red),
                    )
                  : const Text(
                      'Ready to Direct',
                      style: TextStyle(color: Colors.grey),
                    ),
            ),

          // Floating toolbar
          Positioned(
            top: 16,
            right: 16,
            child: _buildToolbar(context, ref, state),
          ),

          // Seed badge and download button (bottom left)
          if (state.seed != null)
            Positioned(
              bottom: 16,
              left: 16,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Seed badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.casino_outlined,
                          color: Colors.white54,
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Seed: ${state.seed}',
                          style: GoogleFonts.jetBrainsMono(
                            color: Colors.white54,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Download button
                  if (state.imageUrl != null)
                    GestureDetector(
                      onTap: () {
                        html.AnchorElement(href: state.imageUrl!)
                          ..setAttribute('download', 'fibo_${state.seed}.png')
                          ..setAttribute('target', '_blank')
                          ..click();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: const Icon(
                          Icons.download,
                          color: Colors.white54,
                          size: 14,
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  // Compare button
                  GestureDetector(
                    onTap: () => _showCompareDialog(context, ref),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(
                        Icons.compare,
                        color: Colors.white54,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildToolbar(
    BuildContext context,
    WidgetRef ref,
    DirectorState state,
  ) {
    final hasImage = state.imageUrl != null && state.seed != null;
    final isHdrMode = state.hdrState != HdrState.idle;

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // HDR button
          _buildToolbarButton(
            icon: Icons.hdr_on,
            label: 'HDR',
            isActive: isHdrMode,
            isEnabled: hasImage || isHdrMode,
            onTap: () {
              if (isHdrMode) {
                ref.read(directorStateProvider.notifier).exitHdrMode();
              } else if (hasImage) {
                ref.read(directorStateProvider.notifier).enterHdrMode();
              }
            },
            tooltip: isHdrMode
                ? 'Exit HDR Mode'
                : hasImage
                ? 'HDR Brackets'
                : 'Generate an image first',
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required bool isEnabled,
    required VoidCallback onTap,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive
                    ? Colors.cyanAccent
                    : isEnabled
                    ? Colors.white70
                    : Colors.white24,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  color: isActive
                      ? Colors.cyanAccent
                      : isEnabled
                      ? Colors.white70
                      : Colors.white24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCompareDialog(BuildContext context, WidgetRef ref) {
    showDialog(context: context, builder: (context) => const _CompareDialog());
  }
}

class _CompareDialog extends ConsumerStatefulWidget {
  const _CompareDialog();

  @override
  ConsumerState<_CompareDialog> createState() => _CompareDialogState();
}

class _CompareDialogState extends ConsumerState<_CompareDialog> {
  HistoryEntry? _leftImage;
  HistoryEntry? _rightImage;

  @override
  void initState() {
    super.initState();
    // Pre-select current image as left if available
    final state = ref.read(directorStateProvider);
    final historyState = ref.read(historyProvider);

    if (state.imageUrl != null && state.seed != null) {
      // Find current image in history
      for (var entry in historyState.latestPerSeed) {
        if (entry.seed == state.seed) {
          _leftImage = entry;
          break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyState = ref.watch(historyProvider);
    final allEntries = historyState.latestPerSeed;

    return Dialog(
      backgroundColor: const Color(0xFF1A1A1A),
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.85,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Icon(Icons.compare, color: Colors.cyanAccent, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Compare Images',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white54),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Compare view
            Expanded(
              child: Row(
                children: [
                  // Left image
                  Expanded(
                    child: _buildCompareSlot(
                      label: 'Before',
                      entry: _leftImage,
                      onSelect: () =>
                          _selectImage(isLeft: true, allEntries: allEntries),
                      onClear: () => setState(() => _leftImage = null),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Right image
                  Expanded(
                    child: _buildCompareSlot(
                      label: 'After',
                      entry: _rightImage,
                      onSelect: () =>
                          _selectImage(isLeft: false, allEntries: allEntries),
                      onClear: () => setState(() => _rightImage = null),
                    ),
                  ),
                ],
              ),
            ),

            // Actions
            if (_leftImage != null && _rightImage != null) ...[
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      // Swap images
                      setState(() {
                        final temp = _leftImage;
                        _leftImage = _rightImage;
                        _rightImage = temp;
                      });
                    },
                    icon: const Icon(Icons.swap_horiz, size: 18),
                    label: const Text('Swap'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Load the "After" image
                      if (_rightImage != null) {
                        try {
                          final promptJson = jsonDecode(
                            _rightImage!.structuredPromptJson,
                          );
                          final structuredPrompt = StructuredPrompt.fromJson(
                            promptJson,
                          );
                          ref
                              .read(directorStateProvider.notifier)
                              .loadFromHistory(
                                seed: _rightImage!.seed,
                                imageUrl: _rightImage!.imageUrl,
                                structuredPrompt: structuredPrompt,
                              );
                          Navigator.pop(context);
                        } catch (e) {
                          // Handle error
                        }
                      }
                    },
                    icon: const Icon(Icons.check, size: 18),
                    label: const Text('Use "After"'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyanAccent,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCompareSlot({
    required String label,
    required HistoryEntry? entry,
    required VoidCallback onSelect,
    required VoidCallback onClear,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (entry != null) ...[
              const Spacer(),
              Text(
                'Seed: ${entry.seed}',
                style: GoogleFonts.jetBrainsMono(
                  color: Colors.cyanAccent,
                  fontSize: 10,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onClear,
                child: const Icon(Icons.close, color: Colors.white38, size: 16),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: GestureDetector(
            onTap: onSelect,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: entry != null
                      ? Colors.cyanAccent.withValues(alpha: 0.5)
                      : Colors.white.withValues(alpha: 0.1),
                ),
              ),
              child: entry != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: CachedNetworkImage(
                        imageUrl: entry.imageUrl,
                        fit: BoxFit.contain,

                        progressIndicatorBuilder:
                            (context, url, downloadProgress) {
                              return CircularProgressIndicator(
                                value: downloadProgress.progress,
                                color: Colors.cyanAccent,
                                strokeWidth: 2,
                              );
                            },
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error, color: Colors.red),
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            color: Colors.white.withValues(alpha: 0.3),
                            size: 48,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Click to select',
                            style: GoogleFonts.inter(
                              color: Colors.white38,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }

  void _selectImage({
    required bool isLeft,
    required List<HistoryEntry> allEntries,
  }) {
    final historyState = ref.read(historyProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => _ImageSelectorSheet(
        entries: allEntries,
        entriesBySeed: historyState.entriesBySeed,
        onSelect: (entry) {
          setState(() {
            if (isLeft) {
              _leftImage = entry;
            } else {
              _rightImage = entry;
            }
          });
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _ImageSelectorSheet extends StatelessWidget {
  final List<HistoryEntry> entries;
  final Map<int, List<HistoryEntry>> entriesBySeed;
  final Function(HistoryEntry) onSelect;

  const _ImageSelectorSheet({
    required this.entries,
    required this.entriesBySeed,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    // Flatten all entries for selection
    final allImages = <HistoryEntry>[];
    for (var seedEntries in entriesBySeed.values) {
      allImages.addAll(seedEntries);
    }
    allImages.sort((a, b) => b.timestamp.compareTo(a.timestamp));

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
                'Select Image',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${allImages.length} images',
                style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white12, height: 1),
        // Grid
        Flexible(
          child: allImages.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      'No images in history',
                      style: GoogleFonts.inter(color: Colors.white38),
                    ),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: allImages.length,
                  itemBuilder: (context, index) {
                    final entry = allImages[index];
                    return GestureDetector(
                      onTap: () => onSelect(entry),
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
                                fit: BoxFit.contain,

                                progressIndicatorBuilder:
                                    (context, url, downloadProgress) {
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
                            // Refinement badge
                            if (entry.isRefinement)
                              Positioned(
                                top: 4,
                                left: 4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black87,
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
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
