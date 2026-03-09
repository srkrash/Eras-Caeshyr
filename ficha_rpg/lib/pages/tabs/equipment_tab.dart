import 'package:flutter/material.dart';
import '../../widgets/sheet_text_field.dart';

class EquipmentTab extends StatelessWidget {
  const EquipmentTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildEquipmentSection('CORPO', 'eqp_corpo', [
          _EquipmentCategory('Proteções', 3),
          _EquipmentCategory('Armamentos', 5),
          _EquipmentCategory('Itens', 15),
        ], hasTotal: true),
        const SizedBox(height: 16),
        _buildEquipmentSection('VEÍCULO', 'eqp_veiculo', [
          _EquipmentCategory('Itens', 15),
        ], hasTotal: true),
        const SizedBox(height: 16),
        _buildEquipmentSection('ESCONDERIJO', 'eqp_esconderijo', [
          _EquipmentCategory('Itens', 10),
        ], hasTotal: false),
      ],
    );
  }

  Widget _buildEquipmentSection(
    String title,
    String prefix,
    List<_EquipmentCategory> categories, {
    required bool hasTotal,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Item',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Text(
                    'valor',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'qtd',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'cond',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'peso',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'peso T',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const Divider(),
            for (var category in categories) ...[
              if (category.name != 'Itens')
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    category.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),
              for (int i = 0; i < category.count; i++)
                _buildEquipmentRow(
                  '${prefix}_${category.name.toLowerCase()}_$i',
                ),
              const SizedBox(height: 8),
            ],
            if (hasTotal) ...[
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'TOTAL: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 80,
                    child: SheetTextField(
                      fieldKey: '${prefix}_total_peso',
                      label: 'Peso T',
                      isNumeric: true,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEquipmentRow(String keyPrefix) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: SheetTextField(fieldKey: '${keyPrefix}_nome', label: ''),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(
              fieldKey: '${keyPrefix}_valor',
              label: '',
              isNumeric: true,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(
              fieldKey: '${keyPrefix}_qtd',
              label: '',
              isNumeric: true,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(fieldKey: '${keyPrefix}_cond', label: ''),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(
              fieldKey: '${keyPrefix}_peso',
              label: '',
              isNumeric: true,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(
              fieldKey: '${keyPrefix}_pesotot',
              label: '',
              isNumeric: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _EquipmentCategory {
  final String name;
  final int count;
  _EquipmentCategory(this.name, this.count);
}
