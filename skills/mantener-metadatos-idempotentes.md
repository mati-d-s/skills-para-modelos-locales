# mantener-metadatos-idempotentes — Ampliar un inventario sin duplicar ni desalinear registros.

- Usarla al agregar capturas o sesiones a un dataset existente.
- NO usarla para inventar condiciones de adquisición a partir de nombres ambiguos.
- Paso 1: Definir clave única y esquema de campos antes de generar nuevas filas.
- Paso 2: Leer el inventario existente y validar duplicados de clave.
- Paso 3: Generar metadatos solo desde convenciones documentadas o registros de captura.
- Paso 4: Agregar únicamente claves nuevas y detectar cambios incompatibles en las ya existentes.
- Paso 5: Comprobar archivos faltantes, huérfanos y conteos por clase y sesión.
- Paso 6: Escribir una salida nueva, verificarla y conservar el inventario anterior para restauración.
- Error común 1: Si se ejecuta dos veces la generación, conservar el mismo conjunto de claves.
- Error común 2: Si un archivo fue renombrado, actualizar inventario y archivo con un mapa reversible.
- Error común 3: Si se desconoce una condición de captura, registrar desconocido en lugar de inferirla sin evidencia.
