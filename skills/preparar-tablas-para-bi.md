# preparar-tablas-para-bi — Entregar tablas tipadas y verificadas para análisis.

- Usarla al convertir planillas operativas en entradas para BI.
- NO usarla para depender de colores o celdas combinadas como datos.
- Paso 1: Identificar la hoja de hechos y una fila única de encabezados.
- Paso 2: Conservar identificadores como texto y convertir fechas con una regla explícita de origen.
- Paso 3: Separar valores desconocidos de errores; documentar su conversión a nulos en la importación.
- Paso 4: Eliminar filas decorativas de la tabla analítica y conservar resúmenes en otra hoja.
- Paso 5: Exportar y volver a abrir el archivo; comprobar filas, columnas, tipos y errores de fórmula.
- Paso 6: Conciliar totales con la entrada y documentar las transformaciones aplicadas.
- Error común 1: Si una fecha es ambigua, pedir o localizar su convención antes de convertirla.
- Error común 2: Si un campo mezcla fecha y texto de pendiente, convertir el pendiente a nulo al tipar.
- Error común 3: Si el color representa un estado, crear una columna explícita antes de exportar.
