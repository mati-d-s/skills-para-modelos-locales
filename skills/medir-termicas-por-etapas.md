# medir-termicas-por-etapas — Comparar temperatura y ventilación con muestras trazables.

- Usarla ante ruido, calentamiento o cambios de refrigeración.
- NO usarla para forzar ventiladores o cargas sin sensores y límites comprobados.
- Paso 1: Identificar hardware y sensores disponibles; registrar unidades y etiquetas.
- Paso 2: Medir una línea base en reposo con intervalo y duración definidos.
- Paso 3: Aplicar una carga acotada y registrar temperaturas, RPM y utilización con la misma cadencia.
- Paso 4: Interrumpir ante límites del fabricante, inestabilidad o pérdida de monitoreo.
- Paso 5: Cambiar una sola variable reversible y repetir el mismo escenario.
- Paso 6: Comparar máximos y evolución temporal; restaurar ajustes y cerrar los recursos de monitoreo.
- Error común 1: Si un sensor falta o devuelve un valor inválido, marcar no disponible en vez de cero.
- Error común 2: Si RPM es cero con política de parada de ventilador, comprobar carga y temperatura antes de diagnosticar.
- Error común 3: Si cambia el formato de memoria compartida, validar tamaños y límites antes de leerlo.
