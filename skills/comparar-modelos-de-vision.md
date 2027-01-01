# comparar-modelos-de-vision — Comparar sistemas visuales sin contaminar la evaluación final.

- Usarla al contrastar un clasificador con un modelo de visión y lenguaje.
- NO usarla para ajustar parámetros usando el conjunto reservado de evaluación.
- Paso 1: Fijar inventario de desarrollo, semilla, clases y protocolo antes de consultar modelos.
- Paso 2: Reservar sesiones independientes para la evaluación final y bloquear su uso durante ajustes.
- Paso 3: Comparar candidatos sobre el mismo inventario; registrar diferencias de preprocesamiento como parte del sistema.
- Paso 4: Enviar solo la imagen y consigna; excluir nombres de archivo y etiquetas verdaderas.
- Paso 5: Validar la respuesta contra un esquema cerrado; separar clase válida, rechazo, respuesta inválida y fallo técnico.
- Paso 6: Conservar respuestas originales y estado parcial; medir exactitud, rechazos y latencia con alcance explícito.
- Error común 1: Si una explicación sustituye la etiqueta exigida, contar respuesta inválida en vez de acierto.
- Error común 2: Si falla la red o inferencia, conservar el registro parcial sin contarlo como rechazo correcto.
- Error común 3: Si un conjunto ya sirvió para ajustar el sistema, tratarlo como desarrollo y reservar uno nuevo.
