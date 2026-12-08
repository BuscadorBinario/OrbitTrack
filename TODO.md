# OrbitTrack — objetivos para alojamiento permanente

## Sitio administrado, accesible de forma persistente — completado
- [x] Convertir OrbitTrack en un sitio web alojado de forma estable, no depender del servidor temporal del Sandbox ni del arranque en el equipo del usuario.
- [x] Conservar la interfaz OrbitTrack en español y su estética espacial azul noche con acentos cian; mantener la navegación y adaptación responsive.
- [x] Mantener un único backend Node/Express que entregue tanto la SPA como la API; el origen de la web hospedada debe llamar a su API integrada sin redirigir a localhost.

## Datos orbitales, dashboard y Live Tracking — conservado
- [x] El catálogo Starlink debe usar TLE públicos y NORAD IDs de su fuente; las posiciones deben indicarse como estimaciones SGP4, no telemetría.
- [x] El refresco de posiciones orbitales muestreadas ocurre cada 10 segundos a partir de TLE en caché, sin descargar los elementos orbitales con esa frecuencia.
- [x] El dashboard y Live Tracking presentan KPI, marcadores y objetos; los objetos matemáticos SIM se distinguen de las posiciones TLE/SGP4 reales.

## Meteorología demo y actualización transversal — conservado
- [x] La página Meteorología rota entre ubicaciones de demostración y cambia sus valores climáticos sintéticos automáticamente cada 10 segundos; esos datos se identifican como SIM, no como pronóstico ni como conexión Weather API.
- [x] La misma ubicación/escenario actualiza la etiqueta y el pin del mapa demo, panel meteorológico, escenario de atenuación, KPI y gráfica SIM, actividad y alertas locales.
- [x] La meteorología demo no se mezcla con mediciones ingresadas por el usuario, ni altera la procedencia o el significado de las posiciones SGP4.

## Analítica, atenuación, arquitectura y herramientas locales — conservado
- [x] Data & Analytics conserva separadas las métricas sintéticas, TLE públicos y mediciones ingresadas, y permite exportar las mediciones de usuario.
- [x] Atenuación por lluvia utiliza la tasa de lluvia demo y los parámetros de banda/geometría para un escenario didáctico; la pérdida IP ingresada por el usuario se muestra por separado y el resultado no se presenta como medición RF.
- [x] Arquitectura muestra los segmentos espacial, terrestre y de usuario; misiones y alertas locales son organizativas y no controlan satélites.
- [x] Ajustes muestra el estado real de API, catálogo TLE, Weather API y terminal Starlink, e incluye URL configurable del backend.

## Cierre y comprobación — verificado; publicación de esta revisión pendiente de autorización
- [ ] Guardar el estado entregado en el checkpoint canónico de Webdev, comprobar runtime y respuestas HTTP del sitio y sus rutas API, revisar diagnósticos y validar que las rutas desplegadas conservan las etiquetas de procedencia.
- [x] Hacer una revisión independiente de solo lectura del resultado completo y resolver cualquier defecto confirmado; no se encontraron defectos confirmados.


## Nuevas funciones solicitadas — implementadas
- [x] Crear misiones de análisis automáticamente a partir de los escenarios de la ubicación meteorológica demo; identificarlas como SIM/automáticas, limitar duplicados y no presentarlas como tareas operativas de Starlink.
- [x] Añadir a Meteorología un mapa esquemático con el marcador de la ubicación demo rotativa y su condición, temperatura, humedad, viento y lluvia; mantener visible que los valores son sintéticos y no una Weather API.
- [x] Generar automáticamente mediciones sintéticas cada 10 segundos y mostrarlas en el historial de Data & Analytics con procedencia `SIM · automática`, sin contarlas como pruebas ingresadas manualmente ni como telemetría real; conservar y distinguir las mediciones manuales.
- [x] Mantener las conexiones reales correctamente etiquetadas: API backend conectada; CelesTrak/TLE según consulta; Weather API no configurada y terminal Starlink no conectado, sin simular una conexión autorizada.
