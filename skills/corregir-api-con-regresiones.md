# corregir-api-con-regresiones — Corregir endpoints con cambios acotados y evidencia de regresión.

- Usarla al resolver fallos de rutas, filtros o identificadores en una API existente.
- NO usarla para tratar un test placeholder o mocks como cobertura completa de integración.
- Paso 1: Leer las instrucciones del proyecto y reproducir el fallo con la suite disponible.
- Paso 2: Identificar ruta, middleware, controlador y operación de datos afectados.
- Paso 3: Conservar autorización y alcance del usuario al modificar filtros o consultas.
- Paso 4: Cambiar solo archivos necesarios; preservar tests y cambios previos.
- Paso 5: Verificar parámetros inválidos, entidad inexistente, error interno y camino exitoso.
- Paso 6: Ejecutar la suite después de la última edición y revisar el diff; declarar qué dependencias estuvieron simuladas.
- Error común 1: Si una ruta dinámica captura un nombre reservado, revisar el orden de rutas.
- Error común 2: Si el identificador tiene formato inválido, distinguirlo de un recurso válido inexistente.
- Error común 3: Si una búsqueda interpreta texto como expresión regular, validar y escapar según el contrato esperado.
