import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String savedBrandsKey = "saved_brands";

  Future<void> saveBrand(Map<String, dynamic> brand) async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(savedBrandsKey) ?? [];

    final newBrand = {
      ...brand,
      'savedAt': DateTime.now().toIso8601String(),
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
    };

    savedData.add(jsonEncode(newBrand));
    await prefs.setStringList(savedBrandsKey, savedData);
  }

  Future<List<Map<String, dynamic>>> getSavedBrands() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(savedBrandsKey) ?? [];
    return savedData
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList();
  }

  Future<void> removeBrand(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(savedBrandsKey) ?? [];

    savedData.removeWhere((item) {
      final data = jsonDecode(item);
      return data['url'] == url;
    });

    await prefs.setStringList(savedBrandsKey, savedData);
  }

  Future<bool> isUrlSaved(String url) async {
    final savedBrands = await getSavedBrands();
    return savedBrands.any((brand) => brand['url'] == url);
  }

  Future<bool> hasSavedLinks(String brandTitle) async {
    final savedBrands = await getSavedBrands();
    return savedBrands.any((brand) => brand['title'] == brandTitle);
  }

  Future<Map<String, String?>> getBrandUrls(String brandTitle) async {
    final savedBrands = await getSavedBrands();
    final brand = savedBrands.firstWhere(
      (brand) => brand['title'] == brandTitle,
      orElse: () => <String, dynamic>{},
    );

    return {'websiteUrl': brand['url'], 'instagramUrl': brand['instagramUrl']};
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(savedBrandsKey);
  }
}
