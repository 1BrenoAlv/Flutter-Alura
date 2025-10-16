import 'package:flutter/material.dart';

class ClicloStateful extends StatefulWidget {
  final Color cor;
  const ClicloStateful({super.key, required this.cor});

  @override
  State<ClicloStateful> createState() => _ClicloStatefulState();
}

class _ClicloStatefulState extends State<ClicloStateful> {
  @override
  void initState() {
    super.initState();
    print('InitState: Widget foi inserido na árvore!');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print(
      'didChangeDependencies: Widget recebeu dependências / mudanças na árvore!',
    );
  }

  @override
  void didUpdateWidget(ClicloStateful oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget: Propriedades mudaram');
  }

  @override
  void dispose() {
    super.dispose();
    print('dispose: Widget removido da árvore');
  }

  @override
  Widget build(BuildContext context) {
    print('build: Widget construído / reconstruído');
    return Container(height: 200, width: 200, color: widget.cor,
    child: Center(
      child: Text('Cor Atual', style: TextStyle(color: Colors.white,),),
    ),
    );
  }
}
