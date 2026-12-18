# Ejercicios de Dart – Programación Multimedia y de Dispositivos Móviles

## Descripción

Este repositorio reúne las cuatro relaciones de ejercicios de programación en **Dart**, realizadas para la asignatura de Programación Multimedia y de Dispositivos Móviles del IES Playamar.

El objetivo de estas actividades es aprender progresivamente el lenguaje Dart, comenzando por sus fundamentos y avanzando hacia la programación funcional, el manejo de datos, la programación orientada a objetos y las pruebas unitarias.

El repositorio contiene un total de **76 ejercicios**, distribuidos en cuatro relaciones.

## Contenido del repositorio

### Relación 1 – Fundamentos de Dart

Esta primera relación introduce los conceptos básicos del lenguaje y permite familiarizarse con la sintaxis de Dart.

**Ejercicios realizados:**

1. Primer programa en Dart, declaración de variables y uso de `print()`.
2. Tipos de datos integrados: `int`, `double`, `String`, `bool`, `dynamic`, `List`, `Map`, `Set` y records.
3. Declaración de constantes con `const` y `final`.
4. Variables nullable y tratamiento de valores nulos.
5. Clasificación de triángulos: equilátero, isósceles y escaleno.
6. Calculadora básica mediante entrada por consola y operadores.
7. Resolución de ecuaciones de segundo grado.
8. Tabla de multiplicar de un número introducido por consola.
9. Tablas de multiplicar del 1 al 10.
10. Suma de los primeros números naturales.
11. Cálculo del factorial de un número.
12. Cálculo del máximo común divisor mediante el algoritmo de Euclides.
13. Cálculo del cociente y resto de una división entera.
14. Simulación del lanzamiento de un dado.
15. Simulación de múltiples lanzamientos y cálculo de frecuencias.
16. Uso de listas y mapas, recorridos con `forEach`.
17. Enumeraciones (`enum`) y acceso a sus valores.
18. Gestión de excepciones mediante `try-catch-finally`.
19. Recorrido de mapas para mostrar claves y valores.
20. Estadísticas de temperaturas: máximo, mínimo y media.

**Conceptos trabajados:**
- Variables, constantes y tipos de datos.
- Operadores y expresiones.
- Entrada y salida por consola.
- Estructuras condicionales y bucles.
- Listas, mapas, conjuntos y enumeraciones.
- Algoritmos matemáticos.
- Generación de números aleatorios.
- Gestión de errores y excepciones.

### Relación 2 – Funciones y programación funcional

Esta relación profundiza en la creación y utilización de funciones, los parámetros, los valores de retorno y la recursividad.

**Ejercicios realizados:**

1. Mostrar la fecha y hora actuales mediante `DateTime.now()`.
2. Desplazamiento de fecha y hora utilizando parámetros y `DateTime.add()`.
3. Funciones con parámetros opcionales y valores por defecto.
4. Parámetros posicionales nullable.
5. Funciones que devuelven fechas y horas.
6. Suma de los primeros números naturales mediante funciones.
7. Cálculo del factorial mediante funciones.
8. Cálculo del MCD mediante el algoritmo de Euclides.
9. Cálculo del cociente y resto mediante funciones independientes.
10. Conversión de números enteros a otras bases numéricas.
11. Cálculo de temperatura máxima, mínima y media mediante funciones.
12. Estadísticas de temperaturas utilizando mapas.
13. Comprobación de números primos.
14. Suma de números naturales mediante recursividad.
15. Factorial mediante recursividad.
16. MCD mediante recursividad.
17. Cociente y resto mediante recursividad.
18. Generación de la serie de Fibonacci.
19. Generación de números primos hasta un valor determinado.
20. Creación e importación de una librería propia de funciones.

**Conceptos trabajados:**
- Declaración e invocación de funciones.
- Parámetros obligatorios y opcionales.
- Valores de retorno.
- Parámetros nullable.
- Funciones recursivas.
- Funciones reutilizables y librerías.
- Principio de responsabilidad única (SRP).
- Estructuras de datos para devolver varios valores.

### Relación 3 – Entrada de datos, Strings, colecciones y testing

Esta relación profundiza en el tratamiento de cadenas de texto, la validación de datos introducidos por el usuario y el uso de las herramientas de Dart para trabajar con colecciones y fechas.

**Ejercicios realizados:**

1. Entrada de números por consola, conversión con `int.parse()` y gestión de errores con `try-catch`.
2. Juego de adivinar un número entre 1 y 100.
3. Comprobación de cadenas en mayúsculas y minúsculas y uso de Strings multilínea.
4. Concatenación de Strings con diferentes tipos de datos y uso de `toString()`.
5. Conversión de cadenas mediante `parse()` y formato de números.
6. Inversión de palabras y caracteres de una frase y comprobación de palíndromos.
7. Búsqueda de subcadenas y localización de sus posiciones.
8. Validación de colores RGB mediante expresiones regulares.
9. Validación de URLs mediante expresiones regulares.
10. Validación de correos electrónicos.
11. Validación de DNI español y comprobación de su letra.
12. Creación de una librería propia llamada `validaciones.dart`.
13. Operaciones con listas y creación de un menú interactivo de colores.
14. Operaciones con mapas y creación de un menú para gestionar un grupo de contactos.
15. Codificación, decodificación y análisis de URI.
16. Exploración de `DateTime` y utilización del paquete `intl`.
17. Creación de tests unitarios para las funciones de validación.
18. Pruebas unitarias específicas para la validación de colores RGB.
19. Batería de pruebas unitarias agrupadas mediante `group()`.
20. Funciones anónimas, funciones flecha y funciones de orden superior.

**Conceptos trabajados:**
- Entrada estándar mediante `stdin` y salida mediante `stdout`.
- Conversión y validación de datos.
- Excepciones y control de errores.
- Manipulación de Strings.
- Expresiones regulares (`RegExp`).
- Gestión de listas y mapas.
- Librerías y reutilización de código.
- URI y sus componentes.
- Fechas y horas con `DateTime` e `intl`.
- Testing con `package:test`.
- Funciones anónimas y funciones de orden superior.

### Relación 4 – Programación orientada a objetos y testing

Esta última relación está centrada en la programación orientada a objetos, la reutilización de código, la herencia y las pruebas unitarias.

**Ejercicios realizados:**

1. Creación de la clase `Persona`, atributos, constructores y representación mediante `toString()`.
2. Creación de la clase `Restaurant` y cálculo de valoraciones medias.
3. Clase `BanderaFranjas`, listas, comparación e inversión de colores.
4. Creación de la clase `Punto` y operaciones de traslación en tres dimensiones.
5. Creación de la clase `Vector` y operaciones vectoriales.
6. Refactorización de `Vector`, reutilizando `Punto` y añadiendo operaciones matemáticas.
7. Clases abstractas y figuras geométricas: cuadrados, círculos y triángulos.
8. Creación de la clase `CuentaBancaria` con depósitos, extracciones y transferencias.
9. Herencia mediante `CuentaDebito` y `CuentaCredito`.
10. Refactorización de las cuentas bancarias sin utilizar herencia y comparación de ambos diseños.
11. Creación de la clase `Fraccion` y operaciones matemáticas con fracciones.
12. Herencia mediante `FraccionComparable` y comparación de fracciones.
13. Creación de un mixin genérico `Comparable<T>`.
14. Tests unitarios para las clases `Punto` y `Vector`.
15. Tests unitarios para las cuentas bancarias.
16. Tests unitarios para la clase `Fraccion`.

**Conceptos trabajados:**
- Clases y objetos.
- Atributos, métodos y constructores.
- Encapsulación y reutilización de código.
- Herencia y polimorfismo.
- Clases abstractas.
- Mixins y genéricos.
- Refactorización.
- Operaciones matemáticas mediante objetos.
- Pruebas unitarias y organización de tests.

## Tecnologías y herramientas utilizadas

- **Dart:** lenguaje de programación utilizado en todos los ejercicios.
- **Visual Studio Code:** entorno de desarrollo.
- **Dart SDK:** compilación y ejecución de los programas.
- **Dart CLI:** ejecución de aplicaciones desde la terminal.
- **package:test:** realización de pruebas unitarias.
- **intl:** manejo y formato de fechas y horas.
- **collection:** operaciones y comparación de colecciones.

## Requisitos previos

Para ejecutar los ejercicios es necesario tener instalado:

1. Dart SDK.
2. Visual Studio Code.
3. Extensión oficial de Dart para Visual Studio Code.

## Ejecución de los ejercicios

Para crear un proyecto de consola en Dart se puede utilizar el siguiente comando:

```bash
dart create --template=console-simple nombre_proyecto
```

Accedemos a la carpeta del proyecto:

```bash
cd nombre_proyecto
```

Para ejecutar el programa:

```bash
dart run
```

En los proyectos que utilizan dependencias externas, primero se deben instalar los paquetes:

```bash
dart pub get
```

Para ejecutar las pruebas unitarias:

```bash
dart test
```

## Estructura orientativa del repositorio

```text
Dart/
│
├── Relacion1/
│   ├── ejercicio1/
│   ├── ejercicio2/
│   └── ...
│
├── Relacion2/
│   ├── ejercicio1/
│   ├── ejercicio2/
│   └── ...
│
├── Relacion3/
│   ├── ejercicio1/
│   ├── ejercicio2/
│   └── ...
│
├── Relacion4/
│   ├── ejercicio1/
│   ├── ejercicio2/
│   └── ...
│
└── README.md
```

Cada ejercicio puede organizarse como un proyecto independiente, con sus archivos Dart y, cuando corresponda, sus archivos de pruebas y configuración.

## Conclusión

A través de estas cuatro relaciones se ha trabajado de forma progresiva con el lenguaje Dart, desde sus fundamentos hasta conceptos más avanzados de programación.

Se han desarrollado programas matemáticos, aplicaciones interactivas por consola, validaciones de datos, algoritmos, funciones reutilizables, colecciones, programación orientada a objetos y pruebas unitarias.

El conjunto de ejercicios permite adquirir una base sólida de Dart y comprender diferentes técnicas de programación, organización y mantenimiento del código.

---

**Asignatura:** Programación Multimedia y de Dispositivos Móviles  
**Centro:** IES Playamar  
**Lenguaje:** Dart
