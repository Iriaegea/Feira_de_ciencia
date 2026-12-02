import 'package:material_ui/material_ui.dart';

void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Mi aplicación", home: PaginaPrincipal());
  }
}



class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
      titulo: "Feira de ciencia",
      contido: Center(
        child: Text("Dámosche a benvida á Feira de ciencia!")
        ),
        );
  }
}



class MiScaffold extends StatelessWidget {
  final String titulo;
  final Widget contido;
  const new({super.key, required this.titulo, required this.contido});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        centerTitle: true,
        leading: IconButton(onPressed: onPressed, icon: icon),
        actions: [
          IconButton(onPressed: onPressed, icon: icon),
          IconButton(onPressed: onPressed, icon: icon),

        ],
        ),
      body: contido,
    );
  }
}