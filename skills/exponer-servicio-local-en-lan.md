# exponer-servicio-local-en-lan — Publicar una herramienta web local en la red privada con acceso temporal.

- Usarla al conectar un celular u otro equipo de la misma red local a un servidor de desarrollo o asistente que corre en la PC.
- NO usarla para exponer servicios a internet, abrir puertos en el router ni publicar contraseñas en repositorios.
- Paso 1: Leer puerto y credenciales locales desde un archivo de configuración excluido de Git; nunca incrustar secretos en el código.
- Paso 2: Detectar la IPv4 de la LAN siguiendo la ruta por defecto y descartar direcciones de loopback (`127.*`) o link-local (`169.254.*`).
- Paso 3: Comprobar quién ocupa el puerto y consultar el endpoint de estado autenticado; ante `401`, timeout o error, diagnosticar el proceso existente sin cerrarlo ni iniciar otra instancia.
- Paso 4: Iniciar el servidor solo tras confirmar que el puerto está libre; enlazarlo a la IP privada prevista y esperar disponibilidad con timeout; reutilizar un proceso existente únicamente si se verifica su identidad y estado.
- Paso 5: Generar un enlace de emparejamiento de un solo uso con expiración breve; ofrecer código QR opcional y conservar el enlace copiado como respaldo si falta la herramienta gráfica.
- Paso 6: Recordar que el firewall debe permitir el puerto solo en perfil de red privada y verificar acceso desde el dispositivo cliente.
- Error común 1: Si la PC cambió a perfil de red pública, el firewall bloqueará la conexión aunque el servidor esté escuchando.
- Error común 2: Si el enlace devuelve `401` o venció, generar uno nuevo en lugar de desactivar la autenticación.
- Error común 3: Si falta el generador de QR, imprimir el enlace directo para no bloquear el acceso.
