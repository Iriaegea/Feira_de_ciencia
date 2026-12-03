import 'package:material_ui/material_ui.dart';



// poner texto a los botonos al hacer hover en todas las pantallas
// poner frases alineadas en FichaFeira
// solucionar lo de milistaactions
void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Mi aplicación", home: PaginaPrincipal(), debugShowCheckedModeBanner: false,);
  }
}



class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
      titulo: "Feira de ciencia",
      botonLeading: MiBotonLeading(pagina: FichaFeira()),
      listaActions: MiListaActions(), 
      contido: Center(
        child: Text("Dámosche a benvida á Feira de ciencia!")
        ),
        );
  }
}

class MiBotonLeading extends StatelessWidget {
  final Widget pagina;
  const new({super.key, required this.pagina});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: 
    () => Navigator.push<void>(context, MaterialPageRoute(builder: (context) => pagina))
    , icon:  Icon(Icons.info_outline));
  }
}


class MiListaActions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
          IconButton(onPressed: () => print("hola"), icon: Icon(Icons.event)),
          IconButton(onPressed:() => print("hola"), icon: Icon(Icons.calculate)),],)
          

        ;
  }
}



class MiScaffold extends StatelessWidget {
  final String titulo;
  final Widget contido;
  final List<IconButton> listaActions;
  final Widget? botonLeading;
  const new({super.key, required this.titulo, required this.contido,  this.botonLeading, required this.listaActions});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        centerTitle: true,
        leading: botonLeading,
        actions: listaActions,
        ),
      body: contido,
    );
  }
}




class FichaFeira extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
      titulo: "Información", 
      contido: Row(
        children: [
          Icon(Icons.science),
          SizedBox(width: 5,),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Feira da ciencia"), 
              SizedBox(height: 3,),
              Text("Lugar: pavillón municipal"),
              Text("Horario de 10:00 a 14:00")
            ],
          )
        ],
      ), 
      listaActions: [
          IconButton(onPressed: () => print("hola"), icon: Icon(Icons.event)),
          IconButton(onPressed:() => print("hola"), icon: Icon(Icons.calculate)),
        ]);
  }
}