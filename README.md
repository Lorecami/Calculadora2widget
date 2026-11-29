# 🧮 Calculadora Kevin Rivera

Aplicación desarrollada en Flutter que permite realizar operaciones de suma y resta mediante botones interactivos, mostrando el resultado en una interfaz moderna y sencilla.

<p align="center">
  <img src="docs/imageKevinRivera.png" alt="Captura de la calculadora de clicks" width="300">
</p>

## 📌 Descripción

El proyecto consiste en una calculadora básica que utiliza contadores para gestionar las operaciones matemáticas. Su interfaz está diseñada para ofrecer una experiencia visual limpia, organizada y fácil de utilizar.

## ✨ Características

- **Sumar (+):** incrementa el contador de sumas.
- **Restar (-):** decrementa el contador de restas, evitando valores negativos.
- **Calcular (=):** obtiene el resultado de la resta entre ambos contadores.
- **Reiniciar (↻):** restablece los valores iniciales de la calculadora.
- **Display:** muestra el resultado de la operación.
- **Contadores visuales:** presentan de forma independiente los valores de suma y resta.

## 🎨 Diseño e interfaz

La aplicación cuenta con una interfaz moderna que incorpora:

- Display central con fondo azul marino y bordes redondeados.
- Tarjetas independientes para visualizar los contadores.
- Botones de operaciones con colores diferenciados.
- Paleta de colores elegante y consistente.
- Botón de reinicio en la barra superior.

## 🧩 Componentes reutilizables

Para mantener un código organizado y facilitar su mantenimiento, se implementaron los siguientes widgets:

| Widget | Descripción |
|---|---|
| `calculadoraKevin` | Contiene la interfaz principal y la lógica de la calculadora. |
| `BotonCalculadora` | Widget reutilizable para los botones de sumar, restar e igual. |
| `TarjetaContador` | Widget reutilizable para mostrar los contadores de operaciones. |

## ⚙️ Lógica de funcionamiento

La calculadora utiliza las siguientes variables:

- `contadorSuma`: inicia en 0.
- `contadorResta`: inicia en 25.
- `total`: almacena el resultado.
- `calculado`: controla cuándo se muestra el resultado.

La operación matemática principal es:

```dart
total = contadorResta - contadorSuma;
```

## 🚀 Instalación y ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/Lorecami/Calculadora2widget.git
```

### 2. Ingresar al directorio del proyecto

```bash
cd Calculadora2widget
```

### 3. Instalar las dependencias

```bash
flutter pub get
```

### 4. Ejecutar la aplicación

```bash
flutter run
```

## 🛠️ Tecnologías utilizadas

- **Flutter:** framework para el desarrollo de la interfaz.
- **Dart:** lenguaje de programación.
- **Material Design:** componentes visuales de la aplicación.

## 👨‍💻 Autor

**Kevin Rivera**

Proyecto desarrollado con Flutter.