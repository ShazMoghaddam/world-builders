import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:world_builders/data/models/question.dart';

/// Checks every question file in assets/questions loads and makes sense:
/// each question parses, has at least two choices, points at a real
/// answer, gives 1 to 3 bricks, belongs to its file's zone, and has a
/// unique id.
void main() {
  final files = Directory('assets/questions')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'))
      .toList();

  test('question files exist', () {
    expect(files, isNotEmpty);
  });

  final seenIds = <String>{};

  for (final file in files) {
    final zone = file.uri.pathSegments.last.replaceAll('.json', '');

    test('$zone questions are valid', () {
      final raw = jsonDecode(file.readAsStringSync()) as List<dynamic>;
      expect(raw, isNotEmpty);

      for (final item in raw) {
        final q = Question.fromJson(item as Map<String, dynamic>);
        expect(q.zone, zone, reason: '${q.id} is in the wrong file');
        expect(q.choices.length, greaterThanOrEqualTo(2), reason: q.id);
        expect(q.answer, inInclusiveRange(0, q.choices.length - 1), reason: q.id);
        expect(q.bricksReward, inInclusiveRange(1, 3), reason: q.id);
        expect(seenIds.add(q.id), isTrue, reason: 'duplicate id ${q.id}');
      }
    });
  }
}
