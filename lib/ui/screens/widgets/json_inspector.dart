import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class JsonInspector extends ConsumerStatefulWidget {
  const JsonInspector({super.key});

  @override
  ConsumerState<JsonInspector> createState() => _JsonInspectorState();
}

class _JsonInspectorState extends ConsumerState<JsonInspector> {
  bool _isEditing = false;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final structuredPrompt = state.structuredPrompt;

    if (structuredPrompt == null) {
      return const Center(
        child: Text('No Data', style: TextStyle(color: Colors.grey)),
      );
    }

    // Update controller text if not editing to keep in sync
    if (!_isEditing) {
      const encoder = JsonEncoder.withIndent('  ');
      _controller.text = encoder.convert(structuredPrompt.toJson());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'JSON INSPECTOR',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 1.5,
              ),
            ),
            IconButton(
              icon: Icon(
                _isEditing ? Icons.check : Icons.edit,
                color: _isEditing ? Colors.greenAccent : Colors.white,
                size: 20,
              ),
              onPressed: () {
                if (_isEditing) {
                  // Save changes
                  try {
                    final json = jsonDecode(_controller.text);
                    final newPrompt = StructuredPrompt.fromJson(json);
                    ref
                        .read(directorStateProvider.notifier)
                        .updateStructuredPrompt(newPrompt);
                    // Trigger refine? Maybe optional. For now just update state.
                    // ref.read(directorStateProvider.notifier).refineImage(newPrompt);
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Invalid JSON: $e')));
                    return; // Don't exit edit mode
                  }
                }
                setState(() {
                  _isEditing = !_isEditing;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: _isEditing
                ? TextField(
                    controller: _controller,
                    maxLines: null,
                    style: GoogleFonts.firaCode(
                      color: Colors.greenAccent,
                      fontSize: 12,
                    ),
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(12),
                      border: InputBorder.none,
                    ),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _controller.text,
                      style: GoogleFonts.firaCode(
                        color: Colors.cyanAccent.withValues(alpha: 0.8),
                        fontSize: 12,
                      ),
                    ),
                  ),
          ),
        ),
        if (_isEditing)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.1),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                try {
                  setState(() {
                    // Show loading indicator if needed, or rely on global loading state
                  });
                  final json = jsonDecode(_controller.text);
                  final newPrompt = StructuredPrompt.fromJson(json);

                  // We need to await this to know if it succeeded
                  await ref
                      .read(directorStateProvider.notifier)
                      .refineImage(newPrompt);

                  // Check for error in state
                  final error = ref.read(directorStateProvider).error;
                  if (error != null) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Refine Failed: $error'),
                          backgroundColor: Colors.red,
                          duration: const Duration(seconds: 5),
                        ),
                      );
                    }
                    // Do NOT exit edit mode
                  } else {
                    setState(() {
                      _isEditing = false;
                    });
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Invalid JSON: $e')));
                  }
                }
              },
              child: ref.watch(directorStateProvider).isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text("Refine Image"),
            ),
          ),
      ],
    );
  }
}
