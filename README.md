# Calculadora de clicks con widgets — Camila Vivas ❤️

Trabajo de clase de Flutter (Programación V, Grupo 3).

<p align="center">
  <img src="docs/captura.jpg" alt="Captura de la calculadora de clicks" width="300">
</p>

## Deber: botones con un solo widget

**Consigna:** tomando como base el proyecto de la semana anterior, aplicar
buenas prácticas usando **un solo widget de Flutter para crear varios
botones**, y usar un **`StatefulWidget`**. El proyecto es en grupo: cada
integrante sube su propia rama al repositorio.

### Qué se hizo

1. **Un solo widget para todos los botones:** `BotonPersonalizado`, en
   [`lib/Presentacion/widgets/boton_personalizado.dart`](lib/Presentacion/widgets/boton_personalizado.dart).
   Es un botón redondo con aspecto 3D que se hunde al tocarlo. Cada botón
   cambia solo por los parámetros que recibe:

   | Parámetro | Para qué sirve |
   |---|---|
   | `texto` o `icono` | Lo que se ve dentro del botón |
   | `color`, `colorOscuro` | Colores de la esfera y de su sombra |
   | `tamano` | Diámetro del botón (70 por defecto) |
   | `tooltip` | Descripción al mantener el dedo o el mouse encima |
   | `onPressed` | Acción que se ejecuta al tocarlo |

2. **Los 4 botones de la calculadora usan ese mismo widget:**

   | Botón | Qué hace |
   |---|---|
   | **+** | Suma 1 a los clicks + |
   | **-** | Suma 1 a los clicks - |
   | **=** | Calcula el total |
   | **↻** (arriba a la derecha) | Reinicia la calculadora |

3. **`StatefulWidget`:**
   - `Pantalla` es un `StatefulWidget`: guarda los clicks +, los clicks - y el
     total, y usa `setState` para redibujar cuando cambian.
   - `BotonPersonalizado` también es un `StatefulWidget`: recuerda si está
     presionado para hacer la animación de hundirse.

### Antes y después

**Antes** (semana anterior), los botones se hacían con widgets distintos:
`+`, `-` e `=` con un `_BotonCircular` privado dentro de la pantalla, y el
botón de reiniciar con un `IconButton` aparte.

**Ahora** todos son `BotonPersonalizado`, que está en su propio archivo:

```dart
BotonPersonalizado(
  texto: '+',
  tooltip: 'Sumar un click +',
  color: _Paleta.verde,
  colorOscuro: _Paleta.verdeOscuro,
  onPressed: _sumarMas,
),
```

Ventajas:

- **No se repite código:** el diseño del botón se escribe una sola vez.
- **Un solo lugar para cambiar:** si se cambia el estilo en
  `BotonPersonalizado`, cambian los 4 botones.
- **Más fácil de leer:** en la pantalla solo se ve lo que hace distinto a
  cada botón.
- **Reutilizable:** cualquier otra pantalla puede importarlo.

## ¿Qué hace la calculadora?

| Sección | Valor inicial | Botón |
|---|---|---|
| Numero de clicks + | 0 | **+** suma 1 |
| Numero de clicks - | 25 | **-** suma 1 |
| Total | — | **=** calcula `clicks + − clicks -` |

El total puede dar **positivo** (verde) o **negativo** (rojo).
Ejemplo: 3 clicks en + → `3 − 25 = -22`; 30 clicks en + y 2 en - → `30 − 27 = 3`.

Extras:

- Aviso cuando los clicks cambian después de pulsar **=**.
- Botón para reiniciar (vuelve a 0 y 25) con opción de **Deshacer**.
- Diseño en colores pastel con animación en los números.

## Cómo ejecutarlo

```
flutter pub get
flutter run
```

Pruebas:

```
flutter test
```

Una de las pruebas comprueba que los 4 botones salen del mismo widget
`BotonPersonalizado`.

## Archivos principales

- `lib/main.dart` — arranca la app.
- `lib/Presentacion/Screens/pantalla.dart` — la pantalla de la calculadora
  (`StatefulWidget`).
- `lib/Presentacion/widgets/boton_personalizado.dart` — el widget de botón
  reutilizable.
- `test/widget_test.dart` — pruebas de la calculadora.

## Trabajo en grupo

Cada integrante trabaja en su propia rama con su nombre:

```
git clone https://github.com/Lorecami/Calculadora2widget.git
cd Calculadora2widget
git checkout -b Nombre-Apellido
git add .
git commit -m "Calculadora con widgets de Nombre Apellido"
git push -u origin Nombre-Apellido
```
