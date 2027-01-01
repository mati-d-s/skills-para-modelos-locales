# comparar-agentes-en-aislamiento — Comparar agentes con tareas y presupuestos equivalentes.

- Usarla al evaluar prompts, perfiles o modelos que editan código.
- NO usarla para concluir superioridad general con una sola ejecución.
- Paso 1: Fijar tareas, criterios, archivos permitidos, presupuesto y métricas antes de ejecutar.
- Paso 2: Crear copias aisladas del mismo estado inicial para cada candidato.
- Paso 3: Comprobar aparte que el caso inicial falla y una solución de referencia pasa.
- Paso 4: Ejecutar sesiones nuevas con igual presupuesto; alternar orden y evitar competencia por recursos.
- Paso 5: Verificar pruebas independientes, integridad de tests y archivos modificados.
- Paso 6: Registrar también fallos y timeouts; comparar primero calidad, después procedimiento, errores y tiempo.
- Error común 1: Si un candidato modifica las pruebas para pasar, invalidar el resultado funcional.
- Error común 2: Si solo cambia el prompt, mantener iguales modelo, herramientas y parámetros.
- Error común 3: Si hay una única corrida por tarea, presentar resultados exploratorios y su variabilidad no medida.
