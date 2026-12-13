# SHADOWIEX v17.9 - Professional PC Toolkit (Portable)

Herramienta profesional de mantenimiento para Windows 10/11, en espanol y 100% gratuita.
Diagnostico, reparacion, instalaciones, activacion, optimizacion, soporte para Chromebooks
y **modo PORTABLE**: un solo `.exe` que funciona sin instalarse, desde el disco
o desde un USB, en cualquier PC.

## Descarga

- **Pagina oficial (recomendada):** https://shadowiex.vercel.app
- Ejecutable portable: [SHADOWIEX.exe (v17.9)](https://github.com/WalterShadow2001/shadowiex/releases/latest/download/SHADOWIEX.exe)
- Script de PowerShell: [Shadowiex.ps1 (v17.9)](https://github.com/WalterShadow2001/shadowiex/releases/latest/download/Shadowiex.ps1)

### Opcion 1 - Ejecutable portable (recomendada)

Descarga `SHADOWIEX.exe` y ejecutalo directamente: **no necesita instalacion**.
Se abre como un programa de verdad: ventana propia con **splash grafico**, sin consola
de PowerShell. Copialo a un USB y llevatelo a cualquier PC con Windows 10 u 11.

### Opcion 2 - Instalacion con una sola linea (PowerShell)

Abre PowerShell, pega esta linea y presiona Enter:

```powershell
irm is.gd/shadowiex | iex
```

URL completa equivalente (si prefieres no usar el enlace corto):

```powershell
irm https://shadowiex.vercel.app/api/ps1 | iex
```

O descarga `Shadowiex.ps1`, click derecho -> **Ejecutar con PowerShell** y acepta el permiso
de administrador (el programa se eleva solo).

## Modo portable (desde v17.0)

SHADOWIEX existe como **un solo ejecutable portable** compilado automaticamente
en cada release con [ps2exe](https://github.com/MScholtes/ps2exe):

- Sin instalacion: doble clic y listo, en cualquier PC
- Llevatelo en un USB: el propio programa incluye **CREAR USB PORTABLE**
- Cero rastros: registro y descargas van a la carpeta `SHADOWIEX_DATA` junto al exe
- Sin permisos permanentes: solo pide administrador al abrir (UAC)
- Icono propio y splash original
- Descarga del exe y creacion del USB directamente desde la pestana PORTABLE

## Modulos (8 pestanas)

| Pestana | Funcion |
|---|---|
| DIAGNOSTICO | Escaneo completo de hardware, temperatura, discos, red |
| REPARAR | SFC, DISM, CHKDSK, restablecer red, reparar Windows Update |
| INSTALAR | Programas via Winget/Chocolatey + Office C2R es-MX directo de Microsoft |
| PORTABLE | Estado del modo portable, crear USB portable, descargar .exe |
| CHROMEBOOK | Drivers coolstar.org, motor nativo SHADOWIEX Drivers (catalogo Microsoft), SDIO Snappy Driver Origin y Ninite |
| ACTIVAR | MAS integrado AUTO-ACTUALIZABLE: HWID, TSforge, Ohook, KMS (Win/Office) |
| OPTIMIZAR | Tweaks de rendimiento, Chris Titus WinUtil, Optimizer |
| CONFIG | Herramientas de Windows, registro del programa, sitio oficial |

## Requisitos

- Windows 10 u 11
- Permisos de administrador (se solicitan automaticamente al abrir)

## Novedades de v17.9

- **SHADOWIEX Drivers NATIVO**: motor propio integrado tipo "Driver Easy"
  pero 100% libre y sin programas de terceros. Escanea los dispositivos
  con drivers faltantes o con problemas, consulta el catalogo de drivers de
  Microsoft (Windows Update, donde publican todos los fabricantes: Intel,
  AMD, NVIDIA, Realtek...) y descarga e instala SOLO los drivers que el
  equipo necesita. Antes de tocar nada crea punto de restauracion y (si
  quieres) copia de seguridad de los drivers actuales con
  `pnputil /export-driver`; al final muestra el reporte antes/despues,
  re-escanea los dispositivos y sugiere SDIO para lo que Microsoft no
  publica. Instalacion seleccionable driver a driver (ENTER = todos,
  numeros concretos, o N = ninguno) y reinicio solo si hace falta.

## Novedades de v17.8

- **Driver Easy sustituido por SDIO (Snappy Driver Installer Origin)**: SDIO
  es 100% gratuito y open source (GPL): no necesita licencia, medicina ni
  activacion, y nunca deja de funcionar con las actualizaciones. El 1-CLICK
  desinstala Driver Easy si sigue instalado, detecta la ultima version
  publicada en la pagina oficial del autor (glenn.delahoy.com), descarga el
  ZIP oficial (verificando su firma SHA256 en la version conocida), lo extrae
  en una carpeta persistente y abre SDIO listo para buscar e instalar
  drivers oficiales de los fabricantes.
- **Sin dependencias de software de pago**: las funciones de Driver Easy Pro
  requieren licencia oficial; SDIO ofrece lo mismo (escanear, descargar e
  instalar drivers) de forma completamente libre y actualizada.

## Novedades de v17.7

- **Easy Driver 1-CLICK ahora si actualiza**: si ya tenias Driver Easy
  instalado, el instalador solo "reparaba" la instalacion y la version
  quedaba siempre igual. El 1-CLICK ahora cierra Easy Driver, DESINSTALA la
  version anterior, descarga la ultima version OFICIAL de drivereasy.com,
  instala en silencio, cierra la ventana que se abre al terminar y muestra
  la version instalada.
- **Fuente oficial del fabricante**: Driver Easy se descarga directamente de
  drivereasy.com (el fabricante publica siempre la version mas reciente en
  `DriverEasy_Setup.exe`). Se retiro la descarga de paquetes de terceros con
  parches no oficiales; para las funciones Pro se necesita una licencia
  oficial.

## Novedades de v17.6

- Easy Driver 1-CLICK: descarga multi-espejo con validacion de archivo y
  continuacion manual asistida (flujo reemplazado por completo en v17.7 por
  la actualizacion automatica desde la fuente oficial del fabricante).

## Novedades de v17.5

- **Indicador de progreso en TODAS las acciones**: mientras algo se ejecuta, la
  barra de estado muestra "EN PROCESO" con una barra animada (marquee) y el
  boton queda bloqueado; al terminar aparece un aviso flotante COMPLETADO o
  ERROR. Nunca mas dudas de si el programa esta trabajando o ya acabo.
- **Reparada la activacion MAS (massgrave)**: el repositorio oficial de MAS
  cambio de estructura y la URL que usaba SHADOWIEX daba **404** (por eso
  fallaba). Corregida a la ruta oficial nueva
  (`MAS/All-In-One-Version-KL/MAS_AIO.cmd`).
- **Soporte de los switches nuevos de MAS v3**: TSforge ahora se llama `/Z-`
  y KMS `/K-` (los viejos `/TSforge` y `/KMS` ya no hacian nada en la v3).
  SHADOWIEX los usa correctamente y mapea solos los viejos si la copia local
  es v2.x.
- **MAS se actualiza SOLO**: al abrir SHADOWIEX descarga automaticamente la
  ultima version de MAS_AIO.cmd (hoy v3.14) en segundo plano, con % de
  progreso en la barra de estado. Si no hay internet, usa la copia local o la
  cache anterior; y como ultimo recurso ofrece el modo ONLINE (iex).

## Novedades de v17.4

- **Fondo blanco detras del logo en todas partes**: la insignia blanca (placa
  redondeada con el escudo negro) que estreno el `.exe` ahora tambien en la
  pagina web y en la consola de PowerShell
- **Splash ASCII de consola renovado**: al ejecutar el `.ps1` el logo se talla
  sobre su placa blanca (antes era el escudo suelto en bloques, sin fondo)
- **Chips blancos en la GUI**: el splash grafico y el header muestran el logo
  sobre un chip blanco redondeado, incluso si cargan un logo externo de respaldo
- **Web oficial**: favicon y logos (nav + footer) usan la misma insignia del
  `.exe`; el logo oscuro ya no desaparece sobre el tema oscuro

## Novedades de v17.3

- **Corregido de raiz: dialogos "Aceptar" en cadena al abrir el .exe** - la causa real
  era que ps2exe no define `$ExecutablePath` (solo `$ScriptRoot`), asi que el exe
  ejecutaba el splash de consola: en modo `-noConsole` **cada `Write-Host` abre un
  MessageBox** (y cada `Write-Host ""` uno VACIO). El exe mostraba ~160 ventanas al
  abrir, una tras otra. Ahora el exe se detecta bien con `$ScriptRoot` y el splash
  de consola queda solo para el modo script
- **Write-Host anulado dentro del .exe**: ninguna funcion puede volver a abrir un
  dialogo por escribir en consola
- **Compilacion blindada**: el exe se compila con `noOutput` y `noError`; aunque
  ocurra un error interno, es imposible que vuelva a salir una ventana de error
- Deteccion portable corregida en el exe: carpeta `SHADOWIEX_DATA`, USB y elevacion
  funcionan con la ruta real del .exe (antes quedaban en `System32`)
- El splash grafico de ventana (logo + version + barra de carga) ahora SI se muestra
  en el exe (antes la deteccion rota lo saltaba)

## Novedades de v17.2

- **Corregido: ventanas de error en cadena al abrir el .exe** - ciertos calculos de
  geometria usaban `New-Object Tipo(a - b, c)` con el parentesis pegado; PowerShell los
  evalua como operaciones sobre arrays y lanzaban `op_Subtraction`/`op_Division` tras el
  splash (una ventana "Aceptar" tras otra). Ahora todas esas expresiones se calculan
  antes, en variables (15 sitios: tarjetas, titulos de seccion, barra de progreso del
  diagnostico, panel Ninite, guia Chromebook)
- El .exe ya no muestra ningun cuadro de error al iniciar ni durante el escaneo

## Novedades de v17.1

- **EXE como programa de verdad**: compilado ahora sin consola (`-noConsole`), abre
  directo su ventana grafica con un splash profesional (logo, version y barra de carga)
- Corregido: el exe ya no abre la ventana negra de PowerShell
- Corregido: la deteccion de unidades USB ya no imprime numeros (0 1 2 3 4) en consola
- Blindaje de los calculos de hardware (RAM/disco/CPU) contra errores `op_Subtraction`
- El splash de consola ASCII se mantiene solo para el modo script `.ps1`

## Novedades de v17.0

- **Modo PORTABLE**: SHADOWIEX.exe en un solo archivo, sin instalacion
- El .exe se compila automaticamente en cada release (GitHub Actions + ps2exe)
- Nueva pestana PORTABLE: estado, crear USB portable, descarga del ejecutable
- Carpeta de datos propia (`SHADOWIEX_DATA`): cero rastros en el equipo
- Descarga tambien disponible como script `Shadowiex.ps1` (sin cambios)

## Estructura del repositorio

```
Shadowiex.ps1                  Programa principal (v17.9)
SHADOWIEX_LOGO.png / .ico      Logo oficial (icono del exe)
.github/workflows/build-exe.yml Compila SHADOWIEX.exe en cada release (GUI, sin consola)
MAS_AIO.cmd                    Microsoft Activation Scripts (activacion offline)
TSforge_Activation.cmd         TSforge por separado
```

## Creditos

- Creado por **WDPN (WalterShadow2001)**
- MAS: https://github.com/massgravel/Microsoft-Activation-Scripts
- Drivers Chromebook: https://coolstar.org
- ps2exe (compilacion del exe portable): https://github.com/MScholtes/ps2exe
- Pagina web: https://shadowiex.vercel.app (repo: shadowiex-web)

SHADOWIEX no se afilia a Microsoft. Windows es marca registrada de Microsoft Corporation.
