# validar-dataset-yolo — Validar anotaciones y particiones antes de entrenar un detector.

- Usarla con datasets de detección en formato YOLO.
- NO usarla para convertir clasificaciones sin cajas en anotaciones de detección.
- Paso 1: Leer el catálogo de clases y exigir índices consistentes en todas las particiones.
- Paso 2: Comprobar configuración y carpetas de imágenes y etiquetas de entrenamiento y validación.
- Paso 3: Emparejar archivos por identificador y verificar etiquetas huérfanas o ausentes.
- Paso 4: Validar cinco valores por caja, clase entera válida y coordenadas finitas normalizadas.
- Paso 5: Comprobar tamaño positivo y límites de cajas; distinguir negativos válidos de etiquetas perdidas.
- Paso 6: Revisar cajas superpuestas sobre una muestra y duplicados entre particiones; emitir error si falla la validación.
- Error común 1: Si cambia el orden de clases importadas, remapear índices antes de combinar datasets.
- Error común 2: Si una etiqueta contiene NaN, infinito o cajas sin área, rechazarla.
- Error común 3: Si la misma imagen aparece en train y validación, corregir la separación antes de evaluar.
