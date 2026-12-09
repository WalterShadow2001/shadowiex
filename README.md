# SHADOWIEX v16.0 - Professional PC Toolkit + Windows To Go

Herramienta profesional de mantenimiento para Windows 10/11, en espanol y 100% gratuita.
Diagnostico, reparacion, instalaciones, activacion, optimizacion, soporte para Chromebooks
y ahora tambien crea **Windows To Go**: un Windows completo que arranca desde un USB.

## Descarga

- **Pagina oficial (recomendada):** https://shadowiex.vercel.app
- Release directo: [Shadowiex.ps1 (v16.0)](https://github.com/WalterShadow2001/shadowiex/releases/latest/download/Shadowiex.ps1)

### Instalacion con una sola linea (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -Command "irm https://shadowiex.vercel.app/api/ps1 | iex"
```

O descarga `Shadowiex.ps1`, click derecho -> **Ejecutar con PowerShell** y acepta el permiso
de administrador (el programa se eleva solo).

## Modulos (8 pestanas)

| Pestana | Funcion |
|---|---|
| DIAGNOSTICO | Escaneo completo de hardware, temperatura, discos, red |
| REPARAR | SFC, DISM, CHKDSK, restablecer red, reparar Windows Update |
| INSTALAR | Programas via Winget/Chocolatey + Office C2R es-MX directo de Microsoft |
| WIN TO GO | **NUEVO v16.0**: crea Windows To Go en un USB (UEFI-GPT o BIOS-MBR) |
| CHROMEBOOK | Drivers coolstar.org, Easy Driver y Ninite para Chromebooks con Windows |
| ACTIVAR | MAS integrado: HWID, TSforge, Ohook, KMS (Windows y Office) |
| OPTIMIZAR | Tweaks de rendimiento, Chris Titus WinUtil, Optimizer |
| CONFIG | Herramientas de Windows, registro del programa, sitio oficial |

## Windows To Go (novedad v16.0)

El nuevo modulo WIN TO GO convierte un USB en un Windows 10/11 arrancable:

1. Conecta un USB de 32 GB o mas (USB 3.0 recomendado)
2. Selecciona tu ISO de Windows 10/11 (o descargala con Fido, servidores oficiales de Microsoft)
3. Un clic en CREAR: particiona, aplica la imagen con DISM (progreso real en %),
   crea el arranque con bcdboot y aplica ajustes de Windows To Go
   (PortableOperatingSystem + hibernacion desactivada)
4. Arranca cualquier PC desde el USB (menu F12/F9/ESC)

Compatible con Secure Boot en modo UEFI-GPT. Tambien ofrece modo BIOS-MBR para PCs antiguas.

## Requisitos

- Windows 10 u 11 (el Windows To Go creado corre en cualquier PC)
- Permisos de administrador (se solicitan automaticamente)
- Para Windows To Go: USB de 32 GB o mas + ISO de Windows 10/11

## Novedades de v16.0

- Nueva pestana **WINDOWS TO GO** completa
- Rediseno visual: tema oscuro indigo/cian, pestanas tipo pastilla, header con chips,
  tarjetas con acentos, botones con variantes de color
- Tarjeta SITIO OFICIAL en CONFIG (pagina web + GitHub)
- Pagina oficial de descargas con contador en tiempo real (Vercel + Turso):
  https://shadowiex.vercel.app

## Estructura del repositorio

```
Shadowiex.ps1                  Programa principal (v16.0)
SHADOWIEX_LOGO.png / .ico      Logo oficial
MAS_AIO.cmd                    Microsoft Activation Scripts (activacion offline)
TSforge_Activation.cmd         TSforge por separado
```

## Creditos

- Creado por **WDPN (WalterShadow2001)**
- MAS: https://github.com/massgravel/Microsoft-Activation-Scripts
- Fido (descarga de ISOs): https://github.com/pbatard/Fido
- Drivers Chromebook: https://coolstar.org
- Pagina web: https://shadowiex.vercel.app (repo: shadowiex-web)

SHADOWIEX no se afilia a Microsoft. Windows es marca registrada de Microsoft Corporation.
