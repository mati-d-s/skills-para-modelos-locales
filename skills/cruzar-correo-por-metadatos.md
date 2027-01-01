# cruzar-correo-por-metadatos — Cruzar una tabla con actividad de correo exponiendo datos mínimos.

- Usarla para contar interacciones y obtener fechas por dirección.
- NO usarla para clasificar mensajes cuando se necesita interpretar su contenido.
- Paso 1: Confirmar casilla autorizada, intervalo temporal y columnas de entrada.
- Paso 2: Normalizar direcciones y separar inválidas, duplicadas y conflictos de identidad.
- Paso 3: Elegir el conector compatible con el cliente disponible y solicitar solo campos necesarios.
- Paso 4: Consultar recibidos y enviados según el proveedor; consolidar por identificador de mensaje.
- Paso 5: Devolver conteos, primera y última fecha y estado de consulta por registro.
- Paso 6: Probar con datos sintéticos antes de usar datos reales; excluir mensajes y credenciales de logs y exportaciones.
- Error común 1: Si el proveedor separa enviados de recibidos, consultar ambas carpetas antes de declarar cero interacciones.
- Error común 2: Si el cliente no ofrece automatización de escritorio, usar un conector autorizado compatible.
- Error común 3: Si falta acceso a una carpeta o hay truncamiento, marcar consulta incompleta.
