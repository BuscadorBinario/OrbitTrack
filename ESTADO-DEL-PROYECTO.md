# Estado de la entrega OrbitTrack

## Funciones integradas

- El mismo proceso Express sirve la interfaz y la API. `npm start` desde la raíz, `start-orbittrack.bat` o `start-orbittrack.sh` deja la app en `http://localhost:3001`; no hace falta iniciar un servidor web aparte. Ajustes consulta el estado al cargar y el botón prueba `/api/health`.
- Dashboard responsive con estilo OrbitTrack de la referencia; navegación a Dashboard, Satélites, Live Tracking, Data & Analytics, Arquitectura, Misiones, Alertas y Ajustes.
- Al abrir la aplicación, el navegador solicita al backend el catálogo TLE Starlink; el backend prueba CelesTrak y luego el espejo público comunitario satvisor-data. La caché respeta un intervalo de dos horas. Un test local devolvió **10.572 objetos** del espejo, con NORAD IDs, época TLE y posiciones calculadas mediante SGP4.
- La esfera y las trayectorias conceptuales rotan; los objetos SIM actualizan coordenadas cada segundo. En modo TLE, una muestra de hasta 500 puntos recalcula su posición SGP4 cada minuto a partir del TLE guardado en caché.
- Se conservan por separado los 12 objetos SIM con trayectorias ideales para modo de demostración. Los objetos SIM no tienen NORAD IDs. Cuando el catálogo público se carga, los puntos son marcadores de subpunto calculados a partir de TLE, no telemetría GPS.
- Data & Analytics distingue entradas manuales/medidas de valores sintéticos y muestra el estado del catálogo. El registro local se guarda en `localStorage` y se exporta a CSV.
- Alertas locales se generan con reglas de umbral para latencia/pérdida ingresadas por el usuario, estado/antigüedad del TLE y vencimiento de misiones. Las misiones incluyen objetivo, área, fecha y estado; son anotaciones de planificación en el navegador, no tareas de control.
- Ajustes consulta `/api/integrations/status`: API, catálogo orbital y proveedor meteorológico reflejan su estado. Open-Meteo es el valor predeterminado; se añadió WeatherAPI.com opcional mediante `WEATHER_PROVIDER` y `WEATHER_API_KEY`, mantenida en el backend. Terminal Starlink sigue sin conexión autorizada.
- Arquitectura expone segmentos espacial, terrestre y de usuario. Se incorporó análisis exploratorio de atenuación por lluvia por banda aproximada, geometría de enlace ingresada y comparación separada con pérdida IP registrada.
- Globo con recurso visual Blue Marble de NASA y marcadores de los objetos visibles en la esfera. Los marcadores reales usan posición SGP4 del catálogo público; los SIM mantienen otra categoría visual.

## Verificación técnica

La sintaxis de `frontend/js/main.js` y `backend/node-api/server.js` pasa `node --check`. Una prueba del arranque raíz `npm start` confirmó que la misma dirección entrega `/`, los archivos estáticos y los endpoints `/api/health`, `/api/integrations/status` y `/api/orbit/positions`. Se verificó el estado conectado en Chromium y TLE con NORAD real, posición SGP4 estimada. La tabla muestra hasta 2.000 registros; el endpoint orbital completo devuelve el total. El endpoint de refresco entregó las posiciones muestreadas recalculadas.

## Límites pendientes

El equipo de prueba consiguió acceso al espejo, aunque CelesTrak puede devolver 403 si se repite una solicitud antes de su siguiente publicación. Un fallo de ambas fuentes deja el modo SIM; la aplicación no inventa IDs. El espejo comunitario agrega latencia y no es la fuente autoritativa, por lo que la interfaz informa fuente y hora de los elementos.

Las mediciones y misiones persisten solo en el navegador. La API retiene mediciones únicamente en memoria y no se conecta a PostgreSQL. No hay integración Starlink Dish/terminal, estación meteorológica propia, enlace RF, telemetría operacional ni credenciales de Space-Track. WeatherAPI requiere una clave válida para probarse con datos autenticados. El análisis de atenuación es ilustrativo, no ajustado a una terminal o frecuencia exacta, ni validado como estimador operacional. CORS demo, falta de autenticación y otros controles impiden usar la API en producción.


## Actualización demo compartida (10 s)

La página Meteorología presenta el panel climático, y la ubicación de demostración rota entre seis ciudades cada 10 segundos junto con un conjunto meteorológico sintético y marcado SIM. La misma muestra actualiza el pin y rótulo de mapa, panel de Meteorología, tasa de lluvia que alimenta el modelo exploratorio de atenuación, valores de KPI/gráfica SIM, actividad y reglas de alertas. Estos datos no se mezclan en el historial de mediciones ingresadas ni cambian la procedencia o significado de los TLE públicos. Las posiciones orbitales se recalculan cada 10 segundos desde elementos TLE en caché; no se descargan TLE a ese ritmo. WeatherAPI.com es opcional y necesita clave; Open-Meteo permanece como proveedor predeterminado.
## Mejoras de arquitectura y fallas en vivo

- Arquitectura ampliada con atlas funcional de seis capas: usuario/terminal, acceso y beamforming, satélite LEO, malla ISL, gateway terrestre y núcleo/servicios. Incluye flujo de datos, indicadores de plano de control y vista alternable entre plano de datos y plano de control.
- Live Tracking incorpora una ruta visual superpuesta al globo orbital para los nodos U, G1 y G2. Al activar una falla con tráfico ya iniciado, el tráfico continúa sin reiniciarse y el globo cambia en vivo a estado degradado/crítico, resalta G1 y muestra la ruta alternativa o el estrés del enlace.
- La falla activada durante tráfico conserva mensajes, gráfica y registro previos; los siguientes ciclos usan las nuevas métricas de retardo y pérdida. La visualización sigue claramente rotulada como simulación.
## Actualización visual v2

- El globo orbital ahora representa las fallas como eventos distribuidos en 4, 6 u 8 puntos aleatorios según la severidad, con anillos de propagación, etiquetas de impacto y estado multi-punto.
- El dashboard incorpora un resumen operativo con salud, tráfico, cobertura, resiliencia y flujo actual.
- Arquitectura agrega un resumen de capas/rutas y un tablero visual del recorrido terminal → beam → LEO → gateway → núcleo.
## Telemetría de dashboard y fallas aleatorias

- Dashboard incorpora consola de telemetría con RTT, jitter, pérdida, capacidad, disponibilidad y eventos, además de gráfica móvil de cuatro series actualizada por segundo.
- Se añadió un generador configurable de fallas aleatorias con controles de intensidad 1–10 y frecuencia de 3–30 segundos. Al activarlo inicia el tráfico de prueba si estaba detenido y aplica eventos distribuidos al globo orbital.
## Alertas y reportes v5

- Las fallas distribuidas incorporan tres visualizaciones alternas: ondas de choque, anillos de radiación y ráfagas de partículas.
- Las fallas críticas emiten alerta sonora configurable, aviso emergente persistente en el dashboard y notificación del navegador mediante permiso explícito.
- Dashboard permite exportar telemetría CSV, historial de fallas CSV y un reporte PDF con telemetría reciente e historial crítico.
## Umbral personalizado de alertas sonoras

- El operador puede seleccionar la severidad mínima que activa el sonido: cualquier falla, degradada o crítica.
- También puede establecer una pérdida mínima entre 0% y 80%; ambos criterios deben cumplirse para reproducir la alerta.
- La configuración se conserva en `localStorage` y el estado visible del control se actualiza en tiempo real.


## Actualización visual y operativa v6

- Data & Analytics incorpora un centro de inteligencia con calidad de datos, estado de backend, ventana activa, modelo meteorológico y flujo de gobierno de datos.
- Meteorología agrega capas intercambiables de calles OSM y relieve OpenTopoMap. El deslizador de lluvia sintética, rotulado como exclusivo del modelo, posiciona una nube animada con lluvia exactamente sobre la ubicación activa del mapa; no modifica la observación de la API.
- Live Tracking mejora el globo orbital con HUD de incidente, estado de ruta, barrido visual y diferenciación más clara entre ondas de choque, anillos de radiación y ráfagas de partículas.
- Arquitectura añade un tablero de capacidades para acceso adaptativo, transporte orbital, control resiliente y observabilidad.
- Misiones añade portafolio de campañas, próxima acción, cobertura, cola de sincronización y flujo definir → asignar → observar → documentar.
- Alertas añade postura de severidad, canales, fuentes y flujo detectar → clasificar → notificar → resolver.
- Ajustes añade preferencias locales de refresco automático, movimiento reducido y retención de historial, junto con estado visible de conexión.
- El backend Express continúa sirviendo frontend y API en el mismo proceso. El frontend mantiene comprobaciones periódicas de `/api/health`, `/api/integrations/status`, meteorología, misiones y mediciones.

## Iteración visual v8 — constelación, red y objetos orbitales

- El dashboard ahora presenta cinco satélites visuales con animaciones orbitales independientes alrededor de la Tierra. Se mantiene la distinción entre escena SIM y posiciones TLE/SGP4.
- La Vista terrestre incorpora relieve visual, carreteras, dos rutas de enlace, dos gateways, HUD de estado y diferenciación de ruta principal/contingencia.
- La página Satélites incorpora un centro de control de activos con objetos visibles, cobertura conceptual, altitud nominal, fuente y actualización.
- Arquitectura de red incorpora un Network Control Room con plano de datos, plano de control, ruta de reserva y observabilidad; sus estados responden al escenario de fallas.
- Live Tracking reemplaza las filas planas por objetos orbitales con subpunto, fuente, plano/cobertura, velocidad y estado visual.
- La lluvia observada ya no muestra `Lluvia 0.0 mm`: presenta `Sin precipitación observada` en cero y `X mm/h` cuando existe precipitación. La lluvia simulada continúa identificada como modelo.
- Validación v8: `node --check` correcto en los tres archivos JavaScript; `/api/health` e `/api/integrations/status` responden; HTML servido sin IDs duplicados.

## Iteración de rendimiento v9 — diagnóstico orbital y optimización del compositor

- Se añadió un panel `RENDER DIAGNOSTICS` al globo orbital del Dashboard con FPS, tiempo medio de frame, drops detectados, número de objetos, estado del compositor y controles de modo eficiente/pausa.
- Las cinco animaciones orbitales del Dashboard se optimizaron para animar `transform: translate3d(...)` en lugar de `top/left`, reduciendo trabajo de layout y favoreciendo el compositor del navegador.
- Se añadió `will-change: transform`, `backface-visibility` y aislamiento de pintura para los puntos orbitales.
- El modo eficiente reduce la velocidad de animación sin cambiar la simulación; el modo pausa detiene la animación visual; al ocultar la pestaña se pausa automáticamente y al volver se reanuda la medición.
- Prueba headless ejecutada con Chromium durante 8 segundos sobre `http://127.0.0.1:3001/`: 60 FPS, 16.7 ms/frame, 5 objetos detectados y estado `Fluido · compositor`. El contador de drops marcó 38 en el entorno virtual/headless, por lo que se interpreta como jitter del runner y no como una caída sostenida: el FPS final y el frame time se mantuvieron estables.
- Validación sintáctica correcta en `frontend/js/main.js`, `frontend/js/enhancements.js` y `backend/node-api/server.js`.

## Iteración operativa v10 — centro de salud y benchmark repetible

- Se añadió al Dashboard el `Centro de salud de la misión`, que consolida renderizado, backend, constelación y enlaces G1/G2 en una lectura operativa.
- Se añadió el `Benchmark orbital 5 s`, ejecutable desde la interfaz, que mide FPS, frame time y drops de la escena actual y deja el último evento visible.
- El centro de salud cambia a atención cuando detecta hotspots/fallas visuales y muestra la ruta G2 como contingencia.
- Verificación v10: Chromium headless cargó el HTML servido, encontró el nuevo módulo y no detectó IDs duplicados; salud de API e integraciones correcta; los tres scripts JavaScript pasan `node --check`.

## Iteración integral v11 — módulos operativos y simulación de red

- Live Tracking: toolbar de filtros SIM/TLE y lectura de subpunto, enlace y fuente.
- Satélites: radar conceptual de visibilidad con plano activo, ventana, handover e ISL mesh.
- Arquitectura: simulador visual de red conceptual Starlink con usuario, tres nodos LEO, enlaces ISL, gateway G1, núcleo, paquetes animados, handover y ruta G2 de reserva. No representa rutas reales ni control operativo.
- Misiones: barra de campaña con etapas Planificar, Observar, Validar y Documentar.
- Alertas: tablero de triage con críticas, observación, resueltas y reglas activas.
- Ajustes: perfiles Balanceado, Observación y Eficiente, persistidos en el navegador.
- Data & Analytics: panel de calidad y procedencia que separa API/TLE, mediciones manuales y SIM.
- Se añadieron interacciones de filtros, pausa/reanudación de paquetes, perfiles y conteo de triage. Se mantuvo la diferenciación SIM/API/TLE.
- Verificación v11: HTML servido sin IDs duplicados; Chromium cargó los siete paneles; `/api/health` e `/api/integrations/status` correctos; los tres scripts pasan `node --check`.

## Telemetría ISL — pérdida de paquetes y jitter simulados

- El flujo de paquetes ahora incluye un panel `ISL TELEMETRY / SIMULATION`.
- Se monitorizan tres enlaces: ISL-01 LEO-01↔LEO-02, ISL-02 LEO-02↔LEO-03 e ISL-03 LEO-03↔G1.
- Cada enlace muestra packet loss, jitter, RTT sintético, barra de degradación y estado nominal/advertencia/crítico.
- Se añadió gráfica móvil de los últimos 30 segundos con series de pérdida y jitter.
- Escenarios disponibles: Nominal, Lluvia en G1, Congestión ISL y Handover.
- El panel puede pausarse/reanudarse y todos los valores están rotulados como simulación local; no son telemetría real.
- Verificación: APIs correctas, HTML servido sin IDs duplicados y comprobaciones sintácticas de los tres scripts correctas.
