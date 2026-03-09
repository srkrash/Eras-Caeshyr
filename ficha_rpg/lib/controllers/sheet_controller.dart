import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:file_picker/file_picker.dart';
import 'package:file_saver/file_saver.dart';
import '../models/character.dart';
import '../services/storage_service.dart';

class SheetController extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  Character _character = Character();
  bool _isLoading = true;

  Character get character => _character;
  bool get isLoading => _isLoading;

  SheetController() {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final savedChar = await _storageService.loadCharacter();
    if (savedChar != null) {
      _character = savedChar;
    }
    _isLoading = false;
    notifyListeners();
  }

  dynamic getField(String key, {dynamic defaultValue = ''}) {
    return _character.data[key] ?? defaultValue;
  }

  void updateField(String key, dynamic value) {
    if (_character.data[key] != value) {
      _character.data[key] = value;
      _calculateDerivedStats(key, value);
      notifyListeners();
      _saveData(); // Save instantly (can be debounced later if slow)
    }
  }

  void _calculateDerivedStats(String key, dynamic value) {
    // Calcula automaticamente os modificadores dos atributos
    if (key.endsWith('_base')) {
      final String prefix = key.substring(0, key.length - 5);
      final validPrefixes = ['for', 'des', 'con', 'int', 'sab', 'det', 'soc'];

      if (validPrefixes.contains(prefix)) {
        try {
          // Extrai o valor do texto digitado
          int baseValue = int.tryParse(value.toString()) ?? 10;

          // D20 style modifier logic: (valor - 10) / 2 Rounded Down
          int mod = ((baseValue - 10) / 2).floor();

          // Atualiza silenciosamente no modelo, sem chamar updateField (evitar loop)
          _character.data['${prefix}_mod'] = mod.toString();

          // Atualiza as perícias vinculadas a este atributo
          _recalculateSkillsForPrefix(prefix);
        } catch (e) {
          debugPrint('Error calculating mod for $key');
        }
      }
    }

    // Calcula habilidade especifica se um dos seus campos mudar
    if (key.contains('_skill_')) {
      final suffixes = ['_trained', '_grad', '_hab', '_sin', '_pen'];
      for (final suffix in suffixes) {
        if (key.endsWith(suffix)) {
          final skillKey = key.substring(0, key.length - suffix.length);
          _recalculateSingleSkill(skillKey);
          break;
        }
      }
    }

    // Calcula DEF total
    if (key.startsWith('def_t_') || key == 'def_total') {
      try {
        int nat = int.tryParse(getField('def_t_nat').toString()) ?? 11;
        int bmd = int.tryParse(getField('def_t_bmd').toString()) ?? 0;
        int prot = int.tryParse(getField('def_t_prot').toString()) ?? 0;
        int hab1 = int.tryParse(getField('def_t_hab1').toString()) ?? 0;
        int hab2 = int.tryParse(getField('def_t_hab2').toString()) ?? 0;
        int hab3 = int.tryParse(getField('def_t_hab3').toString()) ?? 0;
        int mag = int.tryParse(getField('def_t_mag').toString()) ?? 0;
        int mod = int.tryParse(getField('def_t_mod').toString()) ?? 0;

        int total = nat + bmd + prot + hab1 + hab2 + hab3 + mag + mod;
        _character.data['def_total'] = total.toString();
      } catch (e) {
        debugPrint('Error calculating DEF total: $e');
      }
    }
  }

  void _recalculateSkillsForPrefix(String prefix) {
    final prefixMatch = '${prefix}_skill_';
    final skillKeys = _character.data.keys
        .where((k) => k.startsWith(prefixMatch))
        .map((k) {
          final lastUnderscore = k.lastIndexOf('_');
          if (lastUnderscore > prefixMatch.length) {
            final suffix = k.substring(lastUnderscore);
            if ([
              '_trained',
              '_grad',
              '_hab',
              '_sin',
              '_pen',
              '_val',
            ].contains(suffix)) {
              return k.substring(0, lastUnderscore);
            }
          }
          return null;
        })
        .whereType<String>()
        .toSet();

    for (final skillKey in skillKeys) {
      _recalculateSingleSkill(skillKey);
    }
  }

  void _recalculateSingleSkill(String skillKey) {
    try {
      final prefix = skillKey.split('_').first;

      bool isTrained =
          getField('${skillKey}_trained', defaultValue: false) == true;
      int mod = 0;
      if (isTrained) {
        mod = int.tryParse(getField('${prefix}_mod').toString()) ?? 0;
      }

      int grad = int.tryParse(getField('${skillKey}_grad').toString()) ?? 0;
      int hab = int.tryParse(getField('${skillKey}_hab').toString()) ?? 0;
      int sin = int.tryParse(getField('${skillKey}_sin').toString()) ?? 0;
      int pen = int.tryParse(getField('${skillKey}_pen').toString()) ?? 0;

      int total = mod + grad + hab + sin - pen;

      _character.data['${skillKey}_val'] = total.toString();
    } catch (e) {
      debugPrint('Error calculating skill $skillKey: $e');
    }
  }

  Future<void> _saveData() async {
    await _storageService.saveCharacter(_character);
  }

  Future<void> exportJson() async {
    try {
      final String jsonString = jsonEncode(_character.toJson());
      final Uint8List bytes = Uint8List.fromList(utf8.encode(jsonString));
      String name = _character.data['personagem']?.toString() ?? 'ficha';
      if (name.isEmpty) name = 'ficha';

      await FileSaver.instance.saveFile(
        name: '${name}_rpg.json',
        bytes: bytes,
        mimeType: MimeType.json,
      );
    } catch (e) {
      debugPrint('Erro ao exportar JSON: $e');
    }
  }

  Future<void> importJson() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null) {
        Uint8List? fileBytes;

        if (kIsWeb) {
          fileBytes = result.files.first.bytes;
        } else {
          final path = result.files.single.path;
          if (path != null) {
            fileBytes = await File(path).readAsBytes();
          }
        }

        if (fileBytes != null) {
          final String jsonString = utf8.decode(fileBytes);
          final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
          _character = Character.fromJson(jsonMap);
          notifyListeners();
          await _saveData();
        }
      }
    } catch (e) {
      debugPrint('Erro ao importar JSON: $e');
    }
  }

  Future<void> pickPortrait() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
      );

      if (result != null) {
        Uint8List? fileBytes;
        if (kIsWeb) {
          fileBytes = result.files.first.bytes;
        } else {
          final path = result.files.single.path;
          if (path != null) {
            fileBytes = await File(path).readAsBytes();
          }
        }

        if (fileBytes != null) {
          final base64String = base64Encode(fileBytes);
          updateField('portrait_base64', base64String);
        }
      }
    } catch (e) {
      debugPrint('Erro ao importar imagem: $e');
    }
  }
}
