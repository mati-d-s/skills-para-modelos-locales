# diagnosticar-fallos-windows — Correlacionar cierres con eventos y recursos antes de corregir.

- Usarla ante cierres de aplicaciones o juegos sin causa confirmada.
- NO usarla para aplicar ajustes masivos o atribuir causas solo por un código de error.
- Paso 1: Anotar hora del fallo, versión de aplicación y pasos de reproducción.
- Paso 2: Recolectar eventos y estado de memoria física, memoria comprometida, paginación y espacio libre.
- Paso 3: Identificar controladores, módulos implicados y configuración activa; registrar fallos de cada sonda por separado.
- Paso 4: Si hay un volcado autorizado, analizar excepción y módulo; tratar indicios de pila como hipótesis.
- Paso 5: Proponer un único cambio reversible respaldado por evidencia y guardar el estado anterior.
- Paso 6: Repetir el escenario y comparar eventos y recursos; distinguir mitigación de causa confirmada.
- Error común 1: Si una sonda requiere privilegios, marcarla como no disponible sin abortar el resto.
- Error común 2: Si no aparecen eventos, comprobar ventana horaria y fuente; evitar concluir ausencia de fallo.
- Error común 3: Si el archivo de paginación cambió, distinguir configuración persistida de la activa tras reiniciar.
