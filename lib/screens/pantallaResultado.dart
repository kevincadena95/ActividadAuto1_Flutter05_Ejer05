import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer05/estudiante.dart';

class PantallaResultados extends StatelessWidget {
  const PantallaResultados({super.key});

  @override
  Widget build(BuildContext context) {
    final estudiantes = ModalRoute.of(context)!.settings.arguments
        as List<Estudiante>;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Resultados del curso"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Listado"),
              Tab(text: "Estadísticas"),
              Tab(text: "Ranking"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            listado(estudiantes),
            estadisticas(estudiantes),
            ranking(estudiantes),
          ],
        ),
      ),
    );
  }

  Widget listado(List<Estudiante> estudiantes) {
    return ListView.separated(
      padding: const EdgeInsets.all(15),
      itemCount: estudiantes.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final estudiante = estudiantes[index];

        return ListTile(
          title: Text(estudiante.nombre),
          subtitle: Text("Promedio: ${estudiante.promedio.toStringAsFixed(2)}"),
          trailing: Text(
            estudiante.estado,
            style: TextStyle(
              color: colorEstado(estudiante.estado),
            ),
          ),
        );
      },
    );
  }

  Widget estadisticas(List<Estudiante> estudiantes) {
    final notas = estudiantes.expand((e) => e.notas).toList();

    double promedio = notas.reduce((a, b) => a + b) / notas.length;
    double maxima = notas.reduce((a, b) => a > b ? a : b);
    double minima = notas.reduce((a, b) => a < b ? a : b);

    int aprobados = estudiantes.where((e) => e.estado == "Aprobado").length;
    double porcentaje = aprobados / estudiantes.length * 100;

    double desviacion = sqrt(
      notas.map((nota) => pow(nota - promedio, 2))
          .reduce((a, b) => a + b) / notas.length,
    );

    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        datoEstadistica("Promedio del curso", promedio.toStringAsFixed(2)),
        datoEstadistica("Nota máxima", maxima.toStringAsFixed(2)),
        datoEstadistica("Nota mínima", minima.toStringAsFixed(2)),
        datoEstadistica("Porcentaje de aprobados", "${porcentaje.toStringAsFixed(2)}%"),
        datoEstadistica("Desviación estándar", desviacion.toStringAsFixed(2)),
      ],
    );
  }

  Widget datoEstadistica(String titulo, String valor) {
    return Column(
      children: [
        ListTile(
          title: Text(titulo),
          trailing: Text(valor),
        ),
        const Divider(),
      ],
    );
  }

  Widget ranking(List<Estudiante> estudiantes) {
    List<Estudiante> ordenados = List.from(estudiantes);

    ordenados.sort((a, b) {
      int comparacion = b.promedio.compareTo(a.promedio);

      if (comparacion != 0) return comparacion;

      return a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase());
    });

    return ListView.separated(
      padding: const EdgeInsets.all(15),
      itemCount: ordenados.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final estudiante = ordenados[index];

        return ListTile(
          leading: Text("${index + 1}."),
          title: Text(estudiante.nombre),
          trailing: Text(estudiante.promedio.toStringAsFixed(2)),
        );
      },
    );
  }

  Color colorEstado(String estado) {
    if (estado == "Aprobado") return Colors.green;
    if (estado == "Supletorio") return Colors.orange;
    return Colors.red;
  }
}