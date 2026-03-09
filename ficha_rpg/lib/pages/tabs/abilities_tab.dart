import 'package:flutter/material.dart';
import '../../widgets/sheet_text_field.dart';
import '../../widgets/sheet_checkbox.dart';

class AbilitiesTab extends StatelessWidget {
  const AbilitiesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildTrackers(),
        const SizedBox(height: 16),
        _buildAbilitiesList(),
        const SizedBox(height: 16),
        _buildNotes('OBS 1', 'obs1'),
        const SizedBox(height: 8),
        _buildNotes('OBS 2', 'obs2'),
      ],
    );
  }

  Widget _buildTrackers() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 90,
                  ), // Offset para o texto ("Inerentes", etc)
                  ...List.generate(
                    21,
                    (i) => SizedBox(
                      width: 32,
                      child: Center(
                        child: CircleAvatar(
                          radius: 12,
                          child: Text(
                            '${i + 1}',
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildTrackerRow('Inerentes', 'inerentes'),
              _buildTrackerRow('Raciais', 'raciais'),
              _buildTrackerRow('Gerais', 'gerais'),
              _buildTrackerRow('Sobrenaturais', 'sobrenaturais'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrackerRow(String title, String prefix) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(title, style: const TextStyle(fontSize: 12)),
          ),
          ...List.generate(
            21,
            (i) => SizedBox(
              width: 32,
              child: Center(child: SheetCheckbox(fieldKey: 'trk_${prefix}_$i')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAbilitiesList() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: const [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Habilidades',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Descrição',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Divider(),
            ...List.generate(
              15,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SheetTextField(fieldKey: 'hab_nome_$i', label: ''),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: SheetTextField(fieldKey: 'hab_desc_$i', label: ''),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotes(String title, String prefix) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SheetTextField(fieldKey: prefix, label: '', maxLines: 5),
          ],
        ),
      ),
    );
  }
}
