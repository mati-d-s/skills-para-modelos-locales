# construir-rag-con-evidencia — Responder desde documentos con recuperación verificable.

- Usarla al construir consultas sobre un corpus de documentos autorizado.
- NO usarla para completar especificaciones ausentes con conocimiento supuesto.
- Paso 1: Validar documentos y extraer texto conservando fuente y página por fragmento.
- Paso 2: Fijar tamaño y solapamiento de fragmentos en una configuración compartida.
- Paso 3: Aplicar los prefijos exigidos por el modelo de embeddings a documentos y consultas.
- Paso 4: Indexar y probar recuperación con preguntas cuya fuente correcta sea conocida.
- Paso 5: Entregar al generador contexto delimitado y exigir respuesta apoyada en él.
- Paso 6: Mostrar fuentes y declarar ausencia de evidencia; reconstruir el índice si cambia el modelo de embeddings.
- Error común 1: Si los embeddings son asimétricos, evitar omitir o intercambiar prefijos de consulta y pasaje.
- Error común 2: Si el PDF no tiene texto útil, marcar pendiente de extracción u OCR antes de indexar.
- Error común 3: Si dos documentos parecidos se confunden, revisar los fragmentos recuperados antes de cambiar el prompt.
