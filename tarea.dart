  /* Aplicación de Datos de Alumnos */
import 'dart:io';

 /* Constante para el promedio mínimo de aprobación */
const double PROMEDIO_APROBACION = 12.5;

/*  Clase para representar a un alumno */
class Alumno {
  String nombre;
  double promedio;

  Alumno(this.nombre, this.promedio);

  /*  Método para verificar si el alumno está aprobado */
  String get condicion {
    return promedio >= PROMEDIO_APROBACION ? "Aprobado" : "Desaprobado";
  }
}

 /* Lista para almacenar los objetos de tipo Alumno */
List<Alumno> listaAlumnos = [];

void main() {
  bool continuar = true;

  while (continuar) {
    /*  Menú principal */
    print('\n--- Menú Principal ---');
    print('1) Ingresar Datos');
    print('2) Reporte de Alumnos');
    print('3) Promedio General');
    print('0) Salir');
    stdout.write('Seleccione una opción: ');

    String? opcion = stdin.readLineSync();
    print('----------------------');

    switch (opcion) {
      case '1':
        ingresarDatos();
        break;
      case '2':
        reporteAlumnos();
        break;
      case '3':
        mostrarPromedioGeneral();
        break;
      case '0':
        continuar = false;
        print('Saliendo de la aplicación.');
        break;
      default:
        print('Opción no válida.');
    }
  }
}

 /* Función para la opción 1: Ingresar datos de los alumnos */
void ingresarDatos() {
  bool agregarOtro = true;
  while (agregarOtro) {
    stdout.write('Ingrese el nombre del Alumno: ');
    String? nombre = stdin.readLineSync();
    if (nombre == null || nombre.isEmpty) {
      print('Nombre no válido. Debe ingresar un nombre.');
      continue;
    }

    stdout.write('Ingrese el promedio: ');
    String? promedioInput = stdin.readLineSync();
    double? promedio;
    try {
      promedio = double.parse(promedioInput!);
    } catch (e) {
      print('Promedio no válido. Debe ingresar un número.');
      continue;
    }

     /* Crea un nuevo objeto Alumno y lo añade a la lista */
    listaAlumnos.add(Alumno(nombre, promedio));
    print('¡Alumno registrado con éxito!');

    stdout.write('¿Desea agregar otro alumno? (s/n): ');
    String? respuesta = stdin.readLineSync()?.toLowerCase();
    if (respuesta != 's') {
      agregarOtro = false;
    }
  }
}

 /* Función para la opción 2: Mostrar el reporte de alumnos */
void reporteAlumnos() {
  if (listaAlumnos.isEmpty) {
    print('No hay alumnos registrados para mostrar el reporte.');
    return;
  }

  print('--- Reporte de Alumnos ---');
  for (var alumno in listaAlumnos) {
    print('Alumno: ${alumno.nombre}');
    print('Promedio: ${alumno.promedio}');
    print('Condición: ${alumno.condicion}');
    print('----------------------');
  }
}

 /* Función para la opción 3: Calcular y mostrar el promedio general */
void mostrarPromedioGeneral() {
  if (listaAlumnos.isEmpty) {
    print('No hay alumnos registrados para calcular el promedio.');
    return;
  }

  double sumaPromedios = 0.0;
  for (var alumno in listaAlumnos) {
    sumaPromedios += alumno.promedio;
  }

  double promedioGeneral = sumaPromedios / listaAlumnos.length;
  print('--- Promedio General de Alumnos ---');
  print(
    'El promedio general de todos los alumnos es: ${promedioGeneral.toStringAsFixed(2)}',
  );
}
