import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/experience.dart';

void main() {
  test('fromJson memetakan snake_case dan menangani thumbnail null', () {
    final experience = Experience.fromJson({
      'id': '6f0f3b8e-3f0a-4a53-9a43-3b3a1f0c0003',
      'title': 'Research Assistant',
      'description': 'Membantu penelitian.',
      'category': 'research',
      'category_label': 'Research',
      'thumbnail': null,
      'started_at': '2026-03-05T10:30:00Z',
      'ended_at': '2026-06-05T10:30:00Z',
      'star_count': 3,
    });

    expect(experience.categoryLabel, 'Research');
    expect(experience.thumbnail, isEmpty);
    expect(experience.startedAt, DateTime.utc(2026, 3, 5, 10, 30));
    expect(experience.isOngoing, isFalse);
    expect(experience.starCount, 3);
  });

  test('toJson tidak menyertakan field yang ditetapkan server', () {
    const experience = Experience(
      id: 'abc',
      title: 'Freelance Designer',
      description: 'Mendesain antarmuka.',
      category: 'freelance',
      categoryLabel: 'Freelance',
      starCount: 9,
    );

    expect(experience.toJson(), {
      'title': 'Freelance Designer',
      'description': 'Mendesain antarmuka.',
      'category': 'freelance',
      'thumbnail': '',
    });
  });
}
