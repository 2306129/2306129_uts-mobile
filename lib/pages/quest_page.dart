import 'package:adventurer_guild/widgets/chip_widget.dart';
import 'package:adventurer_guild/widgets/header_widget.dart';
import 'package:adventurer_guild/widgets/quest_widget.dart';
import 'package:flutter/material.dart';

class QuestPage extends StatelessWidget {
  final String name;
  final int level;
  final String role;
  final String rank;
  final Map<String, Map<String, dynamic>> dataQuest;
  final Function(String) onQuestTaken;

  const QuestPage({
    super.key,
    required this.name,
    required this.level,
    required this.rank,
    required this.role,
    required this.dataQuest,
    required this.onQuestTaken,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(name: name, level: level, role: role, rank: rank),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  const ChipWidget(
                    color: Color(0xFFE53935), // Red
                    icon: Icons.favorite,
                    label: "HP: ",
                    value: 65,
                  ),
                  const ChipWidget(
                    color: Color(0xFF1E88E5), // Blue
                    icon: Icons.shield,
                    label: "Shield: ",
                    value: 100,
                  ),
                  ChipWidget(
                    color: colorScheme.primary, // Gold
                    icon: Icons.water_drop,
                    label: "Damage: ",
                    value: 180,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                "Today's Quest Board",
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: const Color(0xFF0A0A0A), // Even darker background for list
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Column(
                  children: dataQuest.values.map((quest) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: QuestWidget(
                        questData: quest,
                        onTap: () async {
                          final result = await Navigator.pushNamed(
                            context,
                            "/detail",
                            arguments: quest,
                          );
                          if (result == true) {
                            onQuestTaken(quest['id']);
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
