# registrar-android-acotado — Capturar logs Android útiles sin dejar procesos abiertos.

- Usarla al diagnosticar una actualización o fallo reproducible con ADB.
- NO usarla para registrar indefinidamente todo el contenido del dispositivo.
- Paso 1: Confirmar dispositivo autorizado y seleccionar su identificador si hay varios.
- Paso 2: Definir buffers, etiquetas, nivel de detalle y ventana temporal según el síntoma.
- Paso 3: Iniciar la captura en un archivo local y reproducir el fallo una vez.
- Paso 4: Esperar con timeout; terminar el proceso al vencer y confirmar que finalizó.
- Paso 5: Revisar el intervalo del incidente y separar errores pertinentes de mensajes repetidos.
- Paso 6: Redactar identificadores y datos personales antes de compartir evidencia.
- Error común 1: Si ADB muestra varios dispositivos, exigir una selección explícita.
- Error común 2: Si el dispositivo se desconecta, marcar el registro como parcial.
- Error común 3: Si un filtro excluye el proceso que falla, ampliar etiquetas y repetir con una ventana acotada.
