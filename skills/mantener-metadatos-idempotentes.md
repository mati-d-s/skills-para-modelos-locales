# mantener-metadatos-idempotentes — Ampliar un inventario sin duplicar ni desalinear registros.

- Usarla al incorporar capturas o sesiones a un inventario existente sin repetir claves en ejecuciones sucesivas.
- NO usarla para transformar imágenes (usar normalizar-corpus-visual), resolver nombres contra catálogos (usar normalizar-con-catalogo) ni inferir condiciones desde nombres ambiguos.
- Paso 1: Definir clave única y esquema de campos antes de generar nuevas filas.
- Paso 2: Leer el inventario existente y validar duplicados de clave.
- Paso 3: Generar metadatos solo desde convenciones documentadas o registros de captura.
- Paso 4: Agregar únicamente claves nuevas y detectar cambios incompatibles en las ya existentes.
- Paso 5: Comprobar archivos faltantes, huérfanos y conteos por clase y sesión.
- Paso 6: Escribir una salida nueva, verificarla y conservar el inventario anterior para restauración.
- Error común 1: Si se ejecuta dos veces la generación, conservar el mismo conjunto de claves.
- Error común 2: Si un archivo fue renombrado, actualizar inventario y archivo con un mapa reversible.
- Error común 3: Si se desconoce una condición de captura, registrar desconocido en lugar de inferirla sin evidencia.
