import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_texts.dart';
import 'package:flutter/material.dart';

/// What is known of a person: its birth, its description, what it likes and does not like.
class PeopleKnowledgeCard extends StatelessWidget {
  const PeopleKnowledgeCard({
    super.key,
    required this.people,
    required this.today,
    required this.onEdit,
  });

  final People people;
  final DateTime today;
  final VoidCallback onEdit;

  bool get _hasTastes =>
      people.interests.isNotEmpty || people.dislikes.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final birthText = writeBirth(people, today: today);
    final description = people.description;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.person_outline,
          title: 'À savoir',
          action: TextButton.icon(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: const Text('Compléter'),
          ),
        ),
        CardContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _KnowledgeLine(
                icon: Icons.cake_outlined,
                text: birthText ?? 'Date de naissance inconnue',
              ),
              if (description != null)
                _KnowledgeLine(icon: Icons.notes, text: description),
              if (people.interests.isNotEmpty)
                _Tastes(
                  icon: Icons.favorite_outline,
                  title: 'Aime',
                  tastes: people.interests,
                ),
              if (people.dislikes.isNotEmpty)
                _Tastes(
                  icon: Icons.block,
                  title: 'N\'aime pas',
                  tastes: people.dislikes,
                ),
              if (!_hasTastes)
                const _KnowledgeLine(
                  icon: Icons.favorite_outline,
                  text: 'Ses goûts ne sont pas encore notés.',
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// One information on the person, with its icon.
class _KnowledgeLine extends StatelessWidget {
  const _KnowledgeLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
        ],
      ),
    );
  }
}

/// What the person likes, or does not like.
class _Tastes extends StatelessWidget {
  const _Tastes({
    required this.icon,
    required this.title,
    required this.tastes,
  });

  final IconData icon;
  final String title;
  final List<String> tastes;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _KnowledgeLine(icon: icon, text: title),
          Padding(
            padding: const EdgeInsets.only(left: 32),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [for (final taste in tastes) Chip(label: Text(taste))],
            ),
          ),
        ],
      ),
    );
  }
}
