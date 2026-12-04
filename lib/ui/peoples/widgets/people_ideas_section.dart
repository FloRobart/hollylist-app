import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_tile.dart';
import 'package:flutter/material.dart';

/// The ideas for a person, and a field that notes a new one at once, before it is forgotten.
class PeopleIdeasSection extends StatelessWidget {
  const PeopleIdeasSection({
    super.key,
    required this.people,
    required this.userData,
    required this.giftAction,
  });

  final People people;
  final UserData userData;
  final GiftAction giftAction;

  @override
  Widget build(BuildContext context) {
    final ideas = userData.giftsOf(people.id, GiftStage.idea);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(
            icon: Icons.lightbulb_outline,
            title: ideas.isEmpty ? 'Idées' : 'Idées (${ideas.length})',
          ),
          _NewIdeaField(
            hint: 'Noter une idée pour ${people.firstName}',
            onSubmitted: (name) =>
                giftAction.addIdea(capitalize(name), peopleId: people.id),
          ),
          if (ideas.isNotEmpty) ...[
            const SizedBox(height: 12),
            CardList(
              children: [
                for (final idea in ideas)
                  GiftTile(
                    gift: idea,
                    userData: userData,
                    onTap: () => giftAction.openDetails(idea),
                    onPurchased: () => giftAction.markAsPurchased(idea, true),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Field that notes an idea with the key "Enter" or its button, then waits for the next one.
class _NewIdeaField extends StatefulWidget {
  const _NewIdeaField({required this.hint, required this.onSubmitted});

  final String hint;
  final ValueChanged<String> onSubmitted;

  @override
  State<_NewIdeaField> createState() => _NewIdeaFieldState();
}

class _NewIdeaFieldState extends State<_NewIdeaField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    _controller.clear();
    _focusNode.requestFocus();
    widget.onSubmitted(name);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.done,
      maxLength: Constantes.maxGiftNameLength,
      onSubmitted: (_) => _submit(),
      decoration: InputDecoration(
        hintText: widget.hint,
        counterText: '',
        suffixIcon: IconButton(
          onPressed: _submit,
          tooltip: 'Noter cette idée',
          icon: const Icon(Icons.add),
        ),
      ),
    );
  }
}
