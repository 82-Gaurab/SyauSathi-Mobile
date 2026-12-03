import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/location_model.dart';

class NepalLocationRepository {
  List<LocationModel> _districts = [];
  List<Map<String, dynamic>> _localLevels = [];

  Future<void> loadData() async {
    final districtJson = await rootBundle.loadString(
      'assets/data/districts.json',
    );

    final localLevelJson = await rootBundle.loadString(
      'assets/data/local_levels.json',
    );

    final districtsData = jsonDecode(districtJson) as List;
    final localLevelsData = jsonDecode(localLevelJson) as List;

    _districts = districtsData.map((item) {
      final data = Map<String, dynamic>.from(item);

      return LocationModel(
        id: data['code'].toString(),
        nameEn: data['name_en'],
        nameNe: data['name_ne'],
      );
    }).toList();

    _localLevels = localLevelsData
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  List<LocationModel> get districts => _districts;

  List<LocationModel> municipalitiesFor(String? districtCode) {
    if (districtCode == null) return [];

    return _localLevels
        .where(
          (item) =>
              item['district_code'].toString() == districtCode,
        )
        .map((item) {
          final nameEn = item['name_en'].toString();

          return LocationModel(
            // Namespaced ID because the source's local code
            // field is not unique.
            id: '$districtCode:$nameEn',
            nameEn: nameEn,
            nameNe: item['name_ne'].toString(),
          );
        })
        .toList();
  }
}
