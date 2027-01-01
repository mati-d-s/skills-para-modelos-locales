# probar-pipeline-con-mocks-offline — Validar pipelines modulares por CLI antes de consumir APIs externas.

- Usarla al construir o modificar pipelines de varios pasos que combinan generación local, archivos intermedios y proveedores externos.
- NO usarla para dar por probada una integración real de proveedor usando únicamente datos simulados.
- Paso 1: Separar cada etapa en un módulo ejecutable de forma independiente con entradas y salidas explícitas en disco.
- Paso 2: Incorporar flags de simulación offline (por ejemplo datos sintéticos y fallbacks determinísticos) para probar el flujo completo sin red ni cuotas.
- Paso 3: Exponer la selección de proveedor por CLI o entorno, manteniendo valores seguros por defecto y carga opcional de `.env` fuera del repositorio.
- Paso 4: Validar la salida de cada paso y el artefacto final con un script separado que compruebe esquema, tamaños, dimensiones, duración o formatos esperados.
- Paso 5: Registrar tiempo transcurrido por etapa y total, y devolver código de salida distinto de cero si falla cualquier verificación.
- Paso 6: Declarar claramente qué etapas corrieron con mocks y cuáles con proveedores reales antes de cerrar la tarea.
- Error común 1: Si una respuesta de modelo llega envuelta en bloques markdown, extraer y validar el JSON antes de pasarlo a la siguiente etapa.
- Error común 2: Si faltan herramientas opcionales de alineación o formato, aplicar un fallback explícito y registrarlo en el log sin fallar en silencio.
- Error común 3: Si un paso intermedio falla parcialmente, no sobrescribir artefactos válidos ni informar éxito global.
