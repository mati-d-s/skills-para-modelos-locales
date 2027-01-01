# montar-video-por-escenas — Renderizar escenas consistentes y verificar el montaje final.

- Usarla al componer videos breves a partir de imágenes autorizadas.
- NO usarla para reconstruir música protegida o asumir permisos sobre recursos externos.
- Paso 1: Fijar resolución, orientación, FPS y duración de cada escena antes de renderizar.
- Paso 2: Preparar fondos y textos en capas separadas; conservar márgenes y contraste.
- Paso 3: Renderizar clips con el mismo códec, formato de píxel y parámetros temporales.
- Paso 4: Concatenar en orden explícito y comprobar la duración total.
- Paso 5: Si se solicita audio, usar material autorizado o generación original con el proveedor disponible; ajustar niveles y fundidos.
- Paso 6: Revisar fotogramas del inicio, transiciones y cierre; escuchar el resultado si tiene audio y exportar créditos.
- Error común 1: Si los nombres largos desbordan, ajustar tamaño o líneas antes de renderizar.
- Error común 2: Si los clips tienen FPS o dimensiones distintos, normalizarlos antes de concatenar.
- Error común 3: Si el audio termina antes que el video, resolver la duración con material permitido y comprobar el cierre.
