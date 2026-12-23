import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer05/screens/pantallaInicio.dart';
import 'package:actauto1_05_ejer05/screens/pantallaResultado.dart';


void main() {
  runApp(const Ejercicio5());
}

class Ejercicio5 extends StatelessWidget {
  const Ejercicio5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => PantallaInicio(),
        '/resultados': (context) => PantallaResultados(),
      },
    );
  }
}