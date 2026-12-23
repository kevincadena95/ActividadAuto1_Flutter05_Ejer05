import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer05/estudiante.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String texto = "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estadísticas de Curso"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Ingrese los datos de los estudiantes:"),
              const SizedBox(height: 10),
              const Text("Formato: Nombre;Nota1;Nota2;Nota3"),
              const SizedBox(height: 10),

              Form(
                key: formKey,
                child: TextFormField(
                  minLines: 8,
                  maxLines: 12,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Ana;8;9;7\nLuis;6;5;8",
                  ),
                  onSaved: (valor) {
                    texto = valor ?? "";
                  },
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  formKey.currentState!.save();

                  final estudiantes = procesarTexto(texto, context);

                  if (estudiantes == null) return;

                  Navigator.pushNamed(
                    context,
                    '/resultados',
                    arguments: estudiantes,
                  );
                },
                child: const Text("Procesar notas"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Estudiante>? procesarTexto(String texto, BuildContext context) {
    List<Estudiante> estudiantes = [];
    List<String> lineas = texto.split('\n');

    for (int i = 0; i < lineas.length; i++) {
      if (lineas[i].trim().isEmpty) continue;

      List<String> partes = lineas[i].trim().split(';');

      if (partes.length != 4 || partes[0].trim().isEmpty) {
        mostrarError(context, "Error en la línea ${i + 1}: formato incorrecto.");
        return null;
      }

      List<double> notas = [];

      for (int j = 1; j < 4; j++) {
        double? nota = double.tryParse(partes[j].trim());

        if (nota == null || !nota.isFinite || nota < 0 || nota > 10) {
          mostrarError(context, "Error en la línea ${i + 1}: notas inválidas.");
          return null;
        }

        notas.add(nota);
      }

      double promedio = notas.reduce((a, b) => a + b) / 3;

      String estado = promedio >= 7
          ? "Aprobado"
          : promedio >= 5
              ? "Supletorio"
              : "Reprobado";

      estudiantes.add(
        Estudiante(
          nombre: partes[0].trim(),
          notas: notas,
          promedio: promedio,
          estado: estado,
        ),
      );
    }

    if (estudiantes.length < 5) {
      mostrarError(context, "Debe ingresar al menos 5 estudiantes.");
      return null;
    }

    return estudiantes;
  }

  void mostrarError(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }
}