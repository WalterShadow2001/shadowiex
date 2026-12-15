# SHADOWIEX v18.1 - Professional PC Toolkit (Portable)

Herramienta profesional de mantenimiento para Windows 10/11, en espanol y 100% gratuita.
Diagnostico, reparacion, instalaciones, activacion, optimizacion, soporte para Chromebooks
y **modo PORTABLE**: un solo `.exe` que funciona sin instalarse, desde el disco
o desde un USB, en cualquier PC.

## Descarga

- **Pagina oficial (recomendada):** https://shadowiex.vercel.app
- Ejecutable portable: [SHADOWIEX.exe (v18.1)](https://github.com/WalterShadow2001/shadowiex/releases/latest/download/SHADOWIEX.exe)
- Script de PowerShell: [Shadowiex.ps1 (v18.1)](https://github.com/WalterShadow2001/shadowiex/releases/latest/download/Shadowiex.ps1)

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

## Modulos (9 pestanas)

| Pestana | Funcion |
|---|---|
| DIAGNOSTICO | Escaneo completo de hardware, temperatura, discos, red |
| REPARAR | SFC, DISM, CHKDSK, restablecer red, reparar Windows Update |
| INSTALAR | Programas via Winget/Chocolatey + Office C2R es-MX directo de Microsoft |
| PORTABLE | Estado del modo portable, crear USB portable, descargar .exe |
| USB | Formateo, reparacion y recuperacion de memorias USB: diagnostico del "inserte/conecte el USB" aunque ya esta conectado, asignar letra, quitar solo lectura, CHKDSK, virus de accesos directos, rescate/copia, archivos borrados (Windows File Recovery), PhotoRec/TestDisk para RAW o particion perdida y formateo seguro exFAT/FAT32/NTFS |
| CHROMEBOOK | Drivers coolstar.org, motor nativo SHADOWIEX Drivers (catalogo Microsoft) y Ninite |
| ACTIVAR | MAS integrado AUTO-ACTUALIZABLE: HWID, TSforge, Ohook, KMS (Win/Office) |
| OPTIMIZAR | Tweaks de rendimiento, Chris Titus WinUtil, Optimizer |
| CONFIG | Herramientas de Windows, registro del programa, sitio oficial |

## Requisitos

- Windows 10 u 11
- Permisos de administrador (se solicitan automaticamente al abrir)

## Novedades de v18.1

- **Nueva pestana USB - formateo, reparacion y recuperacion**: detecta discos
  USB aunque el Explorador no los vea (sin letra, RAW, sin particion o
  reportando 0 bytes) y diagnostica en lenguaje simple por que Windows pide
  conectar/insertar el USB aunque ya esta conectado. Reparar sin borrar:
  asignar letra, quitar solo lectura (disco + registro WriteProtect),
  reescanear dispositivos, CHKDSK y limpieza del virus de accesos directos
  (desoculta carpetas, .lnk/autorun a cuarentena). Recuperar siempre a otra
  unidad: copia/rescate de todo lo legible, archivos borrados con Windows
  File Recovery y PhotoRec/TestDisk oficiales (descarga unica, portables)
  para RAW, formateados o particion perdida. Formateo exFAT/FAT32/NTFS
  rapido o completo, crea la particion si no existe, con doble confirmacion
  escrita. Seguridad: solo discos USB, nunca el disco de Windows.

## Novedades de v18.0

- **Ventana 100% redimensionable**: antes todo el contenido tenia un tamano fijo
  (1100 px) y al maximizar la ventana quedaba un enorme espacio muerto negro a
  la derecha, la franja de pestanas y la barra de estado cortadas a media
  ventana y la tarjeta RED del diagnostico parcialmente oculta. Ahora:
  - El area de pestanas, la franja de pestanas y la barra de estado ocupan
    TODO el ancho y alto de la ventana (TabControl con `Dock Fill`)
  - El sistema detectado (Windows 11 Pro...) y el chip MODO ADMIN siguen el
    borde derecho de la ventana (anclados con `Anchor Top,Right`)
  - DIAGNOSTICO: las 4 tarjetas (CPU / RAM / DISCO / RED) se reparten el
    ancho disponible y el cuadro de resultado se estira con la ventana
  - REPARAR, ACTIVAR y OPTIMIZAR: las tarjetas se distribuyen en columnas
    proporcionales al redimensionar
  - PORTABLE: la columna de la derecha (registro, ventajas, guia) sigue el
    borde de la ventana y las tarjetas ya no desbordan el panel
  - INSTALAR: columna izquierda fija y guia de descargas que se estira
- **"Creado por Walter D.P." visible en todas partes**: el credito existia en
  la barra de estado, pero con la combinacion `Spring + Alignment` de
  ToolStripStatusLabel, que **no se renderiza a escala de pantalla 125%** (bug
  conocido de WinForms), asi que en pantallas HD con escala el texto
  desaparecia. Ahora el credito aparece como item normal (visible a cualquier
  escala), como chip **CREADO POR WALTER DP** en el header de la ventana, en el
  splash grafico, en el banner de consola del `.ps1` y en la pestana CONFIG.
- **SDIO eliminado por completo**: pedido del usuario - si SHADOWIEX ya
  instala los drivers por si solo con su motor nativo (catalogo de Microsoft),
  el modulo SDIO (Snappy Driver Installer Origin) sobraba. Fuera tarjeta,
  motor de descarga, guia "PASO 4" y todas las referencias. La tarjeta de
  drivers de Chromebook (coolstar) se ensancha para ocupar el hueco.

## Novedades de v17.9

- **SHADOWIEX Drivers NATIVO**: motor propio integrado tipo "Driver Easy"
  pero 100% libre y sin programas de terceros. Escanea los dispositivos
  con drivers faltantes o con problemas, consulta el catalogo de drivers de
  Microsoft (Windows Update, donde publican todos los fabricantes: Intel,
  AMD, NVIDIA, Realtek...) y descarga e instala SOLO los drivers que el
  equipo necesita. Antes de tocar nada crea punto de restauracion y (si
  quieres) copia de seguridad de los drivers actuales con
  `pnputil /export-driver`; al final muestra el reporte antes/despues.
  Instalacion seleccionable driver a driver (ENTER = todos,
  numeros concretos, o N = ninguno) y reinicio solo si hace falta.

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
Shadowiex.ps1                  Programa principal (v18.1)
SHADOWIEX_LOGO.png / .ico      Logo oficial (icono del exe)
.github/workflows/build-exe.yml Compila SHADOWIEX.exe en cada release (GUI, sin consola)
MAS_AIO.cmd                    Microsoft Activation Scripts (activacion offline)
TSforge_Activation.cmd         TSforge por separado
```

## Creditos

- Creado por **Walter D.P. (WalterShadow2001)**
- MAS: https://github.com/massgravel/Microsoft-Activation-Scripts
- Drivers Chromebook: https://coolstar.org
- ps2exe (compilacion del exe portable): https://github.com/MScholtes/ps2exe
- Pagina web: https://shadowiex.vercel.app (repo: shadowiex-web)

SHADOWIEX no se afilia a Microsoft. Windows es marca registrada de Microsoft Corporation.
