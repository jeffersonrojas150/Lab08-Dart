import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  final List<Map<String, String>> myItems = const [
    {'title': 'Comprar leche', 'subtitle': 'Ir al supermercado de la esquina'},
    {'title': 'Estudiar Flutter', 'subtitle': 'Terminar el laboratorio 08'},
    {
      'title': 'Pasear al perro',
      'subtitle': 'Llevarlo al parque por 30 minutos',
    },
    {'title': 'Llamar a mamá', 'subtitle': 'Recordar su cumpleaños'},
    {'title': 'Limpiar la habitación', 'subtitle': 'Quitar el polvo y barrer'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Ítems'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount:
                  myItems.length,
              itemBuilder: (BuildContext context, int index) {
                final item = myItems[index];
                return ListTile(
                  leading: const Icon(
                    Icons.check_box_outline_blank,
                  ),
                  title: Text(item['title']!),
                  subtitle: Text(item['subtitle']!),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                  onTap: () {
                    print('Tocado el ítem: ${item['title']}');
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Regresar al Menú',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
