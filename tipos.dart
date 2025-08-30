  /* Aplicación de Registro de Alumnos */
import 'dart:io';

  /* Variables globales para almacenar los datos */
List<String> nombres = [];
List<double> promedios = [];

void main() {
  mostrarMenu();
}

void mostrarMenu() {
  int opcion = -1;
  while (opcion != 0) {
    print("\n===== MENÚ PRINCIPAL =====");
    print("1 => Ingresar datos");
    print("2 => Reporte de alumnos");
    print("3 => Promedio general");
    print("0 => Salir");
    stdout.write("Seleccione una opción: ");
    opcion = int.parse(stdin.readLineSync().toString());

    switch (opcion) {
      case 1:
        ingresarDatos();
        break;
      case 2:
        reporteAlumnos();
        break;
      case 3:
        promedioGeneral();
        break;
      case 0:
        print("Cerrando la aplicación...");
        break;
      default:
        print("Opción no válida");
    }
  }
}

  /* Opción 1: Ingresar datos */
void ingresarDatos() {
  String respuesta = "S";

  while (respuesta.toUpperCase() == "S") {
    stdout.write("Ingrese el nombre del alumno: ");
    String nombre = stdin.readLineSync().toString();

    stdout.write("Ingrese el promedio: ");
    double promedio = double.parse(stdin.readLineSync().toString());

    nombres.add(nombre);
    promedios.add(promedio);

    stdout.write("¿Desea agregar otro alumno? (S/N): ");
    respuesta = stdin.readLineSync().toString();
  }
}

  /* Opción 2: Reporte de alumnos */
void reporteAlumnos() {
  print("\n===== REPORTE DE ALUMNOS =====");
  if (nombres.isEmpty) {
    print("No hay alumnos registrados.");
  } else {
    for (int i = 0; i < nombres.length; i++) {
      String condicion = promedios[i] >= 13 ? "Aprobado" : "Desaprobado";
      print("Alumno: ${nombres[i]}");
      print("Promedio: ${promedios[i]}");
      print("Condición: $condicion");
      print("***************************");
    }
  }
}

  /* Opción 3: Promedio general */
void promedioGeneral() {
  if (promedios.isEmpty) {
    print("No hay alumnos registrados.");
  } else {
    double suma = 0;
    for (var p in promedios) {
      suma += p;
    }
    double promedioGen = suma / promedios.length;
    print("\n===== PROMEDIO GENERAL =====");
    print("El promedio general de todos los alumnos es: ${promedioGen.toStringAsFixed(2)}");
  }
}
