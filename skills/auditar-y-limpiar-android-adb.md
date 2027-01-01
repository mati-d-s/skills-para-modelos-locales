# auditar-y-limpiar-android-adb — Auditar un dispositivo Android y aplicar limpieza reversible por ADB.

- Usarla al inventariar el estado o deshabilitar paquetes prescindibles en un Android propio con ADB autorizado.
- NO usarla si solo se necesitan logs de un fallo (usar registrar-android-acotado), ni para desinstalar paquetes de sistema, flashear, usar root o menús de fábrica.
- Paso 1: Verificar que haya un único dispositivo autorizado y comenzar con una auditoría de solo lectura (identidad, SDK, almacenamiento, RAM, batería, pantalla, red y lista de paquetes).
- Paso 2: Guardar respaldo local de `getprop`, paquetes totales, de terceros y ya deshabilitados antes del primer cambio.
- Paso 3: Antes de cambiar paquetes, verificar sus dependencias; si se cambia el launcher, comprobar primero que el alternativo sea el Home activo; omitir asistentes de configuración y componentes de red, entrada, tienda y sistema.
- Paso 4: Deshabilitar solo paquetes prescindibles previamente habilitados con `pm disable-user --user 0 <paquete>`, de a uno y en tandas pequeñas; registrar cada cambio para poder revertirlo.
- Paso 5: Comprobar funcionamiento tras cada tanda; ante fallos, restaurar solo los paquetes modificados con `pm enable --user 0 <paquete>` y verificar el estado original; detenerse ante rechazo del sistema.
- Paso 6: Al terminar, desactivar depuración USB/red, revocar autorizaciones, reiniciar y comprobar que el puerto ADB quede cerrado.
- Error común 1: Si una captura sale vacía sobre HDMI, TV en vivo o apps protegidas, no interpretarla como daño del equipo.
- Error común 2: Si un botón físico depende de un servicio de accesibilidad, pedir pulsación real en lugar de confiar en teclas inyectadas.
- Error común 3: Si un paquete tiene nombre ambiguo, inspeccionar `dumpsys package` y confirmar con la persona antes de tocarlo.
