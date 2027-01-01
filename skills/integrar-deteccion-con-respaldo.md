# integrar-deteccion-con-respaldo — Combinar un detector y reglas sin ocultar sus diferencias.

- Usarla en un MVP visual con modelo opcional y heurísticas explícitas.
- NO usarla para inferir conexiones o propiedades que la imagen no permite verificar.
- Paso 1: Definir un contrato común con etiqueta, caja, origen y puntuación de cada detección.
- Paso 2: Resolver el modelo desde configuración explícita y registrar qué archivo se eligió.
- Paso 3: Ejecutar el detector; si falla, registrar el motivo y activar solo el respaldo declarado.
- Paso 4: Mapear etiquetas al dominio y conservar el origen de las señales heurísticas.
- Paso 5: Mostrar cajas sobre la foto y distinguir puntuaciones de modelo de valores fijos.
- Paso 6: Probar modelo ausente, resultado vacío y fallo de inferencia; comunicar el alcance real.
- Error común 1: Si el modelo solicitado falla, evitar sustituirlo por otro silenciosamente.
- Error común 2: Si una heurística devuelve un valor fijo, evitar presentarlo como probabilidad aprendida.
- Error común 3: Si detectar un componente no prueba su conexión, limitar el resultado a objetos observados.
