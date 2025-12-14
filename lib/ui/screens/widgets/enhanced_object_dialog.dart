import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/structured_prompt.dart';
import '../../../providers/director_provider.dart';

enum ObjectTemplate {
  person,
  animal,
  vehicle,
  building,
  nature,
  product,
  abstract,
  custom,
}

class EnhancedObjectDialog extends ConsumerStatefulWidget {
  final PromptObject? existingObject;
  final int? index; // null for new object

  const EnhancedObjectDialog({super.key, this.existingObject, this.index});

  @override
  ConsumerState<EnhancedObjectDialog> createState() =>
      _EnhancedObjectDialogState();
}

class _EnhancedObjectDialogState extends ConsumerState<EnhancedObjectDialog> {
  late ObjectTemplate _selectedTemplate;
  late TextEditingController _descController;
  late TextEditingController _colorController;
  late TextEditingController _locationController;
  late TextEditingController _textureController;
  late TextEditingController _appearanceController;
  late TextEditingController _actionController;

  // Character-specific
  String? _gender;
  String? _expression;
  String? _pose;
  double _age = 30.0;
  late TextEditingController _orientationController;
  late TextEditingController _clothingController;
  late TextEditingController _skinToneController;
  late TextEditingController _sizeController;

  static const _expressions = [
    'Neutral',
    'Happy',
    'Sad',
    'Angry',
    'Surprised',
    'Fearful',
    'Disgusted',
    'Contemplative',
    'Serious',
    'Joyful',
    'Stern',
    'Playful',
  ];

  static const _poses = [
    'Standing',
    'Sitting',
    'Lying down',
    'Kneeling',
    'Crouching',
    'Walking',
    'Running',
    'Dancing',
    'Upright',
    'Relaxed',
    'Tense',
  ];

  @override
  void initState() {
    super.initState();
    _selectedTemplate = ObjectTemplate.custom;

    _descController = TextEditingController(
      text: widget.existingObject?.description ?? '',
    );
    _colorController = TextEditingController(
      text: widget.existingObject?.shapeAndColor ?? '',
    );
    _locationController = TextEditingController(
      text: widget.existingObject?.location ?? 'center',
    );
    _sizeController = TextEditingController(
      text: widget.existingObject?.relativeSize ?? 'medium',
    );
    _textureController = TextEditingController(
      text: widget.existingObject?.texture ?? '',
    );

    // Collect custom values that don't match dropdowns
    final customDetails = <String>[];
    if (widget.existingObject?.appearanceDetails != null &&
        widget.existingObject!.appearanceDetails!.isNotEmpty) {
      customDetails.add(widget.existingObject!.appearanceDetails!);
    }

    // Only use values if they exist in our predefined options
    _gender = widget.existingObject?.gender;

    final apiExpression = widget.existingObject?.expression;
    if (_expressions.contains(apiExpression)) {
      _expression = apiExpression;
    } else if (apiExpression != null && apiExpression.isNotEmpty) {
      _expression = null;
      customDetails.add('Expression: $apiExpression');
    }

    final apiPose = widget.existingObject?.pose;
    if (_poses.contains(apiPose)) {
      _pose = apiPose;
    } else if (apiPose != null && apiPose.isNotEmpty) {
      _pose = null;
      customDetails.add('Pose: $apiPose');
    }

    _orientationController = TextEditingController(
      text: widget.existingObject?.orientation ?? '',
    );

    // Put custom details in appearance field so user can see API values
    _appearanceController = TextEditingController(
      text: customDetails.join(', '),
    );

    _actionController = TextEditingController(
      text: widget.existingObject?.action ?? '',
    );
    _clothingController = TextEditingController(
      text: widget.existingObject?.clothing ?? '',
    );
    _skinToneController = TextEditingController(
      text: widget.existingObject?.skinTone ?? '',
    );

    // Load age from existing object
    if (widget.existingObject?.age != null) {
      _age = widget.existingObject!.age!.toDouble();
    }

    // Detect template from existing object
    if (widget.existingObject?.gender != null) {
      _selectedTemplate = ObjectTemplate.person;
    }
  }

  @override
  void dispose() {
    _descController.dispose();
    _colorController.dispose();
    _locationController.dispose();
    _sizeController.dispose();
    _textureController.dispose();
    _appearanceController.dispose();
    _actionController.dispose();
    _orientationController.dispose();
    _clothingController.dispose();
    _skinToneController.dispose();
    super.dispose();
  }

  void _applyTemplate(ObjectTemplate template) {
    setState(() {
      _selectedTemplate = template;
      switch (template) {
        case ObjectTemplate.person:
          if (_descController.text.isEmpty) {
            _descController.text = 'A person';
          }
          _gender ??= 'male';
          _expression ??= 'Neutral';
          _pose ??= 'Standing';
          break;
        case ObjectTemplate.animal:
          if (_descController.text.isEmpty) {
            _descController.text = 'An animal';
          }
          break;
        case ObjectTemplate.vehicle:
          if (_descController.text.isEmpty) {
            _descController.text = 'A vehicle';
          }
          break;
        case ObjectTemplate.building:
          if (_descController.text.isEmpty) {
            _descController.text = 'A building';
          }
          break;
        case ObjectTemplate.nature:
          if (_descController.text.isEmpty) {
            _descController.text = 'Natural element';
          }
          break;
        case ObjectTemplate.product:
          if (_descController.text.isEmpty) {
            _descController.text = 'A product';
          }
          break;
        case ObjectTemplate.abstract:
          if (_descController.text.isEmpty) {
            _descController.text = 'Abstract element';
          }
          break;
        case ObjectTemplate.custom:
          break;
      }
    });
  }

  void _save() {
    final newObject = PromptObject(
      description: _descController.text,
      location: _locationController.text.isEmpty
          ? 'center'
          : _locationController.text,
      shapeAndColor: _colorController.text.isEmpty
          ? null
          : _colorController.text,
      texture: _textureController.text.isEmpty ? null : _textureController.text,
      appearanceDetails: _appearanceController.text.isEmpty
          ? null
          : _appearanceController.text,
      relativeSize: _sizeController.text.isEmpty ? null : _sizeController.text,
      orientation: _orientationController.text.isEmpty
          ? null
          : _orientationController.text,
      // Character-specific
      gender: _selectedTemplate == ObjectTemplate.person ? _gender : null,
      expression: _selectedTemplate == ObjectTemplate.person
          ? _expression
          : null,
      pose: _selectedTemplate == ObjectTemplate.person ? _pose : null,
      action: _actionController.text.isEmpty ? null : _actionController.text,
      age: _selectedTemplate == ObjectTemplate.person ? _age.round() : null,
      clothing: _clothingController.text.isEmpty
          ? null
          : _clothingController.text,
      skinTone: _skinToneController.text.isEmpty
          ? null
          : _skinToneController.text,
    );

    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final currentObjects = currentPrompt.objects ?? [];
      final List<PromptObject> updatedObjects;

      if (widget.index != null) {
        // Edit existing
        updatedObjects = List<PromptObject>.from(currentObjects);
        updatedObjects[widget.index!] = newObject;
      } else {
        // Add new
        updatedObjects = List<PromptObject>.from(currentObjects)
          ..add(newObject);
      }

      final newPrompt = currentPrompt.copyWith(objects: updatedObjects);
      ref
          .read(directorStateProvider.notifier)
          .updateStructuredPrompt(newPrompt);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text(
        widget.index != null ? 'Edit Object' : 'Add Object',
        style: GoogleFonts.oswald(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SizedBox(
        width: 500,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Template Selector
              Text(
                'TEMPLATE',
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 10,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ObjectTemplate.values.map((template) {
                  final isSelected = _selectedTemplate == template;
                  return ChoiceChip(
                    label: Text(_templateName(template)),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) _applyTemplate(template);
                    },
                    selectedColor: Colors.cyanAccent,
                    backgroundColor: Colors.white.withValues(alpha: 0.05),
                    labelStyle: GoogleFonts.inter(
                      fontSize: 11,
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Description
              _buildTextField(
                controller: _descController,
                label: 'Description',
                hint: 'Describe the object in detail...',
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Character-specific fields
              if (_selectedTemplate == ObjectTemplate.person) ...[
                // Gender
                _buildDropdown(
                  label: 'Gender',
                  value: _gender,
                  options: ['male', 'female', 'non-binary'],
                  onChanged: (value) => setState(() => _gender = value),
                ),
                const SizedBox(height: 16),

                // Age slider
                Text(
                  'AGE: ${_age.round()} years',
                  style: GoogleFonts.inter(
                    color: Colors.white54,
                    fontSize: 10,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Slider(
                  value: _age,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  activeColor: Colors.cyanAccent,
                  inactiveColor: Colors.white.withValues(alpha: 0.2),
                  onChanged: (value) => setState(() => _age = value),
                ),
                const SizedBox(height: 16),

                // Expression
                _buildDropdown(
                  label: 'Expression',
                  value: _expression,
                  options: _expressions,
                  onChanged: (value) => setState(() => _expression = value),
                ),
                const SizedBox(height: 16),

                // Pose
                _buildDropdown(
                  label: 'Pose',
                  value: _pose,
                  options: _poses,
                  onChanged: (value) => setState(() => _pose = value),
                ),
                const SizedBox(height: 16),

                // Action
                _buildTextField(
                  controller: _actionController,
                  label: 'Action',
                  hint: 'What are they doing? (e.g., reading a book)',
                ),
                const SizedBox(height: 16),

                // Clothing
                _buildTextField(
                  controller: _clothingController,
                  label: 'Clothing',
                  hint: 'e.g., Dark blue blazer, white shirt',
                ),
                const SizedBox(height: 16),

                // Skin Tone
                _buildTextField(
                  controller: _skinToneController,
                  label: 'Skin Tone & Texture',
                  hint: 'e.g., Warm olive skin, smooth texture',
                ),
                const SizedBox(height: 16),
              ],

              // Common fields for all objects
              _buildTextField(
                controller: _locationController,
                label: 'Location',
                hint: 'e.g., center, foreground, behind the woman',
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _sizeController,
                label: 'Size',
                hint: 'e.g., small, medium, large, fills frame',
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _orientationController,
                label: 'Orientation',
                hint: 'e.g., facing camera, angled left, horizontal',
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _colorController,
                label: 'Shape & Color',
                hint: 'e.g., Round, red with gold trim',
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _textureController,
                label: 'Texture',
                hint: 'e.g., Smooth, metallic',
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _appearanceController,
                label: 'Appearance Details',
                hint: 'Additional visual details...',
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.index != null)
          TextButton(
            onPressed: () {
              // Delete object
              final currentPrompt = ref
                  .read(directorStateProvider)
                  .structuredPrompt;
              if (currentPrompt != null && currentPrompt.objects != null) {
                final updatedObjects = List<PromptObject>.from(
                  currentPrompt.objects!,
                );
                updatedObjects.removeAt(widget.index!);
                final newPrompt = currentPrompt.copyWith(
                  objects: updatedObjects,
                );
                ref
                    .read(directorStateProvider.notifier)
                    .updateStructuredPrompt(newPrompt);
              }
              Navigator.pop(context);
            },
            child: Text('Delete', style: TextStyle(color: Colors.red[300])),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _save,
          child: Text(
            widget.index != null ? 'Save' : 'Add',
            style: const TextStyle(color: Colors.cyanAccent),
          ),
        ),
      ],
    );
  }

  String _templateName(ObjectTemplate template) {
    switch (template) {
      case ObjectTemplate.person:
        return 'Person';
      case ObjectTemplate.animal:
        return 'Animal';
      case ObjectTemplate.vehicle:
        return 'Vehicle';
      case ObjectTemplate.building:
        return 'Building';
      case ObjectTemplate.nature:
        return 'Nature';
      case ObjectTemplate.product:
        return 'Product';
      case ObjectTemplate.abstract:
        return 'Abstract';
      case ObjectTemplate.custom:
        return 'Custom';
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
          maxLines: maxLines,
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String?>(
              value: value,
              hint: Text(
                'Select...',
                style: GoogleFonts.inter(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 13,
                ),
              ),
              dropdownColor: Colors.grey[900],
              style: GoogleFonts.inter(color: Colors.white, fontSize: 13),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.white54),
              isDense: true,
              isExpanded: true,
              items: options.map((option) {
                return DropdownMenuItem(value: option, child: Text(option));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
