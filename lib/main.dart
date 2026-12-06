import 'package:material_ui/material_ui.dart';

final miEsquema= ColorScheme.fromSeed(seedColor: Colors.blue);


final tema = ThemeData(
  colorScheme: miEsquema ,
  appBarTheme: AppBarTheme(
    backgroundColor: miEsquema.primary,
    foregroundColor: miEsquema.onPrimary, // pone un color q contraste con el de debajo
  )


);



void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: tema, title: "Mi aplicación", home: PaginaPrincipal(), debugShowCheckedModeBanner: false,);
  }
}



class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
      titulo: "Feira de ciencia",
      botonLeading: MiBotonLeading(pagina: FichaFeira()),
      listaActions: [
      IconButton(onPressed: () => Navigator.push<void>(context, MaterialPageRoute(builder: (context) => PaginaEventos())), icon: Icon(Icons.event)),
      IconButton(onPressed:() => Navigator.push<void>(context, MaterialPageRoute(builder: (context) => Contadores())), icon: Icon(Icons.calculate))
      ], 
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
    return IconButton( onPressed: 
    () => Navigator.push<void>(context, MaterialPageRoute(builder: (context) => pagina))
    , icon:  Icon(Icons.info_outline));
  }
}




class MiScaffold extends StatelessWidget {
  final String titulo;
  final Widget contido;
  final List<IconButton>? listaActions;
  final Widget? botonLeading;
  const new({super.key, required this.titulo, required this.contido,  this.botonLeading,  this.listaActions});
  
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



//el botonleading no lo pongo pq ya lo hace automáticamente
class FichaFeira extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
      titulo: "Información", 
      contido: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.science),
          SizedBox(width: 5,),
          Column(
           crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Feira da ciencia", style: TextStyle(fontWeight: FontWeight.bold),), 
              SizedBox(height: 3,),
              Text("Lugar: pavillón municipal"),
              Text("Horario de 10:00 a 14:00")
            ],
          )
        ],
      ), 
      );
  }
}


class PaginaEventos extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final actividades = ["Robots en movemento", "Química das cores", "Unha ollada ao Sol", "Enerxía do vento"];
    final horas = ["10:00", "11:00", "12:00", "13:00"];
    
    return MiScaffold(titulo:"Obradoiros",
    contido:
    ListView.builder(
      itemCount: actividades.length,
      itemBuilder: (context, indice){
        return ListTile(
            title: Text(actividades[indice]),
            subtitle: Text(horas[indice]),
        );
      } ) 
    );
  }
}




class Contadores extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffold(
    titulo: "Contadores", 
    contido: 
    Center(
      child: SingleChildScrollView(
        child: Column(children: [
          MiContador(
          cantidad: 1,
          colorFondo: Colors.green,
          colorTexto: Colors.black,
          ancho: 200,
          alto: 100,
          textoBoton: "Sumar 1 visita",
          valorInicial: 0,
          ),
          SizedBox(height: 10,),
          MiContador(
          cantidad: 2,
          colorFondo: Colors.blue,
          colorTexto: Colors.black,
          ancho: 220,
          alto: 110,
          textoBoton: "Sumar 2 visitas",
          valorInicial: 4),
          SizedBox(height: 10,),
          MiContador(
          cantidad: 5,
          colorFondo: Colors.pinkAccent,
          colorTexto: Colors.black,
          ancho: 240,
          alto: 120,
          textoBoton: "Sumar 5 visitas",
          valorInicial: 10)
        ],),
      ),
    )
    );
  }
}


class MiContador extends StatefulWidget {
  final int cantidad;
  final Color colorFondo;
  final Color colorTexto;
  final double ancho;
  final double alto;
  final String textoBoton;
  final int valorInicial;
 

  const new({super.key, required this.cantidad, required this.colorFondo, required this.colorTexto, required this.ancho, required this.alto, required this.textoBoton, required this.valorInicial});

  @override
  State<MiContador> createState() => _MiContadorState();
}

class _MiContadorState extends State<MiContador> {
  int _contador = 0;
  // falta poner el valor inicial


  void sumar(){
    setState(() {
      
      _contador += widget.cantidad;
      
      
    });
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.ancho,
      height: widget.alto,
      color: widget.colorFondo,
      
      child: Column(
        children: [
          Text("$_contador"),
          ElevatedButton(
            onPressed: sumar, 
            child: Text(widget.textoBoton),
            style:
            ElevatedButton.styleFrom(
              foregroundColor: widget.colorTexto,

              
            )
            )
        ],
      ),

    );
  }
}

