# Calculadora Flutter - Francisco Ramírez

Aplicación en Flutter que simula una calculadora de clicks. Permite incrementar un contador, decrementar otro y muestra la suma total de ambos en tiempo real.

## ⚙️ ¿Qué hace la aplicación?
- **Sección "+"**: Un contador que empieza en 0 y aumenta cada vez que presionas el botón verde.
- **Sección "-"**: Un contador que empieza en 25 y disminuye cada vez que presionas el botón rojo.
- **Total**: Suma ambos contadores. Si el resultado es negativo, el número y el borde cambian a color rojo.

## 🏗️ Buenas prácticas aplicadas
- **Widgets reutilizables**: Se creó un widget personalizado llamado `BotonPersonalizado` para no repetir el código visual de los botones.
- **Uso de StatefulWidget**: Tanto la pantalla principal (`CalculatorScreen`) como el botón (`BotonPersonalizado`) son `StatefulWidget`. El botón maneja su propio estado visual (cuando se presiona cambia de color) y la pantalla maneja el estado de los contadores.

## 📂 Archivos importantes

- **`lib/main.dart`**
  - Es el punto de entrada. Configura el tema de la app y llama a la pantalla principal.

- **`lib/presentacion/screens/pantalla.dart`**
  - Contiene la interfaz visual de la calculadora.
  - **Lógica de estado:** Aquí están las variables `numClicksAdd`, `numClicksSubtract` y la función `total`.
  - **Acciones:** Aquí están los métodos `_incrementAdd()` y `_decrementSubtract()` que actualizan los valores con `setState()`.
  - **Widget `BotonPersonalizado`:** Al final del archivo se encuentra la clase del botón reutilizable. Recibe el texto, el color y la acción a ejecutar (`onPressed`), y maneja su propia animación de presión mediante su propio `StatefulWidget`.

## 🚀 Cómo ejecutar el proyecto

1. Abre una terminal en la raíz del proyecto (donde está el archivo `pubspec.yaml`).
2. Descarga las dependencias necesarias:
   ```bash
   flutter pub get