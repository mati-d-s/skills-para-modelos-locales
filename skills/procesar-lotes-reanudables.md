# procesar-lotes-reanudables — Procesar registros por tandas sin perder avances.

- Usarla con consultas numerosas sujetas a cuotas o interrupciones.
- NO usarla para una operación pequeña que deba ser atómica.
- Paso 1: Validar entradas y asignar una clave estable a cada registro antes de consultar servicios.
- Paso 2: Definir tamaño de tanda, límite de tiempo y estados pendiente, completo, revisión y error.
- Paso 3: Guardar resultados y cursor después de cada tanda completada; asociarlos a la versión de la entrada.
- Paso 4: Reintentar solo fallos transitorios con espera creciente y cantidad máxima de intentos.
- Paso 5: Pausar conservando pendientes; reanudar omitiendo claves ya completadas.
- Paso 6: Exportar resultados junto con conteos de procesados, pendientes, duplicados y errores.
- Error común 1: Si cambia la entrada al reanudar, invalidar el cursor o reconciliar claves antes de continuar.
- Error común 2: Si una consulta devuelve un límite o timeout, marcar el resultado parcial; evitar interpretarlo como ausencia.
- Error común 3: Si se repite una tanda, actualizar por clave estable para evitar duplicados.
