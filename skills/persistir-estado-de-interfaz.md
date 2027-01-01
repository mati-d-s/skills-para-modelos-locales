# persistir-estado-de-interfaz — Conservar archivos y selección al recargar una interfaz de trabajo.

- Usarla en interfaces con varios archivos y estado durable.
- NO usarla para guardar datos importantes solo en memoria de componentes.
- Paso 1: Identificar la API de persistencia y los componentes admitidos por el entorno.
- Paso 2: Guardar referencias de archivos y selección activa con claves estables.
- Paso 3: Fusionar archivos entrantes por identidad estable sin duplicar los existentes.
- Paso 4: Validar que la selección corresponda a un archivo disponible antes de mostrarlo.
- Paso 5: Conservar la estructura útil al editar y usar la interfaz del anfitrión para acciones ya provistas.
- Paso 6: Probar recarga, segundo archivo, cambio de selección y archivo eliminado.
- Error común 1: Si dos archivos se llaman igual pero tienen rutas distintas, evitar fusionarlos por nombre.
- Error común 2: Si el archivo seleccionado desaparece, mostrar un estado recuperable y actualizar la selección.
- Error común 3: Si el anfitrión administra metadatos o runtime, evitar modificarlos como parte del diseño.
