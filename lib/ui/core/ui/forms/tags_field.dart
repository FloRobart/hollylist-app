import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:flutter/material.dart';

/// Field of a list of short texts, such as what a person likes. A text is added with the button,
/// the key "Enter" or a comma, and removed with its cross.
class TagsField extends StatefulWidget {
  const TagsField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.tags,
    required this.onChanged,
  });

  final String label;
  final String hint;
  final IconData icon;
  final List<String> tags;
  final ValueChanged<List<String>> onChanged;

  @override
  State<TagsField> createState() => _TagsFieldState();
}

class _TagsFieldState extends State<TagsField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    /* A text typed but not added must not be lost when the user goes to the next field */
    _focusNode.addListener(_addTypedTagsOnLeave);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _addTypedTagsOnLeave() {
    if (!_focusNode.hasFocus) _addTypedTags();
  }

  /// Adds what is typed, possibly several texts separated by commas.
  void _addTypedTags() {
    final newTags = _controller.text
        .split(',')
        .map((tag) => capitalize(tag.trim()))
        .where((tag) => tag.isNotEmpty)
        .toList();
    _controller.clear();
    if (newTags.isEmpty) return;

    final tags = {...widget.tags, ...newTags}.take(Constantes.maxTastes);
    widget.onChanged(tags.toList());
  }

  void _addTagsOnComma(String text) {
    if (text.contains(',')) _addTypedTags();
  }

  void _removeTag(String removedTag) {
    widget.onChanged(widget.tags.where((tag) => tag != removedTag).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          maxLength: Constantes.maxTasteLength,
          onChanged: _addTagsOnComma,
          onSubmitted: (_) {
            _addTypedTags();
            _focusNode.requestFocus();
          },
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            counterText: '',
            prefixIcon: Icon(widget.icon),
            suffixIcon: IconButton(
              onPressed: _addTypedTags,
              tooltip: 'Ajouter',
              icon: const Icon(Icons.add),
            ),
          ),
        ),
        if (widget.tags.isNotEmpty) const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final tag in widget.tags)
              InputChip(
                label: Text(tag),
                onDeleted: () => _removeTag(tag),
                deleteButtonTooltipMessage: 'Retirer ${quote(tag)}',
              ),
          ],
        ),
      ],
    );
  }
}
