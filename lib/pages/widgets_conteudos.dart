import 'package:flutter/material.dart';
import '../widgets/titulo_secao.dart';

class WidgetsConteudos extends StatelessWidget {
  const WidgetsConteudos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Widgets de conteúdos')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TituloSecao(titulo: 'Texto'), // COMPONENTE
          Text(
            'Texto Estilizado',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text('Texte com Estilo Padrão'),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ), // divide a tela
          TituloSecao(titulo: 'Imagem'),
          Image.network('https://picsum.photos/id/237/200/300', height: 240),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Icone'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.favorite, color: Colors.red, size: 32),
              Icon(Icons.star, color: Colors.amber, size: 32),
              Icon(Icons.settings, color: Colors.blue, size: 32),
            ],
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Elevated Button'),
          ElevatedButton(onPressed: () {}, child: Text('Clique Aqui')),
        ],
      ),
    );
  }
}
