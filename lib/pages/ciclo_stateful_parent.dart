import 'package:flutter/material.dart';
import 'package:my_app/pages/cliclo_stateful.dart';

class CicloStatefulParent extends StatefulWidget {
  const CicloStatefulParent({super.key});

  @override
  State<CicloStatefulParent> createState() => _CicloStatefulParentState();
}

class _CicloStatefulParentState extends State<CicloStatefulParent> {
  Color corAtual = Colors.blue;

  void trocarCor() {
    setState(() {
      corAtual = corAtual == Colors.blue ? Colors.pinkAccent : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ciclo de Vida - StateFulWidget Parent')),
      body: Column(
        children: [
          Align(alignment: AlignmentGeometry.center),
          Text(
            'Simulando os diferentes estágios do ciclo de vida',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ClicloStateful(cor: corAtual),
          SizedBox(height: 20),
          ElevatedButton(onPressed: trocarCor, child: Text('Trocar Cor')),
        ],
      ),
    );
  }
}
