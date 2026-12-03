class LocationModel {
  final String id;
  final String nameEn;
  final String nameNe;

  const LocationModel({
    required this.id,
    required this.nameEn,
    required this.nameNe,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] as String,
      nameEn: json['name_en'] as String,
      nameNe: json['name_ne'] as String,
    );
  }

  String localizedName(String languageCode) {
    return languageCode == 'ne' ? nameNe : nameEn;
  }
}
