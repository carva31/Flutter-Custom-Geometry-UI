# PokéDex Center - Flutter Premium UI

![Preview Real de la App](assets/images/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20-%202026-03-13%20at%2015.52.43.png)

Este proyecto es una demostración de una interfaz de usuario premium para una aplicación de Pokémon, enfocada en el diseño visual avanzado y la modularización de componentes.

## 🌟 El Corazón del Proyecto: `ClipperWidget`

El elemento más destacado de este mini-proyecto es el uso de **`CustomClipper<Path>`** para crear formas geométricas complejas que no pueden lograrse con widgets estándar de Flutter.

### ¿Cómo funciona?
El `ClipperWidget` define una ruta personalizada (`Path`) que corta la imagen del Pokémon siguiendo una silueta asimétrica y estilizada. 

```dart
// Fragmento de la lógica del Clipper
path.moveTo(radiusValue, 0);
path.lineTo(size.width - (radiusValue * 3), 0);
path.arcToPoint(
  Offset(size.width - (radiusValue * 2), radiusValue),
  radius: const Radius.circular(50),
  clockwise: true,
);
```

#### Características Técnicas del Clipper:
- **Curvas de Bézier y Arcos**: Utiliza `arcToPoint` para transiciones suaves entre líneas rectas.
- **Geometría Dinámica**: Calculado en base al tamaño del contenedor (`Size`), permitiendo que el recorte sea responsivo.
- **Estética "Border Inner"**: Crea un efecto de profundidad visual al interactuar con el fondo dorado.

## 🏗️ Arquitectura Modular

El proyecto ha sido refactorizado para seguir las mejores prácticas de organización de Flutter, dividiendo la interfaz en widgets independientes alojados en `lib/Futures/home/widgets/`:

1.  **`HomeHeader`**: Encapsula el saludo, avatar dinámico y la barra de búsqueda con sombras suaves.
2.  **`PokemonCard`**: El contenedor principal que orquesta el Clipper, la imagen y los datos del Pokémon (ID y Nombre).
3.  **`CarouselIndicator`**: Sistema de navegación por puntos animado con `AnimatedContainer`.
4.  **`CustomBottomNavBar`**: Una barra de navegación persistente con sombras internas/externas y efectos de realce (Glow).

## 🎨 Detalles de Diseño Premium

- **Tipografía**: Se utiliza la fuente **'Outfit'** de Google Fonts para una apariencia moderna y geométrica.
- **Efectos de Sombra**: Implementación de `BoxShadow` con múltiples capas para simular relieve y profundidad (Neomorfismo suave).
- **Paleta de Colores**: Amarillo eléctrico para la energía Pokémon y rojos profundos para la interacción.

---
*Desarrollado con ❤️ para demostrar el poder de los Custom Clippers en Flutter.*
