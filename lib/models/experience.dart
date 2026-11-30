import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

String? _idFromJson(Object? value) => value?.toString();

/// Pilihan kategori yang diterima server (`Experience.EXPERIENCE_CHOICES`).
/// Key = nilai yang dikirim ke API, value = label yang ditampilkan di form.
const Map<String, String> experienceCategories = {
  'internship': 'Magang',
  'research': 'Penelitian',
  'volunteer': 'Relawan',
  'part-time': 'Paruh Waktu',
  'full-time': 'Penuh Waktu',
  'freelance': 'Freelance',
};

/// Satu entri pengalaman dari `/api/v1/experiences/`.
///
/// Field yang ditetapkan server (`id`, `category_label`, `started_at`,
/// `ended_at`, `star_count`) tidak ikut dikirim saat POST.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.description,
    this.category = 'full-time',
    this.thumbnail = '',
    this.id,
    this.categoryLabel = '',
    this.startedAt,
    this.endedAt,
    this.starCount = 0,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false, fromJson: _idFromJson)
  final String? id;
  final String title;
  final String description;
  @JsonKey(defaultValue: 'full-time')
  final String category;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryLabel;

  /// Di server kolom ini `blank=True, null=True`, jadi bisa `null`.
  @JsonKey(defaultValue: '')
  final String thumbnail;
  @JsonKey(includeToJson: false)
  final DateTime? startedAt;
  @JsonKey(includeToJson: false)
  final DateTime? endedAt;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  bool get isOngoing => endedAt == null;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
