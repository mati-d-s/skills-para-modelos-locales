# evaluar-restauracion-visual — Revisar cambios de una restauración sin confundir apariencia con fidelidad.

- Usarla al limpiar o reconstruir imágenes mediante modelos generativos.
- NO usarla para validar descubrimientos, mediciones o autenticidad de una imagen.
- Paso 1: Conservar original y registrar preparación, parámetros, modelo y semilla cuando exista.
- Paso 2: Guardar entrada preparada, etapa intermedia y reconstrucción de la misma ejecución.
- Paso 3: Comparar las mismas regiones con escala y alineación compartidas.
- Paso 4: Mostrar diferencias como cambios entre imágenes; evitar etiquetarlas como detección de invenciones.
- Paso 5: Calcular métricas de fidelidad solo con referencia confiable y revisar también regiones locales.
- Paso 6: Exportar resultados identificados como reconstrucción con IA, parámetros y límites; permitir revisión sin repetir inferencia.
- Error común 1: Si mejora la métrica global pero empeora una estructura local, registrar ambas observaciones.
- Error común 2: Si no existe referencia confiable, evitar calcular o presentar métricas como prueba de fidelidad.
- Error común 3: Si un analizador visual describe un detalle nuevo, marcarlo no verificado hasta contar con evidencia independiente.
