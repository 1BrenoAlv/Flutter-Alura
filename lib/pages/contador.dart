import 'package:flutter/material.dart';

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;

  void incrementaValor() {
    setState(() {
      contador++;
    });
  }

  void zerarContador() {
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador - Stateful')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Você Clicou! $contador vezes!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: incrementaValor,
                  child: Text('Clique Aqui!'),
                ),
                Visibility(  // ele esconde um widget
                  visible: contador > 0, // quando for true ele mostra e cria o widget 
                  child: ElevatedButton(
                    onPressed: zerarContador,
                    child: Text('Zerar Contador'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
