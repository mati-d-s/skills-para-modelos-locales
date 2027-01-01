# entrenar-clasificador-transferido — Adaptar un clasificador preentrenado conservando el contrato de inferencia.

- Usarla para clasificar imágenes con un catálogo cerrado de clases.
- NO usarla para identificar productos críticos sin validación y revisión del dominio.
- Paso 1: Separar entrenamiento y validación evitando imágenes repetidas o sesiones compartidas.
- Paso 2: Guardar el orden de clases y verificar que coincida entre particiones.
- Paso 3: Aplicar aumentos solo al entrenamiento; compartir tamaño y normalización con la inferencia.
- Paso 4: Congelar la base y adaptar la cabeza al número real de clases.
- Paso 5: Cambiar modo train o eval por fase y desactivar gradientes durante validación.
- Paso 6: Guardar pesos, clases, preprocesamiento y métricas; cargar el checkpoint en una prueba de inferencia aparte.
- Error común 1: Si el orden de carpetas cambia, usar el mapa guardado con los pesos.
- Error común 2: Si entrenamiento y validación comparten capturas casi iguales, separar por sesión de adquisición.
- Error común 3: Si una entrada no pertenece al catálogo, evitar forzar una identificación confiable sin una regla de rechazo validada.
