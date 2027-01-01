# montar-video-por-escenas — Renderizar escenas consistentes y verificar el montaje final.

- Usarla al componer videos breves a partir de imágenes autorizadas.
- NO usarla para reconstruir música protegida o asumir permisos sobre recursos externos.
- Paso 1: Fijar resolución, orientación, FPS y presupuesto exacto de fotogramas por escena antes de renderizar.
- Paso 2: Preparar fondos y textos en capas separadas; preescalar imágenes fijas antes de aplicar zoom o paneo suave para evitar saltos subpíxel.
- Paso 3: Renderizar clips con el mismo códec, formato de píxel y parámetros temporales; usar rutas relativas con barras `/` al cargar subtítulos en Windows.
- Paso 4: Concatenar los clips en orden explícito y comprobar que la duración total coincida con el presupuesto de fotogramas.
- Paso 5: Solo si se solicita audio, usar material autorizado o generación original con el proveedor disponible; normalizar y concatenar las pistas a un WAV intermedio, sincronizarlo y mezclar preservando la voz; aplicar fundido de salida.
- Paso 6: Validar el archivo final con `ffprobe` (duración con tolerancia, resolución, FPS y códecs), revisar fotogramas clave y, si tiene audio, escuchar el cierre antes de exportar.
- Error común 1: Si los nombres largos desbordan, ajustar tamaño o líneas antes de renderizar.
- Error común 2: Si los clips tienen FPS o dimensiones distintos, normalizarlos antes de concatenar.
- Error común 3: Si el audio termina antes o después que el video, rellenar con silencio o ajustar velocidad en factores válidos y confirmar la duración final.
