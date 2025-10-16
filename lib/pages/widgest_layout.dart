import 'package:flutter/material.dart';
import 'package:my_app/widgets/titulo_secao.dart';

class WidgestLayout extends StatelessWidget {
  const WidgestLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wigets Layout')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TituloSecao(titulo: 'Padding'),
          Container(
            color: Colors.amber,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Texto em padding interno de 20px'),
            ),
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Align(Center)'),
          Container(
            height: 80,
            color: Colors.amber,
            child: Align(
              alignment: Alignment.center,
              child: Text('Alinhamento de Texto'),
            ),
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Align(Left)'),
          Container(
            height: 80,
            color: Colors.amber,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Alinhamento de Texto(Center)'),
            ),
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'SizeBox'),
          Column(
            children: [
              Text('Texto Acima'),
              SizedBox(height: 50),
              Text('Texto abaixo'),
            ],
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Expanded & Flixible (Column)'),
          Container(
            height: 200,
            color: Colors.amberAccent,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.red,
                    child: Center(child: Text('Expanded')),
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: Container(
                    color: Colors.green,
                    child: Center(child: Text('Flexible(flex 2)')),
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Colors.grey, thickness: 2, indent: 20, endIndent: 20),
          TituloSecao(titulo: 'Expanded e Flexible (Row)'),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  color: Colors.red,
                  child: Center(child: Text('Expandad')),
                ),
              ),
              Flexible(
                flex: 2,
                // flex: 1,
                child: Container(
                  height: 50,
                  color: Colors.green,
                  child: Center(child: Text('Flexible(flex 2)')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
