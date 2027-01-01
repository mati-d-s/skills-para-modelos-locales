# capturar-camara-http — Capturar imágenes HTTP y restablecer controles del dispositivo.

- Usarla con cámaras de red que exponen captura y controles documentados.
- NO usarla para adivinar endpoints o credenciales de dispositivos.
- Paso 1: Leer la URL desde configuración y normalizar su barra final.
- Paso 2: Configurar timeout y comprobar el estado HTTP de cada operación.
- Paso 3: Serializar cambios de control y captura para evitar interferencias entre clientes.
- Paso 4: Activar el control temporal solicitado, capturar y decodificar por completo la imagen.
- Paso 5: Restablecer el control en un bloque de limpieza incluso si falla la captura.
- Paso 6: Guardar con nombre único y devolver imagen y estado; cerrar conexiones y recursos.
- Error común 1: Si el servidor devuelve HTML con estado exitoso, rechazarlo al fallar la decodificación.
- Error común 2: Si dos capturas llegan juntas, usar exclusión mutua y nombres sin colisiones.
- Error común 3: Si falla el restablecimiento del control, informar el estado incierto del dispositivo.
