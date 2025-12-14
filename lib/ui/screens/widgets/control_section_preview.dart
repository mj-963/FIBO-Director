import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A text preview/edit field for control sections
/// Shows what the controls are generating and allows manual override
class ControlSectionPreview extends StatefulWidget {
  final String label;
  final String generatedText;
  final ValueChanged<String> onTextChanged;
  final String hint;

  const ControlSectionPreview({
    super.key,
    required this.label,
    required this.generatedText,
    required this.onTextChanged,
    this.hint = 'No settings configured',
  });

  @override
  State<ControlSectionPreview> createState() => _ControlSectionPreviewState();
}

class _ControlSectionPreviewState extends State<ControlSectionPreview> {
  late TextEditingController _controller;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.generatedText);
  }

  @override
  void didUpdateWidget(ControlSectionPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only update if not currently editing (to avoid overwriting user input)
    if (!_isEditing && widget.generatedText != oldWidget.generatedText) {
      _controller.text = widget.generatedText;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.preview,
              size: 12,
              color: Colors.white.withValues(alpha: 0.4),
            ),
            const SizedBox(width: 6),
            Text(
              widget.label.toUpperCase(),
              style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.4),
                fontSize: 9,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            if (!_isEditing)
              IconButton(
                onPressed: () => setState(() => _isEditing = true),
                icon: Icon(
                  Icons.edit,
                  size: 14,
                  color: Colors.cyanAccent.withValues(alpha: 0.6),
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                tooltip: 'Edit manually',
              ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _isEditing
                ? Colors.cyanAccent.withValues(alpha: 0.05)
                : Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _isEditing
                  ? Colors.cyanAccent.withValues(alpha: 0.3)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: _isEditing
              ? Column(
                  children: [
                    TextField(
                      controller: _controller,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                      decoration: InputDecoration(
                        hintText: widget.hint,
                        hintStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                      maxLines: 3,
                      onChanged: (value) => widget.onTextChanged(value),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _controller.text = widget.generatedText;
                              _isEditing = false;
                            });
                          },
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.inter(fontSize: 10),
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () {
                            widget.onTextChanged(_controller.text);
                            setState(() => _isEditing = false);
                          },
                          child: Text(
                            'Apply',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: Colors.cyanAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              : Text(
                  widget.generatedText.isEmpty
                      ? widget.hint
                      : widget.generatedText,
                  style: GoogleFonts.inter(
                    color: widget.generatedText.isEmpty
                        ? Colors.white.withValues(alpha: 0.3)
                        : Colors.white.withValues(alpha: 0.7),
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
        ),
      ],
    );
  }
}
