import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingilizce_calisma_kartlari/models/word.dart';
import 'package:ingilizce_calisma_kartlari/widgets/word_illustration.dart';

void main() {
  const directory = 'assets/images/words/';

  testWidgets(
    'illustrated entries cover all six levels and use bundled assets',
    (tester) async {
      final manifest = (await tester.runAsync(
        () => AssetManifest.loadFromAssetBundle(rootBundle),
      ))!;
      final paths = manifest
          .listAssets()
          .where((path) => path.startsWith(directory))
          .toSet();
      final source = (await tester.runAsync(
        () => rootBundle.loadString('assets/data/words.json'),
      ))!;
      final data = jsonDecode(source) as List;
      final words = [
        for (final entry in data) Word.fromJson(entry as Map<String, dynamic>),
      ];
      final illustrated = [
        for (final word in words)
          if (paths.contains('$directory${word.id}.webp')) word,
      ];

      expect(illustrated, hasLength(paths.length));
      expect(illustrated.map((word) => word.level).toSet(), {
        'A1',
        'A2',
        'B1',
        'B2',
        'C1',
        'C2',
      });

      for (final word in illustrated) {
        await tester.pumpWidget(
          MaterialApp(home: WordIllustration(word: word)),
        );
        final image = tester.widget<Image>(find.byType(Image));
        expect(
          (image.image as AssetImage).assetName,
          '$directory${word.id}.webp',
        );
      }

      final illustratedWord = illustrated.first;
      final custom = Word.fromJson({
        ...illustratedWord.toJson(),
        'custom': true,
      });
      final unillustrated = words.firstWhere(
        (word) => !paths.contains('$directory${word.id}.webp'),
      );
      for (final word in [custom, unillustrated]) {
        await tester.pumpWidget(
          MaterialApp(home: WordIllustration(word: word)),
        );
        expect(find.byType(Image), findsNothing);
      }
    },
  );
}
