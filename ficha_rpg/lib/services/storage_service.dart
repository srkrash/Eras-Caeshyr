import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/character.dart';

class StorageService {
  static const String _key = 'character_sheet_data';

  Future<void> saveCharacter(Character character) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(character.toJson());
    await prefs.setString(_key, jsonString);
  }

  Future<Character?> loadCharacter() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString != null) {
      try {
        final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
        return Character.fromJson(jsonMap);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
