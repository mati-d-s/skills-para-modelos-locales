# arrancar-modelo-local-verificable — Iniciar un modelo local y comprobar su configuración efectiva.

- Usarla al conectar un cliente a un servidor de inferencia local.
- NO usarla para asumir capacidades o aceleración por el nombre del modelo.
- Paso 1: Identificar memoria disponible, backend y archivos de pesos; conservar la configuración que funciona.
- Paso 2: Crear perfiles separados por tarea (por ejemplo código, razonamiento o chat) con límites de contexto, muestreo y modo de razonamiento adecuados al equipo.
- Paso 3: Comprobar que el puerto pertenece al proceso esperado antes de reutilizarlo o iniciar otra instancia; redirigir stdout y stderr a archivos de log.
- Paso 4: Esperar disponibilidad con timeout; consultar el identificador exacto expuesto por el servidor y detectar salidas tempranas del proceso.
- Paso 5: Probar texto y cada capacidad requerida por separado, incluidas herramientas, imágenes o salidas JSON estrictas sin bloques markdown.
- Paso 6: Comparar perfil base y candidato con los mismos casos de prueba; medir latencia, tokens/s y memoria, y restaurar el perfil anterior si falla.
- Error común 1: Si el puerto está ocupado por otro modelo, informar el conflicto y evitar cerrar procesos ajenos.
- Error común 2: Si hay falta de memoria, reducir una variable por vez y repetir la prueba mínima.
- Error común 3: Si el cliente acepta el perfil pero ignora sus límites, verificar su configuración efectiva antes de evaluar.
