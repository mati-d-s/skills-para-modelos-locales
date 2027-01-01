# normalizar-corpus-visual — Unir imágenes normalizadas con etiquetas sin perder trazabilidad.

- Usarla al normalizar archivos de imagen y unir sus etiquetas conservando el mapa de origen.
- NO usarla para resolver entidades contra padrones (usar normalizar-con-catalogo), ampliar solo el inventario (usar mantener-metadatos-idempotentes) ni tratar hashes como anonimización suficiente.
- Paso 1: Conservar originales y producir una copia normalizada con orientación y espacio de color definidos.
- Paso 2: Asignar un identificador estable por contenido y guardar el mapa de origen en un archivo privado.
- Paso 3: Extraer variables siempre sobre la misma versión normalizada.
- Paso 4: Unir etiquetas usando el mapa; aplicar coincidencia exacta y después claves canónicas verificables.
- Paso 5: Detectar faltantes, duplicados y ambigüedades; impedir salida final en modo estricto si siguen sin resolver.
- Paso 6: Excluir nombres personales y el mapa privado del dataset público; verificar correspondencia uno a uno.
- Error común 1: Si dos archivos comparten nombre, resolver por identidad de contenido y mapa de origen.
- Error común 2: Si una corrección de nombre produce varias candidatas, dejar pendiente en lugar de asignar.
- Error común 3: Si el archivo contiene EXIF o contenido identificable, revisarlo antes de publicarlo aunque su nombre sea un hash.
