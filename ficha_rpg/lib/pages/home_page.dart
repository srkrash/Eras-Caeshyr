import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/sheet_controller.dart';
import 'tabs/attributes_tab.dart';
import 'tabs/combat_tab.dart';
import 'tabs/equipment_tab.dart';
import 'tabs/abilities_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const AttributesTab(),
    const CombatTab(),
    const EquipmentTab(),
    const AbilitiesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SheetController>();

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A110B), // fallback
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors
                .black54, // Escurece levemente a imagem para as letras não sumirem
            BlendMode.darken,
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent, // Permite ver o fundo
        appBar: AppBar(
          title: const Text('Ficha de Personagem - Eras de Caeshyr'),
          actions: [
            IconButton(
              icon: const Icon(Icons.file_download),
              tooltip: 'Importar JSON',
              onPressed: () => controller.importJson(),
            ),
            IconButton(
              icon: const Icon(Icons.file_upload),
              tooltip: 'Exportar JSON',
              onPressed: () => controller.exportJson(),
            ),
          ],
        ),
        body: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _tabs[_currentIndex],
          ),
        ),
        bottomNavigationBar: Container(
          color: const Color(0xEE120B07), // Fundo translúcido preservado
          child: SafeArea(
            child: Center(
              heightFactor:
                  1.0, // Impede que o Center estique verticalmente mais do que o necessário
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 500,
                ), // Mantém no centro num bloco de 500px máx
                child: BottomNavigationBar(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  currentIndex: _currentIndex,
                  onTap: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  selectedItemColor: Theme.of(context).colorScheme.primary,
                  unselectedItemColor: Colors.grey,
                  type: BottomNavigationBarType.fixed,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Atributos',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.shield),
                      label: 'Combate',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.backpack),
                      label: 'Equipamentos',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.book),
                      label: 'Habilidades',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
