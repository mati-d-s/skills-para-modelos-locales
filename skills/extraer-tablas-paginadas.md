# extraer-tablas-paginadas — Extraer listados web sin repetir ni omitir páginas.

- Usarla con un portal autorizado que muestra registros paginados.
- NO usarla para resolver CAPTCHA o eludir controles de acceso.
- Paso 1: Permitir el inicio de sesión manual y esperar a que el listado esté disponible.
- Paso 2: Validar selectores de tabla, filas y navegación sobre el DOM observado.
- Paso 3: Extraer encabezados y filas; registrar la clave de página y claves de registros.
- Paso 4: Avanzar y esperar un cambio verificable en la tabla antes de volver a extraer.
- Paso 5: Detener al faltar siguiente página, repetirse una firma o alcanzarse un límite de seguridad.
- Paso 6: Exportar con conteo de páginas, duplicados y estado completo o parcial; cerrar los recursos.
- Error común 1: Si aparece un CAPTCHA o vence la sesión, pausar y solicitar intervención manual.
- Error común 2: Si el botón siguiente no cambia el contenido, cortar el bucle y conservar el parcial.
- Error común 3: Si una tabla tiene una fila de vacío, evitar exportarla como registro.
