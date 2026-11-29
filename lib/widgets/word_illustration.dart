import 'package:flutter/material.dart';

import '../models/word.dart';

class WordIllustration extends StatelessWidget {
  const WordIllustration({super.key, required this.word});

  final Word word;

  // Dosya adları kelime kimliğine bağlıdır. Aynı yazılan farklı kelimeler
  // ve kullanıcının eklediği kelimeler bu görselleri paylaşmaz.
  static const _illustratedIds = {
    'a1_apple_n',
    'a1_bird_n',
    'a1_book_n',
    'a1_bread_n',
    'a1_bus_n',
    'a1_cat_n',
    'a1_chair_n',
    'a1_cup_n',
    'a1_dog_n',
    'a1_key_n',
    'a1_pen_n',
    'a1_table_n',
    'a1_train_n',
    'a1_tree_n',
    'a1_water_n',
    'a1_window_n',
    'a2_bottle_n',
    'a2_bridge_n',
    'a2_cloud_n',
    'a2_gift_n',
    'a2_island_n',
    'a2_plant_n',
    'a2_suitcase_n',
    'a2_umbrella_n',
    'b1_achievement_n',
    'b1_appointment_n',
    'b1_damage_n',
    'b1_flight_n',
    'b1_goal_n',
    'b1_interview_n',
    'b1_pollution_n',
    'b1_rubbish_n',
    'b2_agreement_n',
    'b2_deadline_n',
    'b2_decline_n',
    'b2_evidence_n',
    'b2_investment_n',
    'b2_majority_n',
    'c1_coincidence_n',
    'c1_dilemma_n',
    'c1_empathy_n',
    'c1_hierarchy_n',
    'c1_nuance_n',
    'c1_scrutiny_n',
    'c2_disparity_n',
    'c2_enigma_n',
    'c2_nostalgia_n',
    'c2_proliferation_n',
  };

  @override
  Widget build(BuildContext context) {
    if (word.isCustom || !_illustratedIds.contains(word.id)) {
      return const SizedBox.shrink();
    }

    return Image.asset(
      'assets/images/words/${word.id}.webp',
      width: 72,
      height: 72,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (frame == null && !wasSynchronouslyLoaded) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsetsDirectional.only(start: 12),
          child: child,
        );
      },
      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
    );
  }
}
