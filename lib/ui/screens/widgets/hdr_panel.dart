import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import '../../../providers/director_provider.dart';

class HdrPanel extends ConsumerWidget {
  const HdrPanel({super.key});

  /// Download a single image
  void _downloadImage(String url, String filename) {
    html.AnchorElement(href: url)
      ..setAttribute('download', filename)
      ..setAttribute('target', '_blank')
      ..click();
  }

  /// Download all HDR brackets
  void _downloadAllBrackets(
    BuildContext context,
    List<ExposureBracket> brackets,
  ) {
    for (var bracket in brackets) {
      final filename = 'hdr_bracket_${bracket.ev.toStringAsFixed(0)}ev.png';
      _downloadImage(bracket.imageUrl, filename);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading ${brackets.length} HDR brackets...'),
        backgroundColor: Colors.cyanAccent.withValues(alpha: 0.9),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(directorStateProvider);
    final hdrState = state.hdrState;
    final brackets = state.hdrBrackets;

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.95),
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(16)),
        border: Border.all(
          color: Colors.cyanAccent.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.hdr_on, color: Colors.cyanAccent, size: 24),
                const SizedBox(width: 8),
                Text(
                  'HDR Multi-Exposure',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (hdrState == HdrState.complete) ...[
                  IconButton(
                    onPressed: () {
                      ref
                          .read(directorStateProvider.notifier)
                          .generateHdrBrackets(forceRegenerate: true);
                    },
                    icon: const Icon(Icons.refresh, color: Colors.white54),
                    tooltip: 'Regenerate Brackets',
                  ),
                  IconButton(
                    onPressed: () {
                      ref.read(directorStateProvider.notifier).exitHdrMode();
                    },
                    icon: const Icon(Icons.close, color: Colors.white54),
                    tooltip: 'Close HDR',
                  ),
                  Padding(padding: const EdgeInsets.only(right: 80)),
                ],
              ],
            ),
          ),

          // Content
          Expanded(
            child: _buildContent(context, ref, hdrState, brackets, state),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    HdrState hdrState,
    List<ExposureBracket> brackets,
    DirectorState state,
  ) {
    switch (hdrState) {
      case HdrState.idle:
        return _buildIdleState(context, ref, state);
      case HdrState.generatingBrackets:
        return _buildGeneratingState(brackets);
      case HdrState.processing:
        return _buildProcessingState();
      case HdrState.complete:
        return _buildCompleteState(context, ref, brackets, state);
    }
  }

  Widget _buildIdleState(
    BuildContext context,
    WidgetRef ref,
    DirectorState state,
  ) {
    final hasImage = state.imageUrl != null && state.seed != null;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_fix_high,
              color: Colors.cyanAccent.withValues(alpha: 0.5),
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              'HDR Bracket Generation',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Generate 3 bracketed exposures from your image:\n'
              '• Underexposed (-2 EV) - Highlight detail\n'
              '• Normal (0 EV) - Balanced\n'
              '• Overexposed (+2 EV) - Shadow detail',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                color: Colors.white54,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: hasImage
                  ? () {
                      ref
                          .read(directorStateProvider.notifier)
                          .generateHdrBrackets();
                    }
                  : null,
              icon: const Icon(Icons.hdr_strong),
              label: const Text('Generate HDR Brackets'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
            if (!hasImage)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'Generate an image first',
                  style: GoogleFonts.inter(color: Colors.orange, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneratingState(List<ExposureBracket> brackets) {
    // Determine which bracket is currently being generated
    final bracketLabels = [
      'Underexposed (-2 EV)',
      'Normal (0 EV)',
      'Overexposed (+2 EV)',
    ];
    final currentBracketIndex = brackets.length;
    final currentBracketLabel = currentBracketIndex < 3
        ? bracketLabels[currentBracketIndex]
        : 'Completing...';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Progress indicator with bracket info
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    value: brackets.length / 3,
                    color: Colors.cyanAccent,
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    strokeWidth: 4,
                  ),
                ),
                Text(
                  '${brackets.length}/3',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Generating HDR Brackets',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.cyanAccent,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  currentBracketLabel,
                  style: GoogleFonts.inter(
                    color: Colors.cyanAccent,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Show completed brackets
            if (brackets.isNotEmpty) ...[
              Text(
                'Completed:',
                style: GoogleFonts.inter(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: brackets.map((bracket) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: CachedNetworkImage(
                        imageUrl: bracket.imageUrl,
                        fit: BoxFit.cover,
                        height: 60,
                        width: 60,

                        progressIndicatorBuilder:
                            (context, url, downloadProgress) {
                              return CircularProgressIndicator(
                                value: downloadProgress.progress,
                                color: Colors.white,
                              );
                            },
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error, color: Colors.red),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProcessingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.cyanAccent),
          const SizedBox(height: 16),
          Text(
            'Processing HDR...',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompleteState(
    BuildContext context,
    WidgetRef ref,
    List<ExposureBracket> brackets,
    DirectorState state,
  ) {
    return Column(
      children: [
        // Bracket thumbnails
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EXPOSURE BRACKETS',
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 10,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: brackets.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final bracket = brackets[index];
                    return _buildBracketCard(context, bracket);
                  },
                ),
              ),
            ],
          ),
        ),

        const Spacer(),

        // Download all button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _downloadAllBrackets(context, brackets),
              icon: const Icon(Icons.download, size: 18),
              label: const Text('Download All Brackets'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 12),
                textStyle: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Info text
        Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.cyanAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.cyanAccent.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.cyanAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Use these bracketed exposures in your HDR editing software (Photoshop, Lightroom, etc.) for true HDR merging.',
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBracketCard(BuildContext context, ExposureBracket bracket) {
    final filename = 'hdr_bracket_${bracket.ev.toStringAsFixed(0)}ev.png';

    return GestureDetector(
      onTap: () {
        // Show full-size preview
        showDialog(
          context: context,
          builder: (context) => Dialog(
            backgroundColor: Colors.black,
            child: Stack(
              children: [
                InteractiveViewer(
                  child: CachedNetworkImage(imageUrl: bracket.imageUrl),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () =>
                            _downloadImage(bracket.imageUrl, filename),
                        icon: const Icon(Icons.download, color: Colors.white),
                        tooltip: 'Download',
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      bracket.label,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      child: Container(
        width: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white24),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(7),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: bracket.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) {
                            return CircularProgressIndicator(
                              value: downloadProgress.progress,
                              color: Colors.white,
                            );
                          },
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error, color: Colors.red),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(7),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      bracket.label,
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Download button overlay
            Positioned(
              top: 4,
              right: 4,
              child: Material(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => _downloadImage(bracket.imageUrl, filename),
                  borderRadius: BorderRadius.circular(16),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.download,
                      color: Colors.white70,
                      size: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
