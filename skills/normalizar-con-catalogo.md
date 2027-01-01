# normalizar-con-catalogo — Normalizar entidades sin inventar correspondencias.

- Usarla al resolver nombres de entidades contra un padrón o catálogo oficial.
- NO usarla para transformar imágenes (usar normalizar-corpus-visual), ampliar inventarios (usar mantener-metadatos-idempotentes) ni asignar por similitud sin revisar ambigüedades.
- Paso 1: Conservar el valor original y registrar la versión del catálogo.
- Paso 2: Crear una clave de comparación normalizando espacios, mayúsculas y diacríticos; conservar identificadores como texto.
- Paso 3: Buscar primero una coincidencia exacta y única de la clave normalizada.
- Paso 4: Usar después una clave compuesta de atributos verificables y exigir una única candidata.
- Paso 5: Conservar el valor informado si faltan datos o hay varias candidatas; marcarlo para revisión.
- Paso 6: Exportar valor original, valor normalizado, identificador del catálogo y estado; conciliar los conteos.
- Error común 1: Si dos entidades comparten nombre, resolver con atributos adicionales o dejar pendiente.
- Error común 2: Si un identificador tiene ceros iniciales, conservarlos y evitar conversiones numéricas.
- Error común 3: Si la limpieza colapsa nombres distintos, impedir la asignación automática.
