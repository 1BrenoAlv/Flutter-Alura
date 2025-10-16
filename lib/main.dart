import 'package:flutter/material.dart';
import 'package:my_app/pages/ciclo_stateful_parent.dart';
import 'package:my_app/pages/contador.dart';
import 'package:my_app/pages/widgest_layout.dart';
import 'package:my_app/pages/widgets_conteudos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ListContent(),
    );
  }
}

class ListContent extends StatelessWidget {
  final List<CatalogoItem> secoes = [
    CatalogoItem(
      titulo: 'Widgets de Conteúdos',
      icone: Icons.text_fields,
      descricao: 'Exemplos de widgets básicos como Text,Image,Icons....',
      destino: WidgetsConteudos(),
    ),

    CatalogoItem(
      titulo: 'Widgets de Layouts',
      icone: Icons.view_agenda,
      descricao:
          'Exemplos/demonstrações de padding,column,flexible,expanded....',
      destino: WidgestLayout(),
    ),

    CatalogoItem(
      titulo: 'Ciclo de Vida - StateFull',
      icone: Icons.sync,
      descricao: 'Entendendo o ciclo de vida de um StatefulWidget',
      destino: CicloStatefulParent(),
    ),

    CatalogoItem(
      titulo: 'Contador - SetState',
      icone: Icons.refresh,
      descricao:
          'Exemplo contador utilizando SetState e gerenciamento de estado!',
      destino: Contador(),
    ),
  ];
  ListContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Catálogos de Widgets')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(20),
        crossAxisSpacing: 16,
        childAspectRatio: 0.9,
        children: secoes
            .map(
              (item) => GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.destino),
                ),
                child: Card(
                  elevation: 5,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Icon(item.icone, size: 48, color: Colors.blue),
                        Text(
                          item.titulo,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 2,
                        ),
                        Text(
                          item.descricao,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: const Color.fromARGB(255, 95, 95, 95),
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class CatalogoItem {
  final String titulo;
  final IconData icone;
  final String descricao;
  final Widget destino;

  CatalogoItem({
    required this.titulo,
    required this.icone,
    required this.descricao,
    required this.destino,
  });
}
