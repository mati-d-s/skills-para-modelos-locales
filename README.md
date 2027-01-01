# Skills para modelos locales

**28 guías prácticas en Markdown, organizadas en 8 temas**, para reutilizar flujos de trabajo entre proyectos con IA.

Cada skill indica cuándo usarla, cuándo no, los pasos concretos y tres errores comunes. La idea es elegir las que aportan a cada tarea y mantener el contexto acotado.

## Explorar por tema

### Inicio de proyectos

- [seleccionar-skills](skills/seleccionar-skills.md): Elegir instrucciones útiles al comenzar un proyecto; NO para instalar o ejecutar automáticamente todas las skills.

### Desarrollo web y APIs

- [corregir-api-con-regresiones](skills/corregir-api-con-regresiones.md): Corregir endpoints con cambios acotados y evidencia de regresión; NO para tratar un test placeholder o mocks como cobertura completa de integración.
- [exponer-servicio-local-en-lan](skills/exponer-servicio-local-en-lan.md): Publicar una herramienta web local en la red privada con acceso temporal; NO para exponer servicios a internet, abrir puertos en el router ni guardar contraseñas en el código.
- [persistir-estado-de-interfaz](skills/persistir-estado-de-interfaz.md): Conservar archivos y selección al recargar una interfaz de trabajo; NO para guardar datos importantes solo en memoria de componentes.

### Datos, correo y automatización

- [cruzar-correo-por-metadatos](skills/cruzar-correo-por-metadatos.md): Cruzar una tabla con actividad de correo exponiendo datos mínimos; NO para clasificar mensajes cuando se necesita interpretar su contenido.
- [extraer-tablas-paginadas](skills/extraer-tablas-paginadas.md): Extraer listados web sin repetir ni omitir páginas; NO para resolver CAPTCHA o eludir controles de acceso.
- [mantener-metadatos-idempotentes](skills/mantener-metadatos-idempotentes.md): Ampliar un inventario sin duplicar ni desalinear registros; NO para inventar condiciones de adquisición a partir de nombres ambiguos.
- [normalizar-con-catalogo](skills/normalizar-con-catalogo.md): Normalizar entidades sin inventar correspondencias; NO para unir entidades mediante similitud sin revisión de ambigüedades.
- [preparar-tablas-para-bi](skills/preparar-tablas-para-bi.md): Entregar tablas tipadas y verificadas para análisis; NO para depender de colores o celdas combinadas como datos.
- [probar-pipeline-con-mocks-offline](skills/probar-pipeline-con-mocks-offline.md): Validar pipelines modulares por CLI antes de consumir APIs externas; NO para dar por probada una integración real usando solo datos simulados.
- [procesar-lotes-reanudables](skills/procesar-lotes-reanudables.md): Procesar registros por tandas sin perder avances; NO para una operación pequeña que deba ser atómica.

### IA local, agentes y RAG

- [arrancar-modelo-local-verificable](skills/arrancar-modelo-local-verificable.md): Iniciar un modelo local y comprobar su configuración efectiva; NO para asumir capacidades o aceleración por el nombre del modelo.
- [comparar-agentes-en-aislamiento](skills/comparar-agentes-en-aislamiento.md): Comparar agentes con tareas y presupuestos equivalentes; NO para concluir superioridad general con una sola ejecución.
- [construir-rag-con-evidencia](skills/construir-rag-con-evidencia.md): Responder desde documentos con recuperación verificable; NO para completar especificaciones ausentes con conocimiento supuesto.

### Visión artificial y datasets

- [comparar-modelos-de-vision](skills/comparar-modelos-de-vision.md): Comparar sistemas visuales sin contaminar la evaluación final; NO para ajustar parámetros usando el conjunto reservado de evaluación.
- [entrenar-clasificador-transferido](skills/entrenar-clasificador-transferido.md): Adaptar un clasificador preentrenado conservando el contrato de inferencia; NO para identificar productos críticos sin validación y revisión del dominio.
- [evaluar-restauracion-visual](skills/evaluar-restauracion-visual.md): Revisar cambios de una restauración sin confundir apariencia con fidelidad; NO para validar descubrimientos, mediciones o autenticidad de una imagen.
- [integrar-deteccion-con-respaldo](skills/integrar-deteccion-con-respaldo.md): Combinar un detector y reglas sin ocultar sus diferencias; NO para inferir conexiones o propiedades que la imagen no permite verificar.
- [normalizar-corpus-visual](skills/normalizar-corpus-visual.md): Unir imágenes normalizadas con etiquetas sin perder trazabilidad; NO para tratar un hash como anonimización suficiente del contenido.
- [validar-dataset-yolo](skills/validar-dataset-yolo.md): Validar anotaciones y particiones antes de entrenar un detector; NO para convertir clasificaciones sin cajas en anotaciones de detección.

### Imágenes y video

- [curar-imagenes-con-manifiesto](skills/curar-imagenes-con-manifiesto.md): Depurar imágenes con trazabilidad y revisión de duplicados; NO para republicar imágenes sin comprobar derechos y atribución.
- [montar-video-por-escenas](skills/montar-video-por-escenas.md): Renderizar escenas consistentes y verificar el montaje final; NO para reconstruir música protegida o asumir permisos sobre recursos externos.

### Diagnóstico y dispositivos

- [auditar-y-limpiar-android-adb](skills/auditar-y-limpiar-android-adb.md): Auditar un dispositivo Android y aplicar limpieza reversible por ADB; NO para desinstalar paquetes de sistema, usar root ni abrir menús de fábrica.
- [capturar-camara-http](skills/capturar-camara-http.md): Capturar imágenes HTTP y restablecer controles del dispositivo; NO para adivinar endpoints o credenciales de dispositivos.
- [diagnosticar-fallos-windows](skills/diagnosticar-fallos-windows.md): Correlacionar cierres con eventos y recursos antes de corregir; NO para aplicar ajustes masivos o atribuir causas solo por un código de error.
- [medir-termicas-por-etapas](skills/medir-termicas-por-etapas.md): Comparar temperatura y ventilación con muestras trazables; NO para forzar ventiladores o cargas sin sensores y límites comprobados.
- [registrar-android-acotado](skills/registrar-android-acotado.md): Capturar logs Android útiles sin dejar procesos abiertos; NO para registrar indefinidamente todo el contenido del dispositivo.

### Investigación y fuentes oficiales

- [verificar-fechas-oficiales](skills/verificar-fechas-oficiales.md): Comparar fechas institucionales con evidencia trazable; NO para estimar fechas ausentes usando años anteriores.

## Cómo usar la colección

1. Definí el objetivo y revisá el contexto del proyecto.
2. Consultá el índice y abrí las skills cuyo alcance coincida con la tarea.
3. Para que el modelo haga la selección, usá el [prompt de arranque](ARRANQUE.md): elige de cero a tres skills y descarta las demás.
4. Si el modelo no puede acceder al repositorio, compartí el índice y después únicamente las skills elegidas, o usá una copia local en `.agent-skills/`.

Descartar significa ignorar para la tarea actual; no borrar archivos. Las skills son guías de trabajo y no se instalan automáticamente.

## Validación automática

GitHub Actions valida cada push y pull request, y permite ejecutar la comprobación manualmente desde la pestaña Actions.

La validación comprueba enlaces de skills, duplicados, skills sin listar, coincidencia entre índices, contador del README y límite de 40 líneas por skill. Un error devuelve código 1.

Para validar el último commit local con PowerShell 7:

```powershell
./scripts/verificar-coleccion.ps1 -Repository . -Ref HEAD
```

El verificador inspecciona el commit indicado; guardar los cambios en un commit antes de ejecutarlo. Usar `-Ref origin/main` para revisar el remoto después de `git fetch origin`.
