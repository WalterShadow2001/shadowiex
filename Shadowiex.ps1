<#
.SYNOPSIS
    SHADOWIEX v16.0 - Professional PC Toolkit
.DESCRIPTION
    Herramienta profesional de diagnostico, reparacion, instalacion y activacion.
    Integracion completa con MAS (iex online + offline).
    Descargas directas Office C2R (es-MX) y herramientas.
    Creacion de WINDOWS TO GO (Windows portatil en USB).
    8 pestanas: DIAGNOSTICO, REPARAR, INSTALAR, WIN TO GO, CHROMEBOOK, ACTIVAR, OPTIMIZAR, CONFIG
.NOTES
    Autor: WDPN (WalterShadow2001)
    Repositorio: github.com/WalterShadow2001/shadowiex
#>

# ============================================================================
#  SPLASH / CARGA EN CONSOLA
# ============================================================================
Add-Type -AssemblyName System.Drawing
Clear-Host

# Renderizar logo embebido como ASCII (desde PNG con canal alfa)
$SplashLines = @()
try {
    $pngBytes = [System.Convert]::FromBase64String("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")
    $ms = New-Object System.IO.MemoryStream(,$pngBytes)
    $bmp = New-Object System.Drawing.Bitmap($ms)
    for ($y = 0; $y -lt $bmp.Height; $y++) {
        $line = ""
        for ($x = 0; $x -lt $bmp.Width; $x++) {
            $px = $bmp.GetPixel($x, $y)
            # Usar canal alfa: opaco = bloque, transparente = espacio
            if ($px.A -gt 128) { $line += [char]0x2588 } else { $line += " " }
        }
        $SplashLines += $line
    }
    $bmp.Dispose(); $ms.Dispose()
} catch {}

foreach ($line in $SplashLines) {
    Write-Host $line -ForegroundColor White
}
Write-Host ""
Write-Host "  +===================================================+" -ForegroundColor DarkCyan
Write-Host "  |            S H A D O W I E X   v16.0              |" -ForegroundColor Cyan
Write-Host "  |    Professional PC Toolkit  +  Windows To Go       |" -ForegroundColor Gray
Write-Host "  +===================================================+" -ForegroundColor DarkCyan
Write-Host ""

$LoadSteps = @(
    @{Text = "  [1/7] Verificando privilegios de administrador...";     Color = "Cyan"},
    @{Text = "  [2/7] Cargando ensamblados de interfaz...";             Color = "Cyan"},
    @{Text = "  [3/7] Detectando hardware del sistema...";              Color = "Cyan"},
    @{Text = "  [4/7] Cargando enlaces de descarga...";                 Color = "Cyan"},
    @{Text = "  [5/7] Inicializando modulo WINDOWS TO GO...";           Color = "Cyan"},
    @{Text = "  [6/7] Buscando MAS_AIO.cmd...";                         Color = "Cyan"},
    @{Text = "  [7/7] Iniciando interfaz grafica...";                   Color = "Cyan"}
)

for ($i = 0; $i -lt $LoadSteps.Count; $i++) {
    Write-Host $LoadSteps[$i].Text -ForegroundColor $LoadSteps[$i].Color
    $pct = [math]::Round(($i + 1) / $LoadSteps.Count * 100)
    $bar = [string][char]0x2588 * [math]::Floor($pct / 5)
    $empty = [string][char]0x2591 * (20 - $bar.Length)
    Write-Host "        [$bar$empty] $pct%" -ForegroundColor DarkGray
    Start-Sleep -Milliseconds 400
}

Write-Host ""
Write-Host "  Todo listo. Abriendo SHADOWIEX..." -ForegroundColor Green
Start-Sleep -Milliseconds 600
Write-Host ""

# ============================================================================
#  ELEVACION A ADMINISTRADOR
# ============================================================================
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    $scriptPath = $MyInvocation.MyCommand.Path
    if ($scriptPath) {
        Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`"" -Verb RunAs
    } else {
        Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -Command `"irm n9.cl/shadowiex | iex`"" -Verb RunAs
    }
    exit
}

# ============================================================================
#  CARGAR ENSAMBLADOS
# ============================================================================
Add-Type -AssemblyName System.Windows.Forms

# ============================================================================
#  TEMA SHADOWIEX - FORMAL DARK
# ============================================================================
$Global:Theme = @{
    BG           = [System.Drawing.Color]::FromArgb(16, 18, 24)
    Surface      = [System.Drawing.Color]::FromArgb(24, 27, 35)
    SurfaceLight = [System.Drawing.Color]::FromArgb(33, 37, 48)
    SurfaceHover = [System.Drawing.Color]::FromArgb(43, 48, 62)
    Primary      = [System.Drawing.Color]::FromArgb(99, 91, 255)
    PrimaryHover = [System.Drawing.Color]::FromArgb(122, 115, 255)
    Secondary    = [System.Drawing.Color]::FromArgb(38, 43, 56)
    Accent       = [System.Drawing.Color]::FromArgb(34, 211, 238)
    Success      = [System.Drawing.Color]::FromArgb(52, 211, 153)
    Warning      = [System.Drawing.Color]::FromArgb(251, 191, 36)
    Danger       = [System.Drawing.Color]::FromArgb(248, 113, 113)
    Info         = [System.Drawing.Color]::FromArgb(96, 165, 250)
    TextMain     = [System.Drawing.Color]::FromArgb(233, 236, 244)
    TextMuted    = [System.Drawing.Color]::FromArgb(148, 156, 173)
    TextDim      = [System.Drawing.Color]::FromArgb(94, 101, 116)
    Border       = [System.Drawing.Color]::FromArgb(45, 50, 62)
    Highlight    = [System.Drawing.Color]::FromArgb(129, 140, 248)
}

$Global:Fonts = @{
    Title   = New-Object System.Drawing.Font("Segoe UI", 20, [System.Drawing.FontStyle]::Bold)
    Header  = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
    Normal  = New-Object System.Drawing.Font("Segoe UI", 9)
    Small   = New-Object System.Drawing.Font("Segoe UI", 8)
    Button  = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    Mono    = New-Object System.Drawing.Font("Consolas", 9)
}

# ============================================================================
#  DIRECTORIOS Y UTILIDADES
# ============================================================================
$Global:ScriptDir = $null
try { $Global:ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path } catch {}
if (-not $Global:ScriptDir) { $Global:ScriptDir = (Get-Location).Path }

$Global:LogFile = Join-Path $env:TEMP "SHADOWIEX_log.txt"

# Icono ICO (el splash ya lo extrajo a TEMP)
$Global:IconPath = $null
$cachedIco = Join-Path $env:TEMP "SHADOWIEX_LOGO.ico"
$localIco = Join-Path $Global:ScriptDir "SHADOWIEX_LOGO.ico"
if (Test-Path $localIco) {
    $Global:IconPath = $localIco
} elseif (Test-Path $cachedIco) {
    $Global:IconPath = $cachedIco
}

# Logo PNG - descargar desde GitHub si no existe (cache en TEMP)
$Global:LogoPath = $null
$localLogo = Join-Path $Global:ScriptDir "SHADOWIEX_LOGO.png"
$cachedLogo = Join-Path $env:TEMP "SHADOWIEX_LOGO.png"
if (Test-Path $localLogo) {
    $Global:LogoPath = $localLogo
} elseif (Test-Path $cachedLogo) {
    $Global:LogoPath = $cachedLogo
} else {
    try {
        [Net.ServicePointManager]::SecurityProtocol = 3072
        (New-Object System.Net.WebClient).DownloadFile("https://raw.githubusercontent.com/WalterShadow2001/shadowiex/main/SHADOWIEX_LOGO.png", $cachedLogo)
        if (Test-Path $cachedLogo) { $Global:LogoPath = $cachedLogo }
    } catch {}
}


# Tooltip global
$Global:ToolTip = New-Object System.Windows.Forms.ToolTip
$Global:ToolTip.InitialDelay = 300
$Global:ToolTip.ReshowDelay = 100
$Global:ToolTip.BackColor = [System.Drawing.Color]::FromArgb(16, 16, 22)
$Global:ToolTip.ForeColor = [System.Drawing.Color]::FromArgb(241, 245, 249)
$Global:ToolTip.IsBalloon = $false

function Write-Log {
    param([string]$Message)
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "[$ts] $Message" | Out-File $Global:LogFile -Append
}

# ============================================================================
#  MAS - BUSQUEDA Y DESPLIEGUE
# ============================================================================
$Global:MAS_File = $null

function Find-MAS {
    if ($Global:MAS_File -and (Test-Path $Global:MAS_File) -and (Get-Item $Global:MAS_File).Length -gt 1KB) { return $Global:MAS_File }
    $searchPaths = @()
    try {
        $sd = $Global:ScriptDir
        if ($sd) {
            $searchPaths += Join-Path $sd "MAS_AIO.cmd"
            $searchPaths += Join-Path $sd "Microsoft-Activation-Scripts-master\MAS\Separate-Files-Version\Activators\MAS_AIO.cmd"
        }
    } catch {}
    $searchPaths += ".\MAS_AIO.cmd"
    try { $searchPaths += Join-Path ([Environment]::GetFolderPath("Desktop")) "MAS_AIO.cmd" } catch {}
    try { $searchPaths += Join-Path $env:USERPROFILE "Downloads\MAS_AIO.cmd" } catch {}
    foreach ($p in $searchPaths) {
        if ($p -and (Test-Path $p) -and (Get-Item $p).Length -gt 1KB) { $Global:MAS_File = $p; return $p }
    }
    return $null
}

function Deploy-MAS {
    $masPath = Find-MAS
    if ($masPath) { Update-Status "MAS encontrado: $(Split-Path $masPath -Leaf)" "success"; return $masPath }
    $R = [System.Windows.Forms.MessageBox]::Show(
        "No se encontro MAS_AIO.cmd`n`nDeseas descargarlo desde GitHub?`n(Requiere conexion a internet)",
        "SHADOWIEX", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question
    )
    if ($R -eq [System.Windows.Forms.MessageBoxButtons]::Yes) {
        Update-Status "Descargando MAS..."
        try {
            $url = "https://raw.githubusercontent.com/massgravel/Microsoft-Activation-Scripts/master/MAS/Separate-Files-Version/Activators/MAS_AIO.cmd"
            $dest = Join-Path $env:TEMP "SHADOWIEX_MAS.cmd"
            # Borrar archivo viejo si existe (evita usar archivo corrupto cacheado)
            if (Test-Path $dest) { Remove-Item -Force $dest }
            [Net.ServicePointManager]::SecurityProtocol = 3072
            (New-Object System.Net.WebClient).DownloadFile($url, $dest)
            # Verificar que el archivo se descargo correctamente (>1KB)
            if ((Test-Path $dest) -and (Get-Item $dest).Length -gt 1KB) {
                $Global:MAS_File = $dest
                Update-Status "MAS descargado ($( [math]::Round((Get-Item $dest).Length/1KB, 1) ) KB)" "success"
                Write-Log "MAS descargado a $dest"
                return $dest
            } else {
                Update-Status "Error: descarga incompleta o fallida" "error"
                Write-Log "Error: MAS descarga incompleta"
                if (Test-Path $dest) { Remove-Item -Force $dest }
                return $null
            }
        } catch { Update-Status "Error descargando MAS: $_" "error"; return $null }
    }
    return $null
}

function Invoke-MASInteractive { $f = Deploy-MAS; if ($f) { Start-Process "cmd.exe" -ArgumentList "/c `"$f`"" -Verb RunAs } }
function Invoke-MAS_HWID      { $f = Deploy-MAS; if ($f) {
    $tmpScript = Join-Path $env:TEMP "SHADOWIEX_RunMAS.cmd"
    "@echo off & chcp 65001 >nul & call `"$f`" /HWID & pause" | Out-File $tmpScript -Encoding ASCII -Force
    Start-Process "cmd.exe" -ArgumentList "/c `"$tmpScript`"" -Verb RunAs
}}
function Invoke-MAS_TSforge   { $f = Deploy-MAS; if ($f) {
    $tmpScript = Join-Path $env:TEMP "SHADOWIEX_RunMAS.cmd"
    "@echo off & chcp 65001 >nul & call `"$f`" /TSforge & pause" | Out-File $tmpScript -Encoding ASCII -Force
    Start-Process "cmd.exe" -ArgumentList "/c `"$tmpScript`"" -Verb RunAs
}}
function Invoke-MAS_Ohook     { $f = Deploy-MAS; if ($f) {
    $tmpScript = Join-Path $env:TEMP "SHADOWIEX_RunMAS.cmd"
    "@echo off & chcp 65001 >nul & call `"$f`" /Ohook & pause" | Out-File $tmpScript -Encoding ASCII -Force
    Start-Process "cmd.exe" -ArgumentList "/c `"$tmpScript`"" -Verb RunAs
}}
function Invoke-MAS_KMS       { $f = Deploy-MAS; if ($f) {
    $tmpScript = Join-Path $env:TEMP "SHADOWIEX_RunMAS.cmd"
    "@echo off & chcp 65001 >nul & call `"$f`" /KMS & pause" | Out-File $tmpScript -Encoding ASCII -Force
    Start-Process "cmd.exe" -ArgumentList "/c `"$tmpScript`"" -Verb RunAs
}}

function Invoke-MAS_iex {
    Update-Status "Ejecutando MAS via iex (online)..."
    try {
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "irm https://get.activated.win | iex"' -Verb RunAs
        Update-Status "MAS iex lanzado" "success"
    } catch { Update-Status "Error lanzando MAS iex" "error" }
}

# ============================================================================
#  COMPONENTES DE UI
# ============================================================================

# Helper: construir un GraphicsPath de rectangulo redondeado
function New-RoundedRectPath {
    param([single]$X, [single]$Y, [single]$W, [single]$H, [int]$Radius = 8)
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $Radius * 2
    $path.AddArc($X, $Y, $d, $d, 180, 90)
    $path.AddArc($X + $W - $d, $Y, $d, $d, 270, 90)
    $path.AddArc($X + $W - $d, $Y + $H - $d, $d, $d, 0, 90)
    $path.AddArc($X, $Y + $H - $d, $d, $d, 90, 90)
    $path.CloseFigure()
    return $path
}

# Helper: aplicar bordes redondeados a un control
function Set-RoundedRegion {
    param($Control, [int]$Radius = 8)
    $W = $Control.Width; $H = $Control.Height; $R = $Radius
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $path.AddArc(0, 0, $R, $R, 180, 90)
    $path.AddArc($W - $R, 0, $R, $R, 270, 90)
    $path.AddArc($W - $R, $H - $R, $R, $R, 0, 90)
    $path.AddArc(0, $H - $R, $R, $R, 90, 90)
    $path.CloseFigure()
    $Control.Region = New-Object System.Drawing.Region($path)
}

function New-Btn {
    param(
        [string]$Text, [int]$X, [int]$Y, [int]$W = 200, [int]$H = 38,
        [string]$Color = "Primary", [scriptblock]$Action = $null,
        [string]$Tooltip = ""
    )
    $Btn = New-Object System.Windows.Forms.Button
    $Btn.Text = $Text
    $Btn.Location = New-Object System.Drawing.Point($X, $Y)
    $Btn.Size = New-Object System.Drawing.Size($W, $H)
    $c = if ($Global:Theme.ContainsKey($Color)) { $Global:Theme[$Color] } else { $Global:Theme.Primary }
    $Btn.BackColor = $c
    $lum = (0.2126 * $c.R + 0.7152 * $c.G + 0.0722 * $c.B) / 255.0
    $Btn.ForeColor = if ($lum -gt 0.6) { [System.Drawing.Color]::FromArgb(18, 20, 26) } else { [System.Drawing.Color]::White }
    $Btn.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $Btn.Font = $Global:Fonts.Button
    $Btn.Cursor = [System.Windows.Forms.Cursors]::Hand
    $Btn.FlatAppearance.BorderSize = 0
    $Btn.FlatAppearance.MouseOverBackColor = [System.Windows.Forms.ControlPaint]::Light($c, 0.12)
    $Btn.FlatAppearance.MouseDownBackColor = [System.Windows.Forms.ControlPaint]::Dark($c, 0.05)
    if ($Tooltip -ne "") { $Global:ToolTip.SetToolTip($Btn, $Tooltip) }
    if ($Action) { $Btn.Add_Click($Action) }
    Set-RoundedRegion -Control $Btn -Radius 6
    return $Btn
}

function New-Card {
    param([int]$X, [int]$Y, [int]$W = 240, [int]$H = 100, [string]$Accent = "")
    $Card = New-Object System.Windows.Forms.Panel
    $Card.Location = New-Object System.Drawing.Point($X, $Y)
    $Card.Size = New-Object System.Drawing.Size($W, $H)
    $Card.BackColor = $Global:Theme.Surface
    if ($Accent -ne "" -and $Global:Theme.ContainsKey($Accent)) {
        $Strip = New-Object System.Windows.Forms.Panel
        $Strip.Location = New-Object System.Drawing.Point(0, 10)
        $Strip.Size = New-Object System.Drawing.Size(4, $H - 20)
        $Strip.BackColor = $Global:Theme[$Accent]
        $Card.Controls.Add($Strip)
    }
    $Card.Add_Paint({
        param($s, $e)
        try {
            $pen = New-Object System.Drawing.Pen($Global:Theme.Border, 1)
            $gp = New-RoundedRectPath 1 1 ($s.Width - 2) ($s.Height - 2) 7
            try { $e.Graphics.DrawPath($pen, $gp) } finally { $gp.Dispose() }
            $pen.Dispose()
        } catch {}
    })
    Set-RoundedRegion -Control $Card -Radius 8
    return $Card
}

function New-SectionTitle {
    param([string]$Text, [int]$X, [int]$Y, [int]$W = 400)
    $P = New-Object System.Windows.Forms.Panel
    $P.Location = New-Object System.Drawing.Point($X, $Y)
    $P.Size = New-Object System.Drawing.Size($W, 24)
    $P.BackColor = [System.Drawing.Color]::Transparent
    $Bar = New-Object System.Windows.Forms.Panel
    $Bar.Location = New-Object System.Drawing.Point(0, 5)
    $Bar.Size = New-Object System.Drawing.Size(4, 15)
    $Bar.BackColor = $Global:Theme.Accent
    $P.Controls.Add($Bar)
    $L = New-Object System.Windows.Forms.Label
    $L.Text = $Text
    $L.Location = New-Object System.Drawing.Point(12, 0)
    $L.Size = New-Object System.Drawing.Size($W - 12, 24)
    $L.Font = $Global:Fonts.Header
    $L.ForeColor = $Global:Theme.Highlight
    $P.Controls.Add($L)
    return $P
}

function New-DescLabel {
    param([string]$Text, [int]$X, [int]$Y, [int]$W = 220, [int]$H = 20)
    $L = New-Object System.Windows.Forms.Label
    $L.Text = $Text
    $L.Location = New-Object System.Drawing.Point($X, $Y)
    $L.Size = New-Object System.Drawing.Size($W, $H)
    $L.Font = $Global:Fonts.Small
    $L.ForeColor = $Global:Theme.TextMuted
    return $L
}

function Add-InfoRow {
    param(
        [System.Windows.Forms.Control]$Parent,
        [string]$Label, [string]$Value,
        [int]$X, [int]$Y,
        [int]$LabelW = 140, [int]$ValueW = 350,
        $ValueColor = $null
    )
    $Lbl = New-Object System.Windows.Forms.Label
    $Lbl.Text = $Label
    $Lbl.Location = New-Object System.Drawing.Point([int]$X, [int]$Y)
    $Lbl.Size = New-Object System.Drawing.Size($LabelW, 20)
    $Lbl.Font = $Global:Fonts.Normal
    $Lbl.ForeColor = $Global:Theme.TextMuted
    $Parent.Controls.Add($Lbl)

    $Val = New-Object System.Windows.Forms.Label
    $Val.Text = $Value
    $xPos = [int]$X + [int]$LabelW
    $Val.Location = New-Object System.Drawing.Point($xPos, [int]$Y)
    $Val.Size = New-Object System.Drawing.Size($ValueW, 20)
    $Val.Font = $Global:Fonts.Normal
    if ($ValueColor -ne $null -and $ValueColor -is [System.Drawing.Color]) {
        $Val.ForeColor = $ValueColor
    } else {
        $Val.ForeColor = $Global:Theme.TextMain
    }
    $Parent.Controls.Add($Val)
}

function Update-Status {
    param([string]$Text, [string]$Type = "info")
    $Color = switch ($Type) {
        "success" { $Global:Theme.Success }
        "error"   { $Global:Theme.Danger }
        "warning" { $Global:Theme.Warning }
        default   { $Global:Theme.TextMuted }
    }
    if ($Global:StatusLabel) {
        $Global:StatusLabel.Text = "  $Text"
        $Global:StatusLabel.ForeColor = $Color
    }
    [System.Windows.Forms.Application]::DoEvents()
}

function Test-Winget { try { $null = winget --version 2>$null; return $true } catch { return $false } }
function Test-Choco  { try { $null = choco --version 2>$null; return $true } catch { return $false } }
function Test-ChocoDir { Test-Path 'C:\ProgramData\chocolatey' }

# Mapa de IDs winget -> nombre de paquete en Chocolatey.
# Chocolatey usa nombres distintos (normalmente en minusculas, sin el prefijo del publisher),
# por lo que no podemos reusar el ID de winget directamente al hacer fallback.
# NOTA: WhatsApp NO existe como paquete oficial en Chocolatey (solo wrappers de terceros),
# por eso no aparece aqui. Se instala via Microsoft Store con el ID 9NKSQGP7F2NH.
$Global:ChocoIDMap = @{
    "Google.Chrome"                          = "googlechrome"
    "Mozilla.Firefox"                        = "firefox"
    "Opera.Opera"                            = "opera"
    "Microsoft.Edge"                         = "microsoft-edge"
    "BraveSoftware.BraveBrowser"             = "brave"
    "Git.Git"                                = "git"
    "GitHub.GitHubDesktop"                   = "github-desktop"
    "Microsoft.VisualStudioCode"             = "vscode"
    "Notepad++.Notepad++"                    = "notepadplusplus"
    "Python.Python.3.12"                     = "python312"
    "VideoLAN.VLC"                           = "vlc"
    "GIMP.GIMP"                              = "gimp"
    "Spotify.Spotify"                        = "spotify"
    "OBSProject.OBSStudio"                   = "obs-studio"
    "Discord.Discord"                        = "discord"
    "Telegram.TelegramDesktop"               = "telegram"
    "Zoom.Zoom"                              = "zoom"
    "7zip.7zip"                              = "7zip"
    "RARLab.WinRAR"                          = "winrar"
    "Microsoft.PowerToys"                    = "powertoys"
    "voidtools.Everything"                   = "everything"
    "LibreOffice.LibreOffice"                = "libreoffice-fresh"
    "PDF24.PDF24Creator"                     = "pdf24"
    "SumatraPDF.SumatraPDF"                  = "sumatrapdf"
    "Malwarebytes.Malwarebytes"              = "malwarebytes"
    "Microsoft.VCRedist.2015+.x64"           = "vcredist140"
    "Microsoft.VCRedist.2015+.x86"           = "vcredist140"
    "Microsoft.DotNet.DesktopRuntime.8"      = "dotnet-8.0-desktopruntime"
}

# Tercer fallback: si ni winget ni choco funcionan, abrir la pagina oficial de descarga.
# Para apps que no tienen paquete oficial en ningun gestor (p.ej. WhatsApp en choco).
$Global:WebFallbackMap = @{
    "9NKSQGP7F2NH"                           = "https://www.whatsapp.com/download"
}

function Get-ChocoID($WingetID) {
    if ($Global:ChocoIDMap.ContainsKey($WingetID)) { return $Global:ChocoIDMap[$WingetID] }
    return $null
}

function Get-WebFallback($AppID) {
    if ($Global:WebFallbackMap.ContainsKey($AppID)) { return $Global:WebFallbackMap[$AppID] }
    return $null
}

# Detecta si un ID corresponde a Microsoft Store (Store IDs son alfanumericos
# en mayusculas de ~10-14 chars, sin punto). En ese caso winget requiere --source msstore.
function Test-IsStoreID($AppID) {
    return ($AppID -match '^[A-Z0-9]{10,}$')
}

# ============================================================================
#  FORMULARIO PRINCIPAL
# ============================================================================
$Global:Form = New-Object System.Windows.Forms.Form
$Global:Form.Text = "SHADOWIEX v16.0"
$Global:Form.Size = New-Object System.Drawing.Size(1100, 750)
$Global:Form.StartPosition = "CenterScreen"
$Global:Form.BackColor = $Global:Theme.BG
$Global:Form.ForeColor = $Global:Theme.TextMain
$Global:Form.MinimumSize = New-Object System.Drawing.Size(950, 650)
try {
    if ($Global:IconPath -and (Test-Path $Global:IconPath)) {
        $Global:Form.Icon = New-Object System.Drawing.Icon($Global:IconPath)
    }
} catch {}

# ============================================================================
#  HEADER
# ============================================================================
$HeaderPanel = New-Object System.Windows.Forms.Panel
$HeaderPanel.Dock = [System.Windows.Forms.DockStyle]::Top
$HeaderPanel.Height = 64
$HeaderPanel.BackColor = $Global:Theme.Surface
$Global:Form.Controls.Add($HeaderPanel)

# Linea de acento inferior del header
$HeaderAccent = New-Object System.Windows.Forms.Panel
$HeaderAccent.Dock = [System.Windows.Forms.DockStyle]::Bottom
$HeaderAccent.Height = 2
$HeaderAccent.BackColor = $Global:Theme.Primary
$HeaderPanel.Controls.Add($HeaderAccent)

# Logo PNG in header
$LogoPB = New-Object System.Windows.Forms.PictureBox
$LogoPB.Location = New-Object System.Drawing.Point(16, 10)
$LogoPB.Size = New-Object System.Drawing.Size(44, 44)
$LogoPB.SizeMode = [System.Windows.Forms.PictureBoxSizeMode]::Zoom
$LogoPB.BackColor = [System.Drawing.Color]::Transparent
try {
    if ($Global:LogoPath -and (Test-Path $Global:LogoPath)) {
        $LogoPB.Image = New-Object System.Drawing.Bitmap($Global:LogoPath)
    }
} catch {}
$HeaderPanel.Controls.Add($LogoPB)

$TitleLabel = New-Object System.Windows.Forms.Label
$TitleLabel.Text = "SHADOWIEX"
$TitleLabel.Location = New-Object System.Drawing.Point(70, 10)
$TitleLabel.Size = New-Object System.Drawing.Size(220, 42)
$TitleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 21, [System.Drawing.FontStyle]::Bold)
$TitleLabel.ForeColor = $Global:Theme.TextMain
$HeaderPanel.Controls.Add($TitleLabel)

# Chip de version
$VersionChip = New-Object System.Windows.Forms.Panel
$VersionChip.Location = New-Object System.Drawing.Point(296, 22)
$VersionChip.Size = New-Object System.Drawing.Size(106, 24)
$VersionChip.BackColor = $Global:Theme.Primary
Set-RoundedRegion -Control $VersionChip -Radius 12
$HeaderPanel.Controls.Add($VersionChip)
$VersionChip.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "v16.0 PRO"; Location = New-Object System.Drawing.Point(0, 4); Size = New-Object System.Drawing.Size(106, 16)
    Font = $Global:Fonts.Small; ForeColor = [System.Drawing.Color]::White; TextAlign = [System.Drawing.ContentAlignment]::TopCenter
}))

# Chip Windows To Go
$WtgChip = New-Object System.Windows.Forms.Panel
$WtgChip.Location = New-Object System.Drawing.Point(412, 22)
$WtgChip.Size = New-Object System.Drawing.Size(152, 24)
$WtgChip.BackColor = $Global:Theme.SurfaceLight
Set-RoundedRegion -Control $WtgChip -Radius 12
$HeaderPanel.Controls.Add($WtgChip)
$WtgChip.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "+ WINDOWS TO GO"; Location = New-Object System.Drawing.Point(0, 4); Size = New-Object System.Drawing.Size(152, 16)
    Font = $Global:Fonts.Small; ForeColor = $Global:Theme.Accent; TextAlign = [System.Drawing.ContentAlignment]::TopCenter
}))

$OSInfo = (Get-CimInstance Win32_OperatingSystem).Caption
$SysLabel = New-Object System.Windows.Forms.Label
$SysLabel.Text = $OSInfo
$SysLabel.Location = New-Object System.Drawing.Point(760, 14)
$SysLabel.Size = New-Object System.Drawing.Size(320, 18)
$SysLabel.Font = $Global:Fonts.Small
$SysLabel.ForeColor = $Global:Theme.TextDim
$SysLabel.TextAlign = [System.Drawing.ContentAlignment]::TopRight
$HeaderPanel.Controls.Add($SysLabel)

# Chip de modo admin
$AdminChip = New-Object System.Windows.Forms.Panel
$AdminChip.Location = New-Object System.Drawing.Point(950, 36)
$AdminChip.Size = New-Object System.Drawing.Size(110, 20)
$AdminChip.BackColor = $Global:Theme.Success
Set-RoundedRegion -Control $AdminChip -Radius 10
$HeaderPanel.Controls.Add($AdminChip)
$AdminChip.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "MODO ADMIN"; Location = New-Object System.Drawing.Point(0, 3); Size = New-Object System.Drawing.Size(110, 14)
    Font = New-Object System.Drawing.Font("Segoe UI", 7.5, [System.Drawing.FontStyle]::Bold)
    ForeColor = [System.Drawing.Color]::FromArgb(16, 18, 24); TextAlign = [System.Drawing.ContentAlignment]::TopCenter
}))

# ============================================================================
#  PANEL DE PESTANAS
# ============================================================================
$TabControl = New-Object System.Windows.Forms.TabControl
$TabControl.Location = New-Object System.Drawing.Point(0, 64)
$TabControl.Size = New-Object System.Drawing.Size(1100, 640)
$TabControl.BackColor = $Global:Theme.BG
$TabControl.Appearance = [System.Windows.Forms.TabAppearance]::FlatButtons
$TabControl.DrawMode = [System.Windows.Forms.TabDrawMode]::OwnerDrawFixed
$TabControl.ItemSize = New-Object System.Drawing.Size(128, 36)
$TabControl.Font = $Global:Fonts.Button
$TabControl.Padding = New-Object System.Drawing.Point(10, 4)

$TabDiag    = New-Object System.Windows.Forms.TabPage; $TabDiag.Text = "DIAGNOSTICO";  $TabDiag.BackColor = $Global:Theme.BG; $TabDiag.Padding = New-Object System.Windows.Forms.Padding(20)
$TabRepair  = New-Object System.Windows.Forms.TabPage; $TabRepair.Text = "REPARAR";     $TabRepair.BackColor = $Global:Theme.BG; $TabRepair.Padding = New-Object System.Windows.Forms.Padding(20)
$TabInstall = New-Object System.Windows.Forms.TabPage; $TabInstall.Text = "INSTALAR";    $TabInstall.BackColor = $Global:Theme.BG; $TabInstall.Padding = New-Object System.Windows.Forms.Padding(20)
$TabWTG     = New-Object System.Windows.Forms.TabPage; $TabWTG.Text = "WIN TO GO";      $TabWTG.BackColor = $Global:Theme.BG; $TabWTG.Padding = New-Object System.Windows.Forms.Padding(20)
$TabAct     = New-Object System.Windows.Forms.TabPage; $TabAct.Text = "ACTIVAR";      $TabAct.BackColor = $Global:Theme.BG; $TabAct.Padding = New-Object System.Windows.Forms.Padding(20)
$TabTweaks  = New-Object System.Windows.Forms.TabPage; $TabTweaks.Text = "OPTIMIZAR";   $TabTweaks.BackColor = $Global:Theme.BG; $TabTweaks.Padding = New-Object System.Windows.Forms.Padding(20)
$TabConfig  = New-Object System.Windows.Forms.TabPage; $TabConfig.Text = "CONFIG";       $TabConfig.BackColor = $Global:Theme.BG; $TabConfig.Padding = New-Object System.Windows.Forms.Padding(20)
$TabChromebook = New-Object System.Windows.Forms.TabPage; $TabChromebook.Text = "CHROMEBOOK"; $TabChromebook.BackColor = $Global:Theme.BG; $TabChromebook.Padding = New-Object System.Windows.Forms.Padding(20)

$TabControl.Controls.AddRange(@($TabDiag, $TabRepair, $TabInstall, $TabWTG, $TabChromebook, $TabAct, $TabTweaks, $TabConfig))
$Global:Form.Controls.Add($TabControl)

# Pestanas dibujadas a mano (estilo pastilla con hover y subrayado de acento)
$Global:TabHoverIndex = -1
$TabControl.Add_DrawItem({
    param($sender, $e)
    try {
        $g = $e.Graphics
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $r = $e.Bounds
        $sel = ($e.Index -eq $sender.SelectedIndex)
        $hov = ($e.Index -eq $Global:TabHoverIndex)
        $txt = $sender.TabPages[$e.Index].Text
        if ($sel) { $fill = $Global:Theme.Primary; $fc = [System.Drawing.Color]::White }
        elseif ($hov) { $fill = $Global:Theme.SurfaceHover; $fc = $Global:Theme.TextMain }
        else { $fill = $Global:Theme.Surface; $fc = $Global:Theme.TextMuted }
        $pad = 3
        $gp = New-RoundedRectPath ($r.X + $pad) ($r.Y + 3) ($r.Width - $pad * 2) ($r.Height - 6) 8
        $b = New-Object System.Drawing.SolidBrush($fill)
        try { $g.FillPath($b, $gp) } finally { $gp.Dispose(); $b.Dispose() }
        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = [System.Drawing.StringAlignment]::Center
        $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
        $tb = New-Object System.Drawing.SolidBrush($fc)
        try {
            $rect = New-Object System.Drawing.RectangleF($r.X, ($r.Y + 2), $r.Width, ($r.Height - 4))
            $g.DrawString($txt, $Global:Fonts.Button, $tb, $rect, $sf)
        } finally { $tb.Dispose() }
        if ($sel) {
            $under = New-Object System.Drawing.SolidBrush($Global:Theme.Accent)
            try { $g.FillRectangle($under, ($r.X + $pad + 6), ($r.Y + $r.Height - 4), ($r.Width - $pad * 2 - 12), 2) } finally { $under.Dispose() }
        }
    } catch {}
})
$TabControl.Add_MouseMove({
    param($sender, $e)
    $hit = -1
    for ($i = 0; $i -lt $sender.TabCount; $i++) {
        try { if ($sender.GetTabRect($i).Contains($e.Location)) { $hit = $i; break } } catch {}
    }
    if ($hit -ne $Global:TabHoverIndex) { $Global:TabHoverIndex = $hit; $sender.Invalidate() }
})
$TabControl.Add_MouseLeave({
    if ($Global:TabHoverIndex -ne -1) { $Global:TabHoverIndex = -1; $TabControl.Invalidate() }
})

# ============================================================================
#  DIAGNOSTICO TAB
# ============================================================================
$DiagScroll = New-Object System.Windows.Forms.Panel
$DiagScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$DiagScroll.AutoScroll = $true
$DiagScroll.BackColor = $Global:Theme.BG
$TabDiag.Controls.Add($DiagScroll)

$btnFullDiag = New-Btn -Text "ESCANEO COMPLETO" -X 15 -Y 10 -W 200 -H 38 -Color "Success"
$btnFullDiag.Add_Click({
    Update-Status "Ejecutando diagnostico completo..."

    # Ventana modal "Procesando..."
    $DiagPF = New-Object System.Windows.Forms.Form
    $DiagPF.Text = "SHADOWIEX - Diagnostico"
    $DiagPF.Size = New-Object System.Drawing.Size(360, 130)
    $DiagPF.BackColor = $Global:Theme.BG
    $DiagPF.StartPosition = "CenterParent"
    $DiagPF.FormBorderStyle = "FixedDialog"
    $DiagPF.ControlBox = $false
    $DiagPF.TopMost = $true
    $DiagPF.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
        Text = "Procesando diagnostico..."; Location = New-Object System.Drawing.Point(30, 25)
        Size = New-Object System.Drawing.Size(300, 24); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextMain
    }))
    $DiagPF.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
        Text = "Esto puede tardar unos segundos."; Location = New-Object System.Drawing.Point(30, 55)
        Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted
    }))
    # Spinner bar animada
    $DiagBarTrack = New-Object System.Windows.Forms.Panel
    $DiagBarTrack.Location = New-Object System.Drawing.Point(30, 82)
    $DiagBarTrack.Size = New-Object System.Drawing.Size(300, 6)
    $DiagBarTrack.BackColor = $Global:Theme.Surface
    $DiagPF.Controls.Add($DiagBarTrack)
    $DiagBarFill = New-Object System.Windows.Forms.Panel
    $DiagBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $DiagBarFill.Size = New-Object System.Drawing.Size(0, 6)
    $DiagBarFill.BackColor = $Global:Theme.Primary
    $DiagBarTrack.Controls.Add($DiagBarFill)
    $DiagPF.Show()
    [System.Windows.Forms.Application]::DoEvents()

    $DiagStep = 0; $DiagTotal = 10; $DiagBarW = 300

    $outputBox = $Global:DiagOutputBox
    $outputBox.Text = ""
    $outputBox.Text += "=== SHADOWIEX DIAGNOSTICO COMPLETO ===`r`n"
    $outputBox.Text += "Fecha: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`r`n"
    $outputBox.Text += "=" * 50 + "`r`n`r`n"

    # OS
    $outputBox.Text += "[SISTEMA OPERATIVO]`r`n"
    $OS = Get-CimInstance Win32_OperatingSystem
    $outputBox.Text += "  SO:              $($OS.Caption)`r`n"
    $outputBox.Text += "  Version:         $($OS.Version)`r`n"
    $outputBox.Text += "  Build:           $($OS.BuildNumber)`r`n"
    $outputBox.Text += "  Arquitectura:    $($OS.OSArchitecture)`r`n"
    $outputBox.Text += "  Instalado:       $($OS.InstallDate)`r`n"
    $outputBox.Text += "  Ultimo arranque: $($OS.LastBootUpTime)`r`n`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # CPU
    $outputBox.Text += "[PROCESADOR]`r`n"
    $CPU = Get-CimInstance Win32_Processor
    $outputBox.Text += "  Nombre:          $($CPU.Name)`r`n"
    $outputBox.Text += "  Nucleos:         $($CPU.NumberOfCores) / Hilos: $($CPU.NumberOfLogicalProcessors)`r`n"
    $outputBox.Text += "  Frecuencia max:  $($CPU.MaxClockSpeed) MHz`r`n"
    $cpuLoad = "N/A"
    try { $cpuLoad = [math]::Round((Get-Counter '\Processor(_Total)\% Processor Time' -EA Stop).CounterSamples.CookedValue, 1).ToString() + "%" } catch { $cpuLoad = "No disponible" }
    $outputBox.Text += "  Carga actual:    $cpuLoad`r`n`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # RAM
    $outputBox.Text += "[MEMORIA RAM]`r`n"
    $RAMTotal = [math]::Round((Get-CimInstance Win32_PhysicalMemory | Measure-Object -Property Capacity -Sum).Sum / 1GB, 2)
    $OSRAM = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
    $RAMFree = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
    $RAMUsed = [math]::Round($OSRAM - $RAMFree, 2)
    $RAMpct = [math]::Round($RAMUsed / $OSRAM * 100, 1)
    $outputBox.Text += "  RAM fisica:      $RAMTotal GB`r`n"
    $outputBox.Text += "  RAM visible:     $OSRAM GB`r`n"
    $outputBox.Text += "  RAM usada:       $RAMUsed GB ($RAMpct%)`r`n"
    $outputBox.Text += "  RAM libre:       $RAMFree GB`r`n`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # GPU
    $outputBox.Text += "[TARJETA GRAFICA]`r`n"
    $GPUs = Get-CimInstance Win32_VideoController
    foreach ($GPU in $GPUs) {
        $vram = try { [math]::Round($GPU.AdapterRAM / 1GB, 2) } catch { "N/A" }
        $outputBox.Text += "  GPU:             $($GPU.Name)`r`n"
        $outputBox.Text += "  VRAM:            $vram GB`r`n"
        $outputBox.Text += "  Resolucion:      $($GPU.CurrentHorizontalResolution)x$($GPU.CurrentVerticalResolution)`r`n"
        $outputBox.Text += "  Driver:          $($GPU.DriverVersion)`r`n"
    }
    $outputBox.Text += "`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Discos
    $outputBox.Text += "[DISCOS]`r`n"
    $Disks = Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 }
    foreach ($D in $Disks) {
        $Total = [math]::Round($D.Size / 1GB, 2)
        $Free = [math]::Round($D.FreeSpace / 1GB, 2)
        $Used = [math]::Round(($D.Size - $D.FreeSpace) / 1GB, 2)
        $Pct = [math]::Round(($D.Size - $D.FreeSpace) / $D.Size * 100, 1)
        $outputBox.Text += "  Unidad $($D.DeviceID) - $($D.VolumeName)`r`n"
        $outputBox.Text += "    Total: $Total GB | Usado: $Used GB ($Pct%) | Libre: $Free GB`r`n"
    }
    $outputBox.Text += "`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Red
    $outputBox.Text += "[RED]`r`n"
    try {
        $Adapters = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' }
        foreach ($A in $Adapters) {
            $IP = try { (Get-NetIPAddress -InterfaceIndex $A.ifIndex -AddressFamily IPv4 -EA 0).IPAddress } catch { "N/A" }
            $outputBox.Text += "  Adaptador:       $($A.Name)`r`n"
            $outputBox.Text += "  Velocidad:       $($A.LinkSpeed)`r`n"
            $outputBox.Text += "  IP:              $IP`r`n"
        }
    } catch { $outputBox.Text += "  Error obteniendo info de red`r`n" }
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Windows Update
    $outputBox.Text += "`r`n[WINDOWS UPDATE]`r`n"
    try {
        $Session = New-Object -ComObject Microsoft.Update.Session
        $Searcher = $Session.CreateUpdateSearcher()
        $Result = $Searcher.Search("IsInstalled=0 and Type='Software'")
        $outputBox.Text += "  Actualizaciones pendientes: $($Result.Updates.Count)`r`n"
        if ($Result.Updates.Count -gt 0) {
            foreach ($U in $Result.Updates) {
                $outputBox.Text += "    - $($U.Title)`r`n"
            }
        }
    } catch { $outputBox.Text += "  No se pudo verificar Windows Update`r`n" }
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Activacion
    $outputBox.Text += "`r`n[ESTADO DE ACTIVACION]`r`n"
    try {
        $products = Get-CimInstance SoftwareLicensingProduct | Where-Object { $_.PartialProductKey }
        foreach ($p in $products) {
            $status = switch ($p.LicenseStatus) { 0 {"Sin activar"} 1 {"Activado"} 2 {"Periodo de gracia"} default {"Desconocido"} }
            $outputBox.Text += "  Producto:  $($p.Name)`r`n  Estado:    $status`r`n`r`n"
        }
    } catch { $outputBox.Text += "  No se pudo verificar`r`n" }
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Startup
    $outputBox.Text += "[PROGRAMAS DE INICIO]`r`n"
    $Startups = Get-CimInstance Win32_StartupCommand
    foreach ($S in $Startups) { $outputBox.Text += "  $($S.Name)`r`n" }
    $outputBox.Text += "`r`n"
    $DiagStep++; $DiagBarFill.Size = New-Object System.Drawing.Size([math]::Floor($DiagStep/$DiagTotal*$DiagBarW), 6)
    [System.Windows.Forms.Application]::DoEvents()

    # Event log
    $outputBox.Text += "[ERRORES RECIENTES (ultimos 10)]`r`n"
    try {
        $Errors = Get-EventLog -LogName System -EntryType Error -Newest 10 -EA 0
        foreach ($E in $Errors) {
            $msg = $E.Message
            if ($msg.Length -gt 80) { $msg = $msg.Substring(0, 80) + "..." }
            $outputBox.Text += "  [$($E.TimeGenerated)] $($E.Source): $msg`r`n"
        }
    } catch { $outputBox.Text += "  No se pudo leer el log`r`n" }

    $outputBox.Text += "`r`n" + "=" * 50 + "`r`nDiagnostico completado`r`n"

    # Cerrar ventana de procesando
    $DiagBarFill.Size = New-Object System.Drawing.Size($DiagBarW, 6)
    [System.Windows.Forms.Application]::DoEvents()
    $DiagPF.Close()

    Update-Status "Diagnostico completado" "success"
    Write-Log "Diagnostico completo ejecutado"
})
$DiagScroll.Controls.Add($btnFullDiag)

$btnCopyDiag = New-Btn -Text "COPIAR RESULTADO" -X 225 -Y 10 -W 160 -H 38 -Color "Secondary"
$btnCopyDiag.Add_Click({
    [System.Windows.Forms.Clipboard]::SetText($Global:DiagOutputBox.Text)
    Update-Status "Resultado copiado al portapapeles" "success"
})
$DiagScroll.Controls.Add($btnCopyDiag)

# Quick info cards
$DiagY = 65
$cardW = 258; $cardH = 75; $cardGap = 10

# CPU Card
$CardCPU = New-Card -X 15 -Y $DiagY -W $cardW -H $cardH
$DiagScroll.Controls.Add($CardCPU)
$CardCPU.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "CPU"; Location = New-Object System.Drawing.Point(10, 5); Size = New-Object System.Drawing.Size(50, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim}))
$CPUName = try { (Get-CimInstance Win32_Processor).Name } catch { "N/A" }
$CardCPU.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = $CPUName; Location = New-Object System.Drawing.Point(10, 25); Size = New-Object System.Drawing.Size(228, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
$cpuCores = try { "$((Get-CimInstance Win32_Processor).NumberOfCores)C / $((Get-CimInstance Win32_Processor).NumberOfLogicalProcessors)T" } catch { "N/A" }
$CardCPU.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = $cpuCores; Location = New-Object System.Drawing.Point(10, 43); Size = New-Object System.Drawing.Size(228, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextDim}))

# RAM Card
$CardRAM = New-Card -X (15 + $cardW + $cardGap) -Y $DiagY -W $cardW -H $cardH
$DiagScroll.Controls.Add($CardRAM)
$CardRAM.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "RAM"; Location = New-Object System.Drawing.Point(10, 5); Size = New-Object System.Drawing.Size(50, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim}))
$TotalRAM = try { [math]::Round((Get-CimInstance Win32_PhysicalMemory | Measure-Object -Property Capacity -Sum).Sum / 1GB, 1) } catch { 0 }
$CardRAM.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Total: $TotalRAM GB"; Location = New-Object System.Drawing.Point(10, 25); Size = New-Object System.Drawing.Size(228, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
$FreeRAM = try { [math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB, 1) } catch { 0 }
$CardRAM.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Libre: $FreeRAM GB"; Location = New-Object System.Drawing.Point(10, 43); Size = New-Object System.Drawing.Size(228, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextDim}))

# Disk Card
$CardDisk = New-Card -X (15 + ($cardW + $cardGap) * 2) -Y $DiagY -W $cardW -H $cardH
$DiagScroll.Controls.Add($CardDisk)
$CardDisk.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "DISCO PRINCIPAL"; Location = New-Object System.Drawing.Point(10, 5); Size = New-Object System.Drawing.Size(130, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim}))
$DiskC = try { Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DeviceID -eq "C:" } } catch { $null }
if ($DiskC) {
    $DiskTotal = [math]::Round($DiskC.Size / 1GB, 1)
    $DiskFree = [math]::Round($DiskC.FreeSpace / 1GB, 1)
    $DiskPct = [math]::Round(($DiskC.Size - $DiskC.FreeSpace) / $DiskC.Size * 100, 1)
    $CardDisk.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Total: $DiskTotal GB | Usado: $DiskPct%"; Location = New-Object System.Drawing.Point(10, 25); Size = New-Object System.Drawing.Size(228, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
    $CardDisk.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Libre: $DiskFree GB"; Location = New-Object System.Drawing.Point(10, 43); Size = New-Object System.Drawing.Size(228, 16); Font = $Global:Fonts.Small; ForeColor = if($DiskPct -gt 85){$Global:Theme.Danger}else{$Global:Theme.TextDim}}))
}

# Network Card
$CardNet = New-Card -X (15 + ($cardW + $cardGap) * 3) -Y $DiagY -W $cardW -H $cardH
$DiagScroll.Controls.Add($CardNet)
$CardNet.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "RED"; Location = New-Object System.Drawing.Point(10, 5); Size = New-Object System.Drawing.Size(50, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim}))
try {
    $NetAdapt = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1
    $CardNet.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Adaptador: $($NetAdapt.Name)"; Location = New-Object System.Drawing.Point(10, 25); Size = New-Object System.Drawing.Size(228, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
    $CardNet.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Velocidad: $($NetAdapt.LinkSpeed)"; Location = New-Object System.Drawing.Point(10, 43); Size = New-Object System.Drawing.Size(228, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextDim}))
} catch {
    $CardNet.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Sin adaptador activo"; Location = New-Object System.Drawing.Point(10, 25); Size = New-Object System.Drawing.Size(228, 18); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
}

# Output box
$DiagY2 = 155
$DiagScroll.Controls.Add((New-SectionTitle -Text "RESULTADO DEL DIAGNOSTICO" -X 15 -Y $DiagY2))
$Global:DiagOutputBox = New-Object System.Windows.Forms.TextBox
$Global:DiagOutputBox.Multiline = $true
$Global:DiagOutputBox.ReadOnly = $true
$Global:DiagOutputBox.ScrollBars = [System.Windows.Forms.ScrollBars]::Vertical
$Global:DiagOutputBox.Location = New-Object System.Drawing.Point(15, ($DiagY2 + 28))
$Global:DiagOutputBox.Size = New-Object System.Drawing.Size(1050, 380)
$Global:DiagOutputBox.BackColor = $Global:Theme.Surface
$Global:DiagOutputBox.ForeColor = $Global:Theme.TextMuted
$Global:DiagOutputBox.Font = $Global:Fonts.Mono
$Global:DiagOutputBox.Text = "Presiona 'ESCANEO COMPLETO' para iniciar el diagnostico del sistema."
$DiagScroll.Controls.Add($Global:DiagOutputBox)

# ============================================================================
#  REPARAR TAB
# ============================================================================
$RepairScroll = New-Object System.Windows.Forms.Panel
$RepairScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$RepairScroll.AutoScroll = $true
$RepairScroll.BackColor = $Global:Theme.BG
$TabRepair.Controls.Add($RepairScroll)

$RepairScroll.Controls.Add((New-SectionTitle -Text "HERRAMIENTAS DE REPARACION" -X 15 -Y 10))

$RepairTools = @(
    @{Name="SFC /SCANNOW"; Desc="Verifica y repara archivos de sistema"; Color="Success"; Action={
        Update-Status "Ejecutando SFC /scannow..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "Write-Host ''SFC /scannow - Esto puede tardar varios minutos...'' -ForegroundColor Cyan; sfc /scannow; Write-Host ''`nPresiona Enter para cerrar...'' -ForegroundColor Yellow; Read-Host"' -Verb RunAs
        Update-Status "SFC /scannow iniciado" "success"; Write-Log "SFC /scannow ejecutado"
    }},
    @{Name="DISM RESTOREHEALTH"; Desc="Repara imagen de Windows"; Color="Success"; Action={
        Update-Status "Ejecutando DISM RestoreHealth..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "Write-Host ''DISM /Online /Cleanup-Image /RestoreHealth...'' -ForegroundColor Cyan; DISM /Online /Cleanup-Image /RestoreHealth; Write-Host ''`nPresiona Enter...'' -ForegroundColor Yellow; Read-Host"' -Verb RunAs
        Update-Status "DISM iniciado" "success"; Write-Log "DISM RestoreHealth ejecutado"
    }},
    @{Name="CHECK DISK (C:)"; Desc="Verifica errores en disco C:"; Color="Warning"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show("Se requiere reinicio para chkdsk.`nContinuar?", "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) { Update-Status "Programando chkdsk..."; Start-Process cmd.exe -ArgumentList '/c echo y | chkdsk C: /f /r' -Verb RunAs; Write-Log "CHKDSK programado" }
    }},
    @{Name="REPARAR STORE"; Desc="Re-registra Microsoft Store"; Color="Info"; Action={
        Update-Status "Reparando Windows Store..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "Get-AppXPackage *WindowsStore* -AllUsers | Foreach {Add-AppxPackage -DisableDevelopmentMode -Register \"$($_.InstallLocation)\AppXManifest.xml\"}; Write-Host ''Listo. Presiona Enter...'' -ForegroundColor Green; Read-Host"' -Verb RunAs
        Update-Status "Store reparada" "success"; Write-Log "Windows Store reparada"
    }},
    @{Name="REPARAR WIN UPDATE"; Desc="Resetea componentes de Windows Update"; Color="Info"; Action={
        Update-Status "Reparando Windows Update..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "net stop wuauserv; net stop bits; ren %systemroot%\SoftwareDistribution SoftwareDistribution.bak; ren %systemroot%\system32\catroot2 catroot2.bak; net start wuauserv; net start bits; Write-Host ''Windows Update reparado. Presiona Enter...'' -ForegroundColor Green; Read-Host"' -Verb RunAs
        Update-Status "Windows Update reparado" "success"; Write-Log "Windows Update reparado"
    }},
    @{Name="RESETEAR RED"; Desc="Resetea TCP/IP, Winsock y DNS"; Color="Secondary"; Action={
        Update-Status "Reseteando red..."
        try { netsh int ip reset 2>&1 | Out-Null; netsh winsock reset 2>&1 | Out-Null; ipconfig /flushdns 2>&1 | Out-Null
            Update-Status "Red reseteada - reinicia para aplicar" "success"; Write-Log "Red reseteada" }
        catch { Update-Status "Error reseteando red" "error" }
    }},
    @{Name="REPARAR ARRANQUE"; Desc="Repara registro de arranque BCD"; Color="Warning"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show("Reparar registro de arranque (BCD)?", "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) { Update-Status "Reparando arranque..."; Start-Process cmd.exe -ArgumentList '/c bootrec /fixmbr && bootrec /fixboot && bootrec /scanos && bootrec /rebuildbcd && pause' -Verb RunAs; Write-Log "Reparacion de arranque" }
    }},
    @{Name="LIMPIAR TEMPORALES"; Desc="Elimina archivos temporales"; Color="Secondary"; Action={
        Update-Status "Limpiando temporales..."
        try { $before = (Get-PSDrive C).Used; Get-ChildItem "$env:TEMP\*" -Recurse -Force -EA 0 | Remove-Item -Recurse -Force -EA 0; Get-ChildItem "$env:windir\Temp\*" -Recurse -Force -EA 0 | Remove-Item -Recurse -Force -EA 0
            $after = (Get-PSDrive C).Used; $freed = [math]::Round(($before - $after) / 1MB, 1)
            Update-Status "Temporales limpiados (~$freed MB)" "success"; Write-Log "Temporales: $freed MB" }
        catch { Update-Status "Error" "error" }
    }},
    @{Name="LIMPIAR DNS"; Desc="Limpia cache de resolucion DNS"; Color="Secondary"; Action={
        Update-Status "Limpiando DNS..."; ipconfig /flushdns 2>&1 | Out-Null; Update-Status "DNS limpiada" "success"; Write-Log "DNS limpiada"
    }},
    @{Name="REPARAR ICONOS"; Desc="Reconstruye cache de iconos"; Color="Info"; Action={
        Update-Status "Reparando iconos..."
        try { Stop-Process -Name explorer -Force -EA 0; Start-Sleep -Seconds 2; Remove-Item "$env:LOCALAPPDATA\IconCache.db" -Force -EA 0; Remove-Item "$env:LOCALAPPDATA\Microsoft\Windows\Explorer\iconcache*" -Force -EA 0; Start-Process explorer.exe; Update-Status "Iconos reconstruidos" "success"; Write-Log "Iconos reparados" }
        catch { Update-Status "Error" "error" }
    }},
    @{Name="VERIFICAR DRIVERS"; Desc="Busca drivers con problemas"; Color="Info"; Action={
        Update-Status "Verificando drivers..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -Command "Get-WindowsDriver -Online | Where-Object {$_.Status -ne ''OK''} | Format-Table Driver, ProviderName, Date, Version, Status -AutoSize; Write-Host ''Presiona Enter...''; Read-Host"' -Verb RunAs
        Update-Status "Verificacion de drivers iniciada" "success"; Write-Log "Verificacion drivers"
    }},
    @{Name="COMPONENT STORE"; Desc="Limpia y analiza Component Store"; Color="Warning"; Action={
        Update-Status "Ejecutando DISM Component Store..."
        Start-Process powershell.exe -ArgumentList '-NoProfile -Command "DISM /Online /Cleanup-Image /StartComponentCleanup; DISM /Online /Cleanup-Image /AnalyzeComponentStore; Write-Host ''Presiona Enter...''; Read-Host"' -Verb RunAs
        Update-Status "Component Store iniciado" "success"; Write-Log "DISM Component Store"
    }},
    @{Name="FORZAR MENU RESTAURACION"; Desc="Reinicia al menu de restauracion de Windows (WinRE)"; Color="Warning"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show('Esto reiniciara tu PC al menu de restauracion de Windows.' + [Environment]::NewLine + [Environment]::NewLine + 'Podras acceder a:' + [Environment]::NewLine + '- Restaurar sistema' + [Environment]::NewLine + '- Reparacion de inicio' + [Environment]::NewLine + '- Imagen de sistema' + [Environment]::NewLine + '- Simbolo del sistema' + [Environment]::NewLine + '- Configuracion UEFI' + [Environment]::NewLine + [Environment]::NewLine + 'Deseas continuar?', 'SHADOWIEX', 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) { Update-Status "Reiniciando al menu de restauracion..."; Write-Log "Forzar menu restauracion"; Start-Process shutdown.exe -ArgumentList '/r /o /f /t 5' -Verb RunAs }
    }}
)

$RY = 40; $RX = 15; $RCol = 0
foreach ($Tool in $RepairTools) {
    $Card = New-Card -X $RX -Y $RY -W 248 -H 90
    $RepairScroll.Controls.Add($Card)
    $Btn = New-Btn -Text $Tool.Name -X 10 -Y 10 -W 228 -H 36 -Color $Tool.Color
    $CurrAct = $Tool.Action
    $Btn.Add_Click({ & $CurrAct }.GetNewClosure())
    $Card.Controls.Add($Btn)
    $Card.Controls.Add((New-DescLabel -Text $Tool.Desc -X 10 -Y 55 -W 228 -H 18))
    $RCol++
    if ($RCol -ge 4) { $RCol = 0; $RX = 15; $RY += 98 } else { $RX += 256 }
}

# ============================================================================
#  INSTALAR TAB
# ============================================================================
$InstallLeftPanel = New-Object System.Windows.Forms.Panel
$InstallLeftPanel.Location = New-Object System.Drawing.Point(0, 0)
$InstallLeftPanel.Size = New-Object System.Drawing.Size(560, 580)
$InstallLeftPanel.AutoScroll = $true
$InstallLeftPanel.BackColor = $Global:Theme.BG
$TabInstall.Controls.Add($InstallLeftPanel)

$InstallLeftPanel.Controls.Add((New-SectionTitle -Text "GESTOR DE PAQUETES" -X 10 -Y 5 -W 300))

# --- Estado de winget y choco con botones de instalacion ---
$PkgY = 35
$HasW = Test-Winget; $HasC = Test-Choco; $HasCDir = Test-ChocoDir

# Winget status card
$WCard = New-Object System.Windows.Forms.Panel
$WCard.Location = New-Object System.Drawing.Point(10, $PkgY)
$WCard.Size = New-Object System.Drawing.Size(260, 55)
$WCard.BackColor = $Global:Theme.SurfaceLight
$InstallLeftPanel.Controls.Add($WCard)
$WCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "WINGET"; Location = New-Object System.Drawing.Point(10, 4)
    Size = New-Object System.Drawing.Size(80, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim
}))
$WStatusText = if ($HasW) { "Instalado" } else { "No encontrado" }
$WStatusColor = if ($HasW) { $Global:Theme.Success } else { $Global:Theme.Danger }
$WCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = $WStatusText; Location = New-Object System.Drawing.Point(90, 5)
    Size = New-Object System.Drawing.Size(90, 16); Font = $Global:Fonts.Small; ForeColor = $WStatusColor
}))
if (-not $HasW) {
    $InstWBtn = New-Btn -Text "INSTALAR" -X 185 -Y 2 -W 65 -H 24 -Color "Primary"
    $InstWBtn.Font = $Global:Fonts.Small
    $InstWBtn.Add_Click({
        Update-Status "Instalando winget..."
        try {
            $WingetScript = @'
$progressPreference = 'silently'
Invoke-WebRequest -Uri https://aka.ms/getwinget -OutFile $env:TEMP\Microsoft.DesktopAppInstaller.msixbundle
Add-AppxPackage -Path $env:TEMP\Microsoft.DesktopAppInstaller.msixbundle
'@
            $WingetScript | Out-File (Join-Path $env:TEMP "SHADOWIEX_Winget.ps1") -Force
            Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$env:TEMP\SHADOWIEX_Winget.ps1`"" -Verb RunAs -Wait
            Update-Status "winget instalado - reinicia SHADOWIEX" "success"
            Write-Log "winget instalado"
        } catch { Update-Status "Error instalando winget" "error" }
    })
    $WCard.Controls.Add($InstWBtn)
}
$WCard.Controls.Add((New-DescLabel -Text "Gestor de paquetes de Microsoft" -X 10 -Y 28 -W 235 -H 16))

# Choco status card
$CCard = New-Object System.Windows.Forms.Panel
$CCard.Location = New-Object System.Drawing.Point(280, $PkgY)
$CCard.Size = New-Object System.Drawing.Size(265, 55)
$CCard.BackColor = $Global:Theme.SurfaceLight
$InstallLeftPanel.Controls.Add($CCard)
$CCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "CHOCOLATEY"; Location = New-Object System.Drawing.Point(10, 4)
    Size = New-Object System.Drawing.Size(100, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim
}))
if ($HasC) { $CStatusText = "Instalado"; $CStatusColor = $Global:Theme.Success } elseif ($HasCDir) { $CStatusText = "Roto"; $CStatusColor = $Global:Theme.Warning } else { $CStatusText = "No encontrado"; $CStatusColor = $Global:Theme.Danger }
$CCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = $CStatusText; Location = New-Object System.Drawing.Point(110, 5)
    Size = New-Object System.Drawing.Size(90, 16); Font = $Global:Fonts.Small; ForeColor = $CStatusColor
}))
if (-not $HasC) {
    $CBtnText = if ($HasCDir) { "REPARAR" } else { "INSTALAR" }
    $InstCBtn = New-Btn -Text $CBtnText -X 195 -Y 2 -W 75 -H 24 -Color "Primary"
    $InstCBtn.Font = $Global:Fonts.Small
    $CIsBroken = $HasCDir
    $InstCBtn.Add_Click({
        if ($CIsBroken) {
            Update-Status "Reparando Chocolatey..."
            try {
                $ChocoScript = @'
if (Test-Path 'C:\ProgramData\chocolatey') { Remove-Item -Recurse -Force 'C:\ProgramData\chocolatey' }
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = 3072
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
'@
                $ChocoScript | Out-File (Join-Path $env:TEMP "SHADOWIEX_Choco.ps1") -Force
                Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$env:TEMP\SHADOWIEX_Choco.ps1`"" -Verb RunAs -Wait
                Update-Status "Chocolatey reparado - reinicia SHADOWIEX" "success"
                Write-Log "Chocolatey reparado"
            } catch { Update-Status "Error reparando Chocolatey" "error" }
        } else {
            Update-Status "Instalando Chocolatey..."
            try {
                $ChocoScript = @'
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = 3072
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
'@
                $ChocoScript | Out-File (Join-Path $env:TEMP "SHADOWIEX_Choco.ps1") -Force
                Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$env:TEMP\SHADOWIEX_Choco.ps1`"" -Verb RunAs -Wait
                Update-Status "Chocolatey instalado - reinicia SHADOWIEX" "success"
                Write-Log "Chocolatey instalado"
            } catch { Update-Status "Error instalando Chocolatey" "error" }
        }
    }.GetNewClosure())
    $CCard.Controls.Add($InstCBtn)
}
$CCard.Controls.Add((New-DescLabel -Text "Gestor de paquetes alternativo" -X 10 -Y 28 -W 250 -H 16))

# --- Lista de programas ---
$PkgY = 92
$InstallLeftPanel.Controls.Add((New-SectionTitle -Text "PROGRAMAS DISPONIBLES" -X 10 -Y $PkgY -W 300))
$PkgY += 28

$SoftwareData = @{
    "NAVEGADORES" = @(
        @{ID="Google.Chrome"; Name="Google Chrome"},
        @{ID="Mozilla.Firefox"; Name="Mozilla Firefox"},
        @{ID="Opera.Opera"; Name="Opera GX"},
        @{ID="Microsoft.Edge"; Name="Microsoft Edge"},
        @{ID="BraveSoftware.BraveBrowser"; Name="Brave"}
    )
    "DESARROLLO" = @(
        @{ID="Git.Git"; Name="Git"},
        @{ID="GitHub.GitHubDesktop"; Name="GitHub Desktop"},
        @{ID="Microsoft.VisualStudioCode"; Name="VS Code"},
        @{ID="Notepad++.Notepad++"; Name="Notepad++"},
        @{ID="Python.Python.3.12"; Name="Python 3.12"}
    )
    "MULTIMEDIA" = @(
        @{ID="VideoLAN.VLC"; Name="VLC"},
        @{ID="GIMP.GIMP"; Name="GIMP"},
        @{ID="Spotify.Spotify"; Name="Spotify"},
        @{ID="OBSProject.OBSStudio"; Name="OBS Studio"}
    )
    "COMUNICACION" = @(
        @{ID="Discord.Discord"; Name="Discord"},
        @{ID="Telegram.TelegramDesktop"; Name="Telegram"},
        @{ID="9NKSQGP7F2NH"; Name="WhatsApp"},
        @{ID="Zoom.Zoom"; Name="Zoom"}
    )
    "UTILIDADES" = @(
        @{ID="7zip.7zip"; Name="7-Zip"},
        @{ID="RARLab.WinRAR"; Name="WinRAR"},
        @{ID="Microsoft.PowerToys"; Name="PowerToys"},
        @{ID="voidtools.Everything"; Name="Everything"}
    )
    "OFIMATICA" = @(
        @{ID="LibreOffice.LibreOffice"; Name="LibreOffice"},
        @{ID="PDF24.PDF24Creator"; Name="PDF24 Creator"},
        @{ID="SumatraPDF.SumatraPDF"; Name="Sumatra PDF"}
    )
    "SEGURIDAD" = @(
        @{ID="Malwarebytes.Malwarebytes"; Name="Malwarebytes"}
    )
    "RUNTIMES" = @(
        @{ID="Microsoft.VCRedist.2015+.x64"; Name="VC++ x64"},
        @{ID="Microsoft.VCRedist.2015+.x86"; Name="VC++ x86"},
        @{ID="Microsoft.DotNet.DesktopRuntime.8"; Name=".NET 8"}
    )
}

$Global:AllCheckboxes = @()
$YPos = $PkgY

foreach ($Cat in $SoftwareData.Keys) {
    $CatPanel = New-Object System.Windows.Forms.Panel
    $CatPanel.Location = New-Object System.Drawing.Point(5, $YPos)
    $CatPanel.Size = New-Object System.Drawing.Size(535, 22)
    $CatPanel.BackColor = $Global:Theme.Surface
    $InstallLeftPanel.Controls.Add($CatPanel)
    $CatLabel = New-Object System.Windows.Forms.Label
    $CatLabel.Text = "  $Cat"
    $CatLabel.Location = New-Object System.Drawing.Point(2, 1)
    $CatLabel.Size = New-Object System.Drawing.Size(300, 18)
    $CatLabel.Font = $Global:Fonts.Header
    $CatLabel.ForeColor = $Global:Theme.TextDim
    $CatPanel.Controls.Add($CatLabel)

    $YPos += 25
    $XPos = 12
    foreach ($App in $SoftwareData[$Cat]) {
        $CB = New-Object System.Windows.Forms.CheckBox
        $CB.Text = $App.Name
        $CB.Location = New-Object System.Drawing.Point($XPos, $YPos)
        $CB.Size = New-Object System.Drawing.Size(168, 20)
        $CB.Font = $Global:Fonts.Normal
        $CB.ForeColor = $Global:Theme.TextMain
        $CB.BackColor = $Global:Theme.BG
        $CB.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
        $CB.Tag = $App.ID
        $CB.Add_CheckedChanged({
            $Count = ($Global:AllCheckboxes | Where-Object { $_.Checked }).Count
            $Global:CountLabel.Text = "$Count seleccionados"
        })
        $InstallLeftPanel.Controls.Add($CB)
        $Global:AllCheckboxes += $CB
        $XPos += 172
        if ($XPos -gt 520) { $XPos = 12; $YPos += 22 }
    }
    $YPos += 28
}

# --- Panel derecho ---
$InstallRightPanel = New-Object System.Windows.Forms.Panel
$InstallRightPanel.Location = New-Object System.Drawing.Point(565, 0)
$InstallRightPanel.Size = New-Object System.Drawing.Size(510, 580)
$InstallRightPanel.AutoScroll = $true
$InstallRightPanel.BackColor = $Global:Theme.Surface
$TabInstall.Controls.Add($InstallRightPanel)

$InstallRightPanel.Controls.Add((New-SectionTitle -Text "ACCIONES" -X 15 -Y 10 -W 200))

# --- Ruta de descarga ---
$DlPathLabel = New-Object System.Windows.Forms.Label
$DlPathLabel.Text = "Ruta de descarga:"
$DlPathLabel.Location = New-Object System.Drawing.Point(15, 36)
$DlPathLabel.Size = New-Object System.Drawing.Size(120, 18)
$DlPathLabel.Font = $Global:Fonts.Small
$DlPathLabel.ForeColor = $Global:Theme.TextDim
$InstallRightPanel.Controls.Add($DlPathLabel)

$Global:DownloadPath = [Environment]::GetFolderPath('Desktop')
$DlPathBox = New-Object System.Windows.Forms.TextBox
$DlPathBox.Text = $Global:DownloadPath
$DlPathBox.Location = New-Object System.Drawing.Point(15, 54)
$DlPathBox.Size = New-Object System.Drawing.Size(350, 22)
$DlPathBox.Font = $Global:Fonts.Small
$DlPathBox.ForeColor = $Global:Theme.TextMain
$DlPathBox.BackColor = $Global:Theme.Surface
$DlPathBox.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$InstallRightPanel.Controls.Add($DlPathBox)

$BrowseBtn = New-Btn -Text "..." -X 370 -Y 52 -W 40 -H 26 -Color "Secondary"
$BrowseBtn.Font = $Global:Fonts.Small
$BrowseBtn.Add_Click({
    $FBD = New-Object System.Windows.Forms.FolderBrowserDialog
    $FBD.Description = "Selecciona donde guardar las descargas"
    $FBD.SelectedPath = $Global:DownloadPath
    if ($FBD.ShowDialog() -eq 'OK') {
        $Global:DownloadPath = $FBD.SelectedPath
        $DlPathBox.Text = $FBD.SelectedPath
        Write-Log "Ruta de descarga: $($FBD.SelectedPath)"
    }
})
$InstallRightPanel.Controls.Add($BrowseBtn)

# --- Contador y botones ---
$Global:CountLabel = New-Object System.Windows.Forms.Label
$Global:CountLabel.Text = "0 seleccionados"
$Global:CountLabel.Location = New-Object System.Drawing.Point(420, 36)
$Global:CountLabel.Size = New-Object System.Drawing.Size(70, 18)
$Global:CountLabel.Font = $Global:Fonts.Small
$Global:CountLabel.ForeColor = $Global:Theme.TextMuted
$Global:CountLabel.TextAlign = "MiddleRight"
$InstallRightPanel.Controls.Add($Global:CountLabel)

$Global:AllChecked = $false
$ToggleBtn = New-Btn -Text "SELECCIONAR TODO" -X 415 -Y 54 -W 90 -H 24 -Color "Secondary"
$ToggleBtn.Font = $Global:Fonts.Small
$ToggleBtn.Add_Click({
    $Global:AllChecked = -not $Global:AllChecked
    $ToggleBtn.Text = if ($Global:AllChecked) { "QUITAR TODO" } else { "SELECC.TODO" }
    foreach ($CB in $Global:AllCheckboxes) { $CB.Checked = $Global:AllChecked }
})
$InstallRightPanel.Controls.Add($ToggleBtn)

$InstallBtn = New-Btn -Text "INSTALAR SELECCIONADOS" -X 15 -Y 84 -W 220 -H 34 -Color "Success"
$InstallBtn.Add_Click({
    $Selected = $Global:AllCheckboxes | Where-Object { $_.Checked }
    if ($Selected.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Selecciona al menos un programa.", "SHADOWIEX"); return }
    $HasWinget = Test-Winget; $HasChoco = Test-Choco
    if (-not $HasWinget -and -not $HasChoco) {
        $R = [System.Windows.Forms.MessageBox]::Show("No se encontro winget ni chocolatey.`nInstalar Chocolatey?", "SHADOWIEX", 4)
        if ($R -ne 6) { return }
        Update-Status "Instalando Chocolatey..."
        try { Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = 3072; Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1')); $HasChoco = $true; Update-Status "Chocolatey instalado" "success" } catch { Update-Status "Error instalando Chocolatey" "error"; return }
    }

    # Progress dialog con tema dark
    $ProgF = New-Object System.Windows.Forms.Form
    $ProgF.Text = "SHADOWIEX - Instalando"
    $ProgF.Size = New-Object System.Drawing.Size(520, 230)
    $ProgF.BackColor = $Global:Theme.BG
    $ProgF.StartPosition = "CenterParent"
    $ProgF.FormBorderStyle = "FixedDialog"
    $ProgF.ControlBox = $false
    $ProgF.TopMost = $true

    # Header line
    $ProgF.Controls.Add((New-Object System.Windows.Forms.Panel -Property @{
        Location = New-Object System.Drawing.Point(20, 10)
        Size     = New-Object System.Drawing.Size(480, 1)
        BackColor = $Global:Theme.Border
    }))

    # Title label
    $ProgTitle = New-Object System.Windows.Forms.Label
    $ProgTitle.Text = "Instalacion en progreso"
    $ProgTitle.Location = New-Object System.Drawing.Point(20, 18)
    $ProgTitle.Size = New-Object System.Drawing.Size(480, 22)
    $ProgTitle.Font = $Global:Fonts.Header
    $ProgTitle.ForeColor = $Global:Theme.Highlight
    $ProgF.Controls.Add($ProgTitle)

    # Current app label
    $ProgL = New-Object System.Windows.Forms.Label
    $ProgL.Text = "Iniciando instalacion..."
    $ProgL.Location = New-Object System.Drawing.Point(20, 46)
    $ProgL.Size = New-Object System.Drawing.Size(480, 20)
    $ProgL.Font = $Global:Fonts.Normal
    $ProgL.ForeColor = $Global:Theme.TextMain
    $ProgF.Controls.Add($ProgL)

    # Custom progress bar (Panel-based, works on dark theme)
    $ProgTrack = New-Object System.Windows.Forms.Panel
    $ProgTrack.Location = New-Object System.Drawing.Point(20, 72)
    $ProgTrack.Size = New-Object System.Drawing.Size(400, 18)
    $ProgTrack.BackColor = $Global:Theme.Surface
    $ProgF.Controls.Add($ProgTrack)

    $ProgFill = New-Object System.Windows.Forms.Panel
    $ProgFill.Location = New-Object System.Drawing.Point(0, 0)
    $ProgFill.Size = New-Object System.Drawing.Size(0, 18)
    $ProgFill.BackColor = $Global:Theme.Primary
    $ProgTrack.Controls.Add($ProgFill)

    # Progress counter label (right of bar)
    $ProgCount = New-Object System.Windows.Forms.Label
    $ProgCount.Text = "0 / $($Selected.Count)"
    $ProgCount.Location = New-Object System.Drawing.Point(428, 72)
    $ProgCount.Size = New-Object System.Drawing.Size(70, 18)
    $ProgCount.Font = $Global:Fonts.Small
    $ProgCount.ForeColor = $Global:Theme.TextMuted
    $ProgCount.TextAlign = "MiddleRight"
    $ProgF.Controls.Add($ProgCount)

    # Detail label
    $ProgDetail = New-Object System.Windows.Forms.Label
    $ProgDetail.Text = ""
    $ProgDetail.Location = New-Object System.Drawing.Point(20, 96)
    $ProgDetail.Size = New-Object System.Drawing.Size(400, 18)
    $ProgDetail.Font = $Global:Fonts.Small
    $ProgDetail.ForeColor = $Global:Theme.TextMuted
    $ProgF.Controls.Add($ProgDetail)

    # Separator line
    $ProgF.Controls.Add((New-Object System.Windows.Forms.Panel -Property @{
        Location = New-Object System.Drawing.Point(20, 122)
        Size     = New-Object System.Drawing.Size(480, 1)
        BackColor = $Global:Theme.Border
    }))

    # Cancel button (bottom-right, properly inside window)
    $CancelBtn = New-Btn -Text "CANCELAR" -X 400 -Y 178 -W 100 -H 34 -Color "Danger"
    $CancelBtn.Add_Click({ $Global:Cancelled = $true; $ProgF.Close() })
    $ProgF.Controls.Add($CancelBtn)
    $ProgF.Show()

    $Global:Cancelled = $false; $Step = 0; $OK = 0; $Fail = 0
    $TrackWidth = 400
    foreach ($CB in $Selected) {
        if ($Global:Cancelled) { break }
        $Step++; $AppID = $CB.Tag; $AppName = $CB.Text
        $ProgL.Text = "[$Step/$($Selected.Count)] $AppName"
        $ProgCount.Text = "$Step / $($Selected.Count)"
        # Animate progress fill
        $fillW = [math]::Max(0, [math]::Floor($Step / $Selected.Count * $TrackWidth))
        $ProgFill.Size = New-Object System.Drawing.Size($fillW, 18)
        $ProgDetail.Text = "Buscando via winget..."
        [System.Windows.Forms.Application]::DoEvents()
        $Installed = $false
        if ($HasWinget) {
            # Si el ID es de Microsoft Store, hay que indicar --source msstore
            $WingetArgs = @("install","--id",$AppID,"--accept-source-agreements","--accept-package-agreements","-h")
            if (Test-IsStoreID $AppID) {
                $WingetArgs += @("--source","msstore")
                $ProgDetail.Text = "Instalando desde Microsoft Store..."
                [System.Windows.Forms.Application]::DoEvents()
            }
            try { $Proc = Start-Process "winget" -ArgumentList $WingetArgs -NoNewWindow -PassThru -Wait -EA 0; if ($Proc.ExitCode -eq 0) { $Installed = $true } } catch {}
        }
        if (-not $Installed -and $HasChoco) {
            $ChocoID = Get-ChocoID $AppID
            if ($ChocoID) {
                $ProgDetail.Text = "Intentando via chocolatey ($ChocoID)..."
                [System.Windows.Forms.Application]::DoEvents()
                try { $Proc = Start-Process "choco" -ArgumentList "install",$ChocoID,"-y","--force" -NoNewWindow -PassThru -Wait -EA 0; if ($Proc.ExitCode -eq 0) { $Installed = $true } } catch {}
            } else {
                Write-Log "No hay mapeo choco para '$AppID' - se omite fallback choco"
            }
        }
        # Tercer fallback: abrir la pagina oficial de descarga en el navegador
        if (-not $Installed) {
            $WebURL = Get-WebFallback $AppID
            if ($WebURL) {
                $ProgDetail.Text = "Abriendo pagina de descarga oficial..."
                $ProgDetail.ForeColor = $Global:Theme.Warning
                [System.Windows.Forms.Application]::DoEvents()
                try {
                    Start-Process $WebURL
                    Write-Log "Abierta pagina de descarga para '$AppName': $WebURL"
                    $ProgDetail.Text = "Pagina oficial abierta"
                    # No marcamos como Installed=true porque el usuario debe instalar manualmente,
                    # pero tampoco lo contamos como fallo completo.
                    $Fail--   # descontamos el fallo que se va a sumar abajo
                } catch {
                    Write-Log "Error abriendo pagina para '$AppName': $_"
                }
            }
        }
        if ($Installed) {
            $ProgDetail.Text = "Completado"; $ProgDetail.ForeColor = $Global:Theme.Success; $OK++
        } else {
            $ProgDetail.Text = "No encontrado - verifica manualmente"; $ProgDetail.ForeColor = $Global:Theme.Warning; $Fail++
        }
    }
    # Final fill
    $ProgFill.Size = New-Object System.Drawing.Size($TrackWidth, 18)
    $ProgFill.BackColor = $Global:Theme.Success
    $ProgF.Close()
    if ($Global:Cancelled) { Update-Status "Instalacion cancelada" "warning" }
    else { Update-Status "Completado: $OK OK, $Fail fallidos" "success"; [System.Windows.Forms.MessageBox]::Show("Instalacion completada`n`nExitosos: $OK`nFallidos: $Fail", "SHADOWIEX") }
    Write-Log "Instalacion: $OK OK, $Fail fallidos"
})
$InstallRightPanel.Controls.Add($InstallBtn)

# --- DESCARGAS DIRECTAS: OFFICE C2R (ES-MX) + OPTIMIZER ---
$DlY = 126
$InstallRightPanel.Controls.Add((New-SectionTitle -Text "OFFICE C2R - ESPANOL MEXICO" -X 15 -Y $DlY -W 400))
$DlY += 24
$InstallRightPanel.Controls.Add((New-DescLabel -Text "Enlaces oficiales Microsoft via massgrave.dev (es-MX)" -X 15 -Y $DlY -W 460))
$DlY += 22

# Datos de Office organizados por version (solo x64, los mas utiles)
$OfficeDownloads = @{
    "Microsoft 365" = @(
        @{Name="Microsoft 365 Apps (ProPlus)"; PID="O365ProPlusRetail"},
        @{Name="Microsoft 365 Business"; PID="O365BusinessRetail"},
        @{Name="Microsoft 365 Familia"; PID="O365HomePremRetail"},
        @{Name="Microsoft 365 Education"; PID="O365EduCloudRetail"}
    )
    "Office 2024" = @(
        @{Name="Office 2024 Profesional Plus"; PID="ProPlus2024Retail"},
        @{Name="Office 2024 Hogar"; PID="Home2024Retail"},
        @{Name="Office 2024 Hogar y Negocio"; PID="HomeBusiness2024Retail"}
    )
    "Office 2021" = @(
        @{Name="Office 2021 Profesional Plus"; PID="ProPlus2021Retail"},
        @{Name="Office 2021 Profesional"; PID="Professional2021Retail"},
        @{Name="Office 2021 Hogar y Estudiantes"; PID="HomeStudent2021Retail"},
        @{Name="Office 2021 Personal"; PID="Personal2021Retail"}
    )
    "Office 2019" = @(
        @{Name="Office 2019 Profesional Plus"; PID="ProPlus2019Retail"},
        @{Name="Office 2019 Profesional"; PID="Professional2019Retail"},
        @{Name="Office 2019 Hogar y Estudiantes"; PID="HomeStudent2019Retail"}
    )
    "Office 2016" = @(
        @{Name="Office 2016 Profesional Plus"; PID="ProPlusRetail"},
        @{Name="Office 2016 Profesional"; PID="ProfessionalRetail"},
        @{Name="Office 2016 Hogar y Estudiantes"; PID="HomeStudentRetail"}
    )
}

foreach ($Ver in $OfficeDownloads.Keys) {
    # Version header
    $VerPanel = New-Object System.Windows.Forms.Panel
    $VerPanel.Location = New-Object System.Drawing.Point(15, $DlY)
    $VerPanel.Size = New-Object System.Drawing.Size(470, 22)
    $VerPanel.BackColor = $Global:Theme.Surface
    Set-RoundedRegion -Control $VerPanel -Radius 6
    $InstallRightPanel.Controls.Add($VerPanel)
    $VerPanel.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
        Text = "  $Ver"; Location = New-Object System.Drawing.Point(2, 1)
        Size = New-Object System.Drawing.Size(300, 16); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim
    }))
    $DlY += 23

    foreach ($Item in $OfficeDownloads[$Ver]) {
        $Card = New-Object System.Windows.Forms.Panel
        $Card.Location = New-Object System.Drawing.Point(15, $DlY)
        $Card.Size = New-Object System.Drawing.Size(470, 36)
        $Card.BackColor = $Global:Theme.SurfaceLight
        Set-RoundedRegion -Control $Card -Radius 6
        $InstallRightPanel.Controls.Add($Card)

        $Card.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
            Text = $Item.Name; Location = New-Object System.Drawing.Point(10, 7)
            Size = New-Object System.Drawing.Size(290, 20); Font = $Global:Fonts.Normal; ForeColor = $Global:Theme.TextMain
        }))

        # Capturar variables para closure
        $DL_PID = $Item.PID
        $DL_Name = $Item.Name

        $DLBtn = New-Btn -Text "DESCARGAR" -X 375 -Y 2 -W 88 -H 28 -Color "Primary"
        $DLBtn.Font = $Global:Fonts.Small
        $DLBtn.Add_Click({
            $Url = "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=$($DL_PID)&platform=x64&language=es-mx&version=O16GA"
            $DestPath = Join-Path $Global:DownloadPath "$($DL_PID)_x64_es-mx.exe"
            Update-Status "Descargando $($DL_Name)..."
            Write-Log "Descarga Office: $($DL_Name) ($($DL_PID))"
            try {
                [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
                $WC = New-Object System.Net.WebClient
                $WC.DownloadFile($Url, $DestPath)
                Update-Status "Descargado: $($DL_Name) - ejecutando..." "success"
                Write-Log "Ejecutando: $DestPath"
                Start-Process $DestPath -Verb RunAs
            } catch {
                Update-Status "Error descargando $($DL_Name)" "error"
                [System.Windows.Forms.MessageBox]::Show("Error al descargar:`n$($_.Exception.Message)", "SHADOWIEX - Error")
            }
        }.GetNewClosure())
        $Card.Controls.Add($DLBtn)
        $DlY += 38
    }
    $DlY += 4
}

# --- OPTIMIZER ---
$DlY += 2
$InstallRightPanel.Controls.Add((New-Object System.Windows.Forms.Panel -Property @{
    Location = New-Object System.Drawing.Point(15, $DlY)
    Size = New-Object System.Drawing.Size(470, 1)
    BackColor = $Global:Theme.Border
}))
$DlY += 8
$InstallRightPanel.Controls.Add((New-SectionTitle -Text "HERRAMIENTAS EXTRAS" -X 15 -Y $DlY -W 300))
$DlY += 24

$OptCard = New-Object System.Windows.Forms.Panel
$OptCard.Location = New-Object System.Drawing.Point(15, $DlY)
$OptCard.Size = New-Object System.Drawing.Size(470, 42)
$OptCard.BackColor = $Global:Theme.SurfaceLight
Set-RoundedRegion -Control $OptCard -Radius 6
$InstallRightPanel.Controls.Add($OptCard)
$OptCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "Optimizer v16.7 (github.com/hellzerg)"; Location = New-Object System.Drawing.Point(10, 3)
    Size = New-Object System.Drawing.Size(320, 18); Font = $Global:Fonts.Normal; ForeColor = $Global:Theme.TextMain
}))
$OptCard.Controls.Add((New-DescLabel -Text "Optimizador de Windows - Limpieza y rendimiento" -X 10 -Y 21 -W 320 -H 16))

$OptBtn = New-Btn -Text "DESCARGAR" -X 375 -Y 4 -W 88 -H 30 -Color "Accent"
$OptBtn.Font = $Global:Fonts.Small
$OptBtn.Add_Click({
    $OptUrl = "https://github.com/hellzerg/optimizer/releases/download/16.7/Optimizer-16.7.exe"
    $OptDest = Join-Path $Global:DownloadPath "Optimizer-16.7.exe"
    Update-Status "Descargando Optimizer v16.7..."
    Write-Log "Descarga: Optimizer v16.7"
    try {
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
        $WC = New-Object System.Net.WebClient
        $WC.DownloadFile($OptUrl, $OptDest)
        Update-Status "Optimizer descargado - ejecutando..." "success"
        Write-Log "Ejecutando: $OptDest"
        Start-Process $OptDest -Verb RunAs
    } catch {
        Update-Status "Error descargando Optimizer" "error"
        [System.Windows.Forms.MessageBox]::Show("Error al descargar:`n$($_.Exception.Message)", "SHADOWIEX - Error")
    }
})
$OptCard.Controls.Add($OptBtn)


# ============================================================================
#  CHROMEBOOK TAB (drivers coolstar + Easy Driver + Ninite)
# ============================================================================
$CbScroll = New-Object System.Windows.Forms.Panel
$CbScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$CbScroll.AutoScroll = $true
$CbScroll.BackColor = $Global:Theme.BG
$TabChromebook.Controls.Add($CbScroll)

$CbScroll.Controls.Add((New-SectionTitle -Text "CHROMEBOOK - WINDOWS INSTALADO" -X 15 -Y 10 -W 500))
$CbScroll.Controls.Add((New-DescLabel -Text "Para Chromebooks con Windows forzado (metodo coolstar/mrchromebox)" -X 15 -Y 38 -W 560 -H 18))

# Codenames soportados por coolstar.org (deteccion automatica de modelo)
$Global:CbBoards = @("Akali","Akali360","Akemi","Aleena","Ampton","Anahera","Anraggar","Anraggar360","Apel","Astronaut",
  "Asuka","Atlas","Auron","Babymega","Babytiger","Banjo","Banon","Banshee","Bard","Barla",
  "Beetley","Berknip","Berknip-rwl","Blacktip","Blipper","Bloog","Blooglet","Blooguard","Blorb","Blue",
  "Bluebird","Bobba","Bobba360","Bookem","Boten","Botenflex","Bruce","Brya","Bugzzy","Butterfly",
  "Candy","Careena","Caroline","Casta","Cave","Celes","Chell","Chronicler","Collis","Copano",
  "Craask","Craaskana","Craaskbowl","Craaskino","Craaskov","Craaskvin","Craasneto","Craaswell","Cret","Crota",
  "Cyan","Cyan-ref","Dedede","Delbin","Dewatt","Dirinboz","Dochi","Domika","Domilly","Domiso",
  "Dood","Dorp","Dragonair","Drallion","Dratini","Drawcia","Drawlat","Drawper","Drobit","Droid",
  "Duffy","Edgar","Ekko","Eldrid","Electro","Elemi","Epaulette","Eve","Ezikinil","Faffy",
  "Falco","Felwinter","Fizz","Fleex","Foob","Foob360","Frostflow","Galith","Gallida","Gallop",
  "Galnat","Galtic","Gana","Gandof","Garfour","Garg","Garg360","Gimble","Glados","Glassway",
  "Glk","Glk360","Gnawty","Gothrax","Grabbiter","Grunt","Gumboz","Guren","Guybrush","Hatch",
  "Heli","Helios","Hideo","Jax","Jinlon","Joxer","Kaisa","Kanix","Kano","Karis",
  "Karma","Kasumi","Kefka","Kench","Kindred","Kled","Kohaku","Kracko","Kracko360","Lantis",
  "Lars","Laser","Laser14","Lava","Leon","Leona","Liara","Lick","Lillipup","Lindar",
  "Link","Lulu","Lumpy","Madoo","Magister","Maglet","Maglith","Magma","Magneto","Magolor",
  "Magpie","Marasov","Markarth","Meep","Meliks","Metaknight","Mimrock","Mithrax","Morphius","Morphius-rwl",
  "Nasher","Nasher360","Nautilus","Nightfury","Nipperkin","Nissa","Nocturne","Noibat","Nospike","Octopus",
  "Omnigul","Omniknight","Orbatrix","Osiris","Paine","Pantheon","Parrot-ivb","Parrot-snb","Pasara","Peppy",
  "Phaser","Phaser360","Phaser360s","Pirette","Pirika","Poppy","Primus","Puff","Pujjo","Pujjo1e",
  "Pujjoflex","Pujjoga","Pujjogatwin","Pujjoniru","Pujjoteen","Pujjoteen15w","Pyro","Quandiso","Quandiso2","Quawks",
  "Rabbid","Rambi","Redrix","Reef","Reef-ref","Relm","Rex","Riven","Robo","Robo360",
  "Roric","Rudriks","Ruke","Rull","Rynax","Samus","Sand","Santa","Sasuke","Screebo",
  "Sentry","Setzer","Shyvana","Sion","Skyrim","Slippy","Snappy","Sona","Soraka","Sparky",
  "Sparky360","Squawks","Storo","Stout","Sundance","Syndra","Taeko","Taniks","Tarlo","Teemo",
  "Teliks","Telith","Teltic","Terra","Treeya","Uldren","Uldrenite","Ultima","Vayne","Vell",
  "Vilboz","Vilboz360","Voema","Volet","Volmar","Volta","Volteer","Vorticon","Vortininja","Voxel",
  "Whiterun","Whitetip","Wizpig","Wolf","Woomax","Woomax-rwl","Wukong","Wyvern","Xivu","Xivu360",
  "Xol","Yahiko","Yavijo","Yaviks","Yavilla","Yavilly","Yuna","Zavala","Zork","clapper",
  "enguarde","glimmer","kip","orco","swanky","winky")

# --- Card: DRIVERS CHROMEBOOK (coolstar.org) ---
$CbDrvCard = New-Object System.Windows.Forms.Panel
$CbDrvCard.Location = New-Object System.Drawing.Point(15, 62)
$CbDrvCard.Size = New-Object System.Drawing.Size(500, 66)
$CbDrvCard.BackColor = $Global:Theme.SurfaceLight
Set-RoundedRegion -Control $CbDrvCard -Radius 6
$CbScroll.Controls.Add($CbDrvCard)
$CbDrvCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "Drivers Chromebook (coolstar.org)"; Location = New-Object System.Drawing.Point(10, 8)
    Size = New-Object System.Drawing.Size(380, 18); Font = $Global:Fonts.Normal; ForeColor = $Global:Theme.TextMain
}))
$CbDrvCard.Controls.Add((New-DescLabel -Text "Detecta tu modelo e instala TPM, EC, touchpad y touchscreen" -X 10 -Y 32 -W 380 -H 28))
$CbDrvBtn = New-Btn -Text "INSTALAR" -X 398 -Y 13 -W 92 -H 40 -Color "Warning"
$CbDrvBtn.Add_Click({
    try {
        $CS = Get-CimInstance Win32_ComputerSystemProduct -EA 0
        $Model = if ($CS -and $CS.Name) { "$($CS.Vendor) $($CS.Name)".Trim() } else { "Desconocido" }
        $Board = if ($CS -and $CS.Name) { ($CS.Name -split '\s+')[-1] } else { "" }
        $CpuV = try { (Get-CimInstance Win32_Processor -EA 0).Manufacturer } catch { "" }
        $IsIntel = if ($CpuV -match 'Intel') { "1" } else { "0" }
        $CpuTxt = if ($IsIntel -eq "1") { "Intel" } elseif ($CpuV) { "AMD" } else { "Desconocida" }
        $Known = ($Global:CbBoards -contains $Board)
        $Txt = "Equipo detectado: $Model`nCodename de placa: $Board`nCPU: $CpuTxt`n`n"
        if ($Known) { $Txt += "Tu Chromebook esta en la lista de modelos de coolstar.org.`n`n" }
        else { $Txt += "ADVERTENCIA: el equipo no figura como Chromebook soportado.`n`n" }
        $Txt += "Se instalaran automaticamente en silencio:`n- VC++ Redistributable 2015-2022`n- CR50 TPM Driver`n- Chrome EC Driver`n- Touchpad Driver`n- Touchscreen Driver"
        if ($IsIntel -eq "1") { $Txt += "`n- Graphics I2C Bus (Intel)`n- Chipset Intel Autoinstall (~88 MB)" }
        $Txt += "`n`nAl terminar se abrira la guia de coolstar.org con los`ndrivers de AUDIO y GRAFICOS de tu modelo exacto.`n`nContinuar?"
        $R = [System.Windows.Forms.MessageBox]::Show($Txt, "SHADOWIEX - Drivers Chromebook", 4, [System.Windows.Forms.MessageBoxIcon]::Information)
        if ($R -ne 6) { return }
        Update-Status "Preparando instalador de drivers Chromebook..."
        Write-Log "Drivers Chromebook: $Model / $Board (Intel=$IsIntel)"
        $CbScript = @'
param([string]$Board = "", [string]$IsIntel = "1")
$ErrorActionPreference = 'Continue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $env:TEMP "SHADOWIEX_CbDrivers"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
Write-Host "=== SHADOWIEX - Drivers Chromebook (coolstar.org) ===" -ForegroundColor Cyan
Write-Host "Codename: $Board  |  Intel: $IsIntel"
$drivers = @(
    @{ N = 'VC++ Redistributable 2015-2022'; U = 'https://aka.ms/vs/17/release/vc_redist.x64.exe'; A = '/install /quiet /norestart' },
    @{ N = 'CR50 TPM Driver';    U = 'https://raw.githubusercontent.com/coolstar/driverinstallers/master/cr50/cr50.1.0.2-installer.exe'; A = '/S' },
    @{ N = 'Chrome EC Driver';   U = 'https://raw.githubusercontent.com/coolstar/driverinstallers/master/crosec/crosec.2.0.7-installer.exe'; A = '/S' },
    @{ N = 'Touchpad Driver';    U = 'https://raw.githubusercontent.com/coolstar/driverinstallers/master/crostouchpad/crostouchpad.4.1.6-installer.exe'; A = '/S' },
    @{ N = 'Touchscreen Driver'; U = 'https://raw.githubusercontent.com/coolstar/driverinstallers/master/crostouchscreen/crostouchscreen.2.9.5-installer.exe'; A = '/S' }
)
if ($IsIntel -eq '1') {
    $drivers += @(
        @{ N = 'Graphics I2C Bus (Intel)'; U = 'https://raw.githubusercontent.com/coolstar/driverinstallers/master/gmbusi2c/gmbusi2c.1.0-installer.exe'; A = '/S' },
        @{ N = 'Chipset Intel Autoinstall (~88 MB)'; U = 'https://github.com/vibecoder2001/3rdparty-autoinstall/releases/download/v1.0.1-immutable/3rdpartyautoinstall.1.0.1-installer.exe'; A = '/S' }
    )
}
$ok = 0; $fail = 0; $i = 0
foreach ($d in $drivers) {
    $i++
    $file = Join-Path $dir ((Split-Path $d.U -Leaf) -replace '[^a-zA-Z0-9\._\-]', '_')
    Write-Host ""
    Write-Host "[$i/$($drivers.Count)] $($d.N)" -ForegroundColor Yellow
    try {
        Write-Host "  Descargando..."
        $wc = New-Object System.Net.WebClient
        $wc.DownloadFile($d.U, $file)
        if ((Test-Path $file) -and (Get-Item $file).Length -gt 100KB) {
            Write-Host "  Instalando ($([math]::Round((Get-Item $file).Length/1MB,1)) MB)..."
            Start-Process $file -ArgumentList $d.A -Wait | Out-Null
            Write-Host "  OK" -ForegroundColor Green
            $ok++
        } else { throw "descarga incompleta" }
    } catch {
        Write-Host "  ERROR: $($_.Exception.Message)" -ForegroundColor Red
        $fail++
    }
}
Write-Host ""
Write-Host "=== Completado: $ok OK / $fail errores ===" -ForegroundColor Cyan
if ($Board) {
    Write-Host "Abriendo guia de tu modelo en coolstar.org..."
    Start-Process "https://www.coolstar.org/chromebook/windows-install.html?device=$Board"
    Write-Host "En esa pagina instala los drivers de AUDIO y GRAFICOS de tu modelo." -ForegroundColor Yellow
} else {
    Start-Process "https://www.coolstar.org/chromebook/windows.html"
    Write-Host "Abre la lista de modelos para encontrar tus drivers." -ForegroundColor Yellow
}
Write-Host ""
Write-Host "Presiona Enter para cerrar..."
Read-Host | Out-Null
'@
        $CbTmp = Join-Path $env:TEMP "SHADOWIEX_CbDrivers.ps1"
        $CbScript | Out-File $CbTmp -Encoding UTF8 -Force
        Start-Process powershell.exe -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File","`"$CbTmp`"","-Board","`"$Board`"","-IsIntel","`"$IsIntel`"" -Verb RunAs
        Update-Status "Instalador de drivers Chromebook iniciado" "success"
    } catch {
        Update-Status "Error drivers Chromebook: $($_.Exception.Message)" "error"
    }
})
$CbDrvCard.Controls.Add($CbDrvBtn)

# --- Card: EASY DRIVER PRO (ZDESCARGAS) ---
$EdCard = New-Object System.Windows.Forms.Panel
$EdCard.Location = New-Object System.Drawing.Point(525, 62)
$EdCard.Size = New-Object System.Drawing.Size(500, 66)
$EdCard.BackColor = $Global:Theme.SurfaceLight
Set-RoundedRegion -Control $EdCard -Radius 6
$CbScroll.Controls.Add($EdCard)
$EdCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "Easy Driver Pro + Medicina (zdescargas.org)"; Location = New-Object System.Drawing.Point(10, 8)
    Size = New-Object System.Drawing.Size(380, 18); Font = $Global:Fonts.Normal; ForeColor = $Global:Theme.TextMain
}))
$EdCard.Controls.Add((New-DescLabel -Text "Descarga, instala, aplica medicina y ejecuta - 1 click" -X 10 -Y 32 -W 380 -H 28))
$EdBtn = New-Btn -Text "1-CLICK" -X 398 -Y 13 -W 92 -H 40 -Color "Accent"
$EdBtn.Add_Click({
    $R = [System.Windows.Forms.MessageBox]::Show("Se descargara e instalara Easy Driver Pro desde zdescargas.org.`nSe aplicara la medicina automaticamente y quedara listo para usar.`n`nContinuar?", "SHADOWIEX - Easy Driver", 4, [System.Windows.Forms.MessageBoxIcon]::Information)
    if ($R -ne 6) { return }
    Update-Status "Preparando Easy Driver Pro (1-click)..."
    Write-Log "Easy Driver Pro 1-click iniciado"
    $EdScript = @'
$ErrorActionPreference = 'Continue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Write-Host "=== SHADOWIEX - Easy Driver Pro (zdescargas.org) ===" -ForegroundColor Cyan
$work = Join-Path $env:TEMP "SHADOWIEX_EasyDriver"
New-Item -ItemType Directory -Force -Path $work | Out-Null
$rar = Join-Path $work "EasyDriverPro.rar"

Write-Host "[1/6] Descargando Easy Driver Pro (4.6 MB)..."
$dlOk = $true
try {
    $wc = New-Object System.Net.WebClient
    $wc.Headers.Add('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)')
    $wc.DownloadFile('https://drive.usercontent.google.com/download?id=1jNUNFvCDJftiZLgMoO--HGVxSELd_osI&export=download&confirm=t', $rar)
    if (-not (Test-Path $rar) -or (Get-Item $rar).Length -lt 1MB) { throw "archivo invalido" }
    Write-Host "  OK ($([math]::Round((Get-Item $rar).Length/1MB,1)) MB)" -ForegroundColor Green
} catch {
    Write-Host "  ERROR: $($_.Exception.Message)" -ForegroundColor Red
    $dlOk = $false
}
if (-not $dlOk) {
    Write-Host "Abriendo zdescargas.org para descarga manual..." -ForegroundColor Yellow
    Start-Process "https://www.zdescargas.org/driver-easy-pro-2026-full-espanol"
    Write-Host "Contrasena del RAR (si la pide): www.zdescargas.org"
    Read-Host "Presiona Enter para cerrar" | Out-Null
    exit
}

$exDir = Join-Path $work "extraido"
New-Item -ItemType Directory -Force -Path $exDir | Out-Null
Write-Host "[2/6] Extrayendo RAR..."
$extracted = $false
$7z = "C:\Program Files\7-Zip\7z.exe"
if (-not (Test-Path $7z)) {
    Write-Host "  7-Zip no encontrado - instalando..."
    try { Start-Process winget -ArgumentList "install","--id","7zip.7zip","-e","--silent","--accept-source-agreements","--accept-package-agreements" -Wait -WindowStyle Hidden } catch {}
    try { Start-Process choco -ArgumentList "install","7zip","-y","-f" -Wait -WindowStyle Hidden } catch {}
}
if (Test-Path $7z) {
    & $7z x -y "-pwww.zdescargas.org" "-o$exDir" $rar | Out-Null
    $extracted = $true
    Write-Host "  OK (7-Zip)" -ForegroundColor Green
} else {
    $unrar = "C:\Program Files\WinRAR\UnRAR.exe"
    if (Test-Path $unrar) {
        & $unrar x -y "-pwww.zdescargas.org" $rar "$($exDir)\" | Out-Null
        $extracted = $true
        Write-Host "  OK (WinRAR)" -ForegroundColor Green
    } else {
        Write-Host "  Probando tar.exe (Windows 11)..."
        & tar.exe -xf $rar -C $exDir 2>$null
        if ($LASTEXITCODE -eq 0) { $extracted = $true; Write-Host "  OK (tar)" -ForegroundColor Green }
    }
}
if (-not $extracted) {
    Write-Host "  No se pudo extraer automaticamente." -ForegroundColor Red
    Write-Host "  Carpeta abierta: extrae el RAR con contrasena www.zdescargas.org"
    Start-Process $work
    Read-Host "Presiona Enter para cerrar" | Out-Null
    exit
}

$setup = Get-ChildItem $exDir -Recurse -Filter "DriverEasy_Setup.exe" -EA 0 | Select-Object -First 1
if (-not $setup) {
    Write-Host "  No se encontro DriverEasy_Setup.exe" -ForegroundColor Red
    Start-Process $exDir
    Read-Host "Presiona Enter para cerrar" | Out-Null
    exit
}

Write-Host "[3/6] Instalando Easy Driver Pro (silencioso)..."
Stop-Process -Name "DriverEasy" -Force -EA 0
$p = Start-Process $setup.FullName -ArgumentList '/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART' -Wait -PassThru
Write-Host "  OK (codigo $($p.ExitCode))" -ForegroundColor Green

Write-Host "[4/6] Detectando carpeta de instalacion..."
$inst = $null
foreach ($k in @("HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall","HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall")) {
    Get-ChildItem $k -EA 0 | ForEach-Object {
        $ip = Get-ItemProperty $_.PSPath -EA 0
        if ($ip.DisplayName -like '*Driver Easy*' -and $ip.InstallLocation) { $inst = $ip.InstallLocation }
    }
    if ($inst) { break }
}
if (-not $inst) {
    foreach ($p2 in @("C:\Program Files\Easeware\DriverEasy","C:\Program Files (x86)\Easeware\DriverEasy")) {
        if (Test-Path $p2) { $inst = $p2; break }
    }
}
if (-not $inst) { Write-Host "  ADVERTENCIA: no se detecto la carpeta" -ForegroundColor Yellow }
else { Write-Host "  $inst" -ForegroundColor Green }

$med = Get-ChildItem $exDir -Recurse -Directory -Filter "Medicina" -EA 0 | Select-Object -First 1
if ($med -and $inst) {
    Write-Host "[5/6] Aplicando medicina..."
    Copy-Item "$($med.FullName)\*" $inst -Recurse -Force
    Write-Host "  OK" -ForegroundColor Green
} else {
    Write-Host "[5/6] Medicina no encontrada - copia manual:" -ForegroundColor Yellow
    if ($med) { Write-Host "  $($med.FullName) -> $inst" }
}

$deExe = if ($inst) { Join-Path $inst "DriverEasy.exe" } else { $null }
Write-Host "[6/6] Iniciando Easy Driver..."
if ($deExe -and (Test-Path $deExe)) { Start-Process $deExe; Write-Host "  Listo - Easy Driver Pro activo" -ForegroundColor Green }
else { Write-Host "  Inicia Easy Driver desde el menu Inicio" -ForegroundColor Yellow }

Write-Host ""
Write-Host "=== COMPLETADO ===" -ForegroundColor Cyan
Read-Host "Presiona Enter para cerrar" | Out-Null
'@
    $EdTmp = Join-Path $env:TEMP "SHADOWIEX_EasyDriver.ps1"
    $EdScript | Out-File $EdTmp -Encoding UTF8 -Force
    Start-Process powershell.exe -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File","`"$EdTmp`"" -Verb RunAs
    Update-Status "Easy Driver Pro iniciado (1-click)" "success"
})
$EdCard.Controls.Add($EdBtn)
# --- NINITE: INSTALADOR MULTIPLE ---
$CbScroll.Controls.Add((New-Object System.Windows.Forms.Panel -Property @{
    Location = New-Object System.Drawing.Point(15, 142)
    Size = New-Object System.Drawing.Size(990, 1)
    BackColor = $Global:Theme.Border
}))
$CbScroll.Controls.Add((New-SectionTitle -Text "NINITE - INSTALADOR MULTIPLE" -X 15 -Y 152 -W 400))
$CbScroll.Controls.Add((New-DescLabel -Text "Marca programas - se genera 1 solo instalador automatico (ninite.com)" -X 15 -Y 180 -W 560 -H 18))

$NiniteApps = @(
    @{ID="chrome";N="Chrome"},@{ID="firefox";N="Firefox"},@{ID="edge";N="Edge"},@{ID="brave";N="Brave"},@{ID="vivaldi";N="Vivaldi"},
    @{ID="whatsapp";N="WhatsApp"},@{ID="zoom";N="Zoom"},@{ID="discord";N="Discord"},@{ID="telegram";N="Telegram"},@{ID="teams";N="Teams"},@{ID="slack";N="Slack"},
    @{ID="vlc";N="VLC"},@{ID="spotify";N="Spotify"},@{ID="itunes";N="iTunes"},@{ID="klitecodecs";N="K-Lite"},@{ID="audacity";N="Audacity"},@{ID="handbrake";N="HandBrake"},@{ID="obsstudio";N="OBS"},@{ID="shotcut";N="Shotcut"},
    @{ID="gimp";N="GIMP"},@{ID="paint.net";N="Paint.NET"},@{ID="irfanview";N="IrfanView"},@{ID="krita";N="Krita"},@{ID="sharex";N="ShareX"},
    @{ID="libreoffice";N="LibreOffice"},@{ID="foxit";N="Foxit PDF"},@{ID="sumatrapdf";N="SumatraPDF"},@{ID="pdf24creator";N="PDF24"},@{ID="openoffice";N="OpenOffice"},
    @{ID="malwarebytes";N="Malwarebytes"},@{ID="avast";N="Avast"},@{ID="avg";N="AVG"},@{ID="avira";N="Avira"},
    @{ID="dropbox";N="Dropbox"},@{ID="googledrivefordesktop";N="G-Drive"},@{ID="onedrive";N="OneDrive"},
    @{ID="7zip";N="7-Zip"},@{ID="winrar";N="WinRAR"},@{ID="everything";N="Everything"},@{ID="powertoys";N="PowerToys"},@{ID="teracopy";N="TeraCopy"},@{ID="ccleaner";N="CCleaner"},@{ID="revo";N="Revo"},@{ID="wiztree";N="WizTree"},
    @{ID="anydesk";N="AnyDesk"},@{ID="teamviewer15";N="TeamViewer"},@{ID="rustdesk";N="RustDesk"},
    @{ID="vscode";N="VS Code"},@{ID="notepadplusplus";N="Notepad++"},@{ID="python3";N="Python 3"},@{ID="git";N="Git"},@{ID="filezilla";N="FileZilla"},@{ID="putty";N="PuTTY"},@{ID="winscp";N="WinSCP"},
    @{ID="steam";N="Steam"},@{ID="epic";N="Epic Games"},
    @{ID="chatgpt";N="ChatGPT"},@{ID="claude";N="Claude"}
)

$NinitePanel = New-Object System.Windows.Forms.Panel
$NinitePanel.Location = New-Object System.Drawing.Point(15, 202)
$NiniteRows = [math]::Ceiling($NiniteApps.Count / 8)
$NinitePanel.Size = New-Object System.Drawing.Size(990, ($NiniteRows * 21 + 8))
$NinitePanel.BackColor = $Global:Theme.SurfaceLight
Set-RoundedRegion -Control $NinitePanel -Radius 6
$CbScroll.Controls.Add($NinitePanel)

$Global:NiniteChecks = @()
$NcbX = 6; $NcbY = 5; $NcbCol = 0
foreach ($App in $NiniteApps) {
    $NCb = New-Object System.Windows.Forms.CheckBox
    $NCb.Text = $App.N
    $NCb.Tag = $App.ID
    $NCb.Location = New-Object System.Drawing.Point($NcbX, $NcbY)
    $NCb.Size = New-Object System.Drawing.Size(118, 20)
    $NCb.Font = $Global:Fonts.Small
    $NCb.ForeColor = $Global:Theme.TextMain
    $NCb.BackColor = [System.Drawing.Color]::Transparent
    $NinitePanel.Controls.Add($NCb)
    $Global:NiniteChecks += $NCb
    $NcbCol++
    if ($NcbCol -ge 8) { $NcbCol = 0; $NcbX = 6; $NcbY += 21 } else { $NcbX += 123 }
}

$NinBtnY = 202 + $NinitePanel.Height + 8
$NinAllBtn = New-Btn -Text "MARCAR TODO" -X 15 -Y $NinBtnY -W 130 -H 30 -Color "Secondary"
$NinAllBtn.Font = $Global:Fonts.Small
$NinAllBtn.Add_Click({
    foreach ($c in $Global:NiniteChecks) { $c.Checked = $true }
    Update-Status "Ninite: todos marcados"
})
$CbScroll.Controls.Add($NinAllBtn)

$NinNoneBtn = New-Btn -Text "LIMPIAR" -X 152 -Y $NinBtnY -W 100 -H 30 -Color "Secondary"
$NinNoneBtn.Font = $Global:Fonts.Small
$NinNoneBtn.Add_Click({
    foreach ($c in $Global:NiniteChecks) { $c.Checked = $false }
    Update-Status "Ninite: seleccion limpia"
})
$CbScroll.Controls.Add($NinNoneBtn)

$NinDlBtn = New-Btn -Text "DESCARGAR E INSTALAR" -X 261 -Y $NinBtnY -W 260 -H 30 -Color "Accent"
$NinDlBtn.Font = $Global:Fonts.Small
$NinDlBtn.Add_Click({
    $Sel = @()
    foreach ($c in $Global:NiniteChecks) { if ($c.Checked) { $Sel += [string]$c.Tag } }
    if ($Sel.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("Marca al menos un programa de la lista Ninite.", "SHADOWIEX - Ninite")
        return
    }
    $Ids = $Sel -join "-"
    $NinUrl = "https://ninite.com/$Ids/ninite.exe"
    $NinDest = Join-Path $Global:DownloadPath "Ninite-Instalador.exe"
    Update-Status "Descargando instalador Ninite ($($Sel.Count) programas)..."
    Write-Log "Ninite: $($Sel.Count) programas"
    try {
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
        $WC = New-Object System.Net.WebClient
        $WC.Headers.Add('User-Agent', 'Mozilla/5.0')
        $WC.DownloadFile($NinUrl, $NinDest)
        if ((Test-Path $NinDest) -and (Get-Item $NinDest).Length -gt 200KB) {
            Update-Status "Ninite descargado - ejecutando instalador..." "success"
            Write-Log "Ejecutando Ninite: $NinDest"
            Start-Process $NinDest
        } else {
            throw "descarga incompleta"
        }
    } catch {
        Update-Status "Error descargando Ninite - abriendo web" "error"
        Write-Log "Error Ninite: $($_.Exception.Message)"
        Start-Process "https://ninite.com"
    }
})
$CbScroll.Controls.Add($NinDlBtn)
# --- Guia rapida (4 pasos) ---
$CbInfo = New-Object System.Windows.Forms.Panel
$CbInfo.Location = New-Object System.Drawing.Point(15, ($NinBtnY + 38))
$CbInfo.Size = New-Object System.Drawing.Size(990, 104)
$CbInfo.BackColor = $Global:Theme.Surface
Set-RoundedRegion -Control $CbInfo -Radius 6
$CbScroll.Controls.Add($CbInfo)
$CbInfo.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "GUIA RAPIDA - TODO EN ESTA PESTANA"; Location = New-Object System.Drawing.Point(12, 8)
    Size = New-Object System.Drawing.Size(960, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$CbSteps = @(
    "PASO 1 - DRIVERS BASE:      el boton INSTALAR detecta tu Chromebook e instala TPM, EC, touchpad y touchscreen.",
    "PASO 2 - AUDIO Y GRAFICOS:  al terminar se abre coolstar.org con la guia de drivers de tu modelo exacto.",
    "PASO 3 - EASY DRIVER:       1-CLICK instala y parcha Easy Driver Pro para buscar cualquier driver restante.",
    "PASO 4 - PROGRAMAS:         marca en Ninite y pulsa DESCARGAR E INSTALAR para dejar el equipo listo."
)
$CbStepY = 32
foreach ($CbStep in $CbSteps) {
    $CbInfo.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
        Text = $CbStep; Location = New-Object System.Drawing.Point(12, $CbStepY)
        Size = New-Object System.Drawing.Size(966, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted
    }))
    $CbStepY += 18
}

# ============================================================================
#  WINDOWS TO GO TAB (creador de Windows portatil en USB)
# ============================================================================

# --- Estado global del modulo WTG ---
$Global:WtgDisks       = @()
$Global:WtgEditions    = @()
$Global:WtgWimPath     = $null
$Global:WtgMountedIso  = $null
$Global:WtgMountLetter = $null
$Global:WtgBusy        = $false

# --- Log en el cuadro de registro WTG ---
function Write-WtgLog {
    param([string]$Text, [string]$Type = "info")
    $c = switch ($Type) {
        "ok"    { $Global:Theme.Success }
        "err"   { $Global:Theme.Danger }
        "warn"  { $Global:Theme.Warning }
        "step"  { $Global:Theme.Accent }
        default { $Global:Theme.TextMuted }
    }
    if ($Global:WtgLogBox) {
        $Global:WtgLogBox.SelectionStart = $Global:WtgLogBox.TextLength
        $Global:WtgLogBox.SelectionLength = 0
        $Global:WtgLogBox.SelectionColor = $c
        $Global:WtgLogBox.AppendText(("[{0}] {1}`r`n" -f (Get-Date -Format "HH:mm:ss"), $Text))
        $Global:WtgLogBox.ScrollToCaret()
    }
    [System.Windows.Forms.Application]::DoEvents()
    Write-Log "WTG: $Text"
}

# --- Barra de progreso WTG ---
function Set-WtgProgress {
    param([int]$Percent, [string]$Label)
    if ($Global:WtgProgBar) {
        if ($Percent -lt 0) {
            $Global:WtgProgBar.Style = [System.Windows.Forms.ProgressBarStyle]::Marquee
        } else {
            $Global:WtgProgBar.Style = [System.Windows.Forms.ProgressBarStyle]::Continuous
            $Global:WtgProgBar.Value = [int][math]::Min(100, [math]::Max(0, $Percent))
        }
    }
    if ($Label -and $Global:WtgProgLabel) { $Global:WtgProgLabel.Text = $Label }
    [System.Windows.Forms.Application]::DoEvents()
}

# --- Letras de unidad libres (preferidas: Y, X, W...) ---
function Get-WtgFreeLetters {
    $used = @()
    try { $used += ([System.IO.DriveInfo]::GetDrives() | ForEach-Object { $_.Name.Substring(0, 1) }) } catch {}
    try { $used += (Get-PSDrive -PSProvider FileSystem | ForEach-Object { [string]$_.Name }) } catch {}
    $prefer = @('Y','X','W','V','U','T','S','R','Q','P','O','N','M','L','K','J','I','H','G','F')
    return @($prefer | Where-Object { $used -notcontains $_ })
}

# --- Detectar unidades USB conectadas ---
function Update-WtgUsbList {
    $Global:WtgUsbCombo.Items.Clear()
    $Global:WtgDisks = @()
    try {
        $Global:WtgDisks = @(Get-Disk | Where-Object { $_.BusType -eq 'USB' } | Sort-Object Number)
    } catch {
        try {
            $Global:WtgDisks = @(Get-CimInstance Win32_DiskDrive | Where-Object { $_.InterfaceType -eq 'USB' } | Sort-Object Index | ForEach-Object {
                [pscustomobject]@{ Number = [int]$_.Index; FriendlyName = [string]$_.Model; Size = [long]$_.Size; IsBoot = $false; IsSystem = $false }
            })
        } catch {}
    }
    foreach ($d in $Global:WtgDisks) {
        $sz = [math]::Round($d.Size / 1GB, 1)
        $Global:WtgUsbCombo.Items.Add(("{0} - {1} ({2} GB)" -f $d.Number, $d.FriendlyName, $sz)) | Out-Null
    }
    if ($Global:WtgDisks.Count -eq 0) {
        $Global:WtgUsbInfo.Text = "No se detectaron unidades USB. Conecta un USB y pulsa ACTUALIZAR."
        $Global:WtgUsbInfo.ForeColor = $Global:Theme.Warning
    } else {
        $Global:WtgUsbCombo.SelectedIndex = 0
    }
}

# --- Montar ISO y devolver letra de unidad ---
function Invoke-WtgMountIso {
    param([string]$IsoPath)
    if ($Global:WtgMountedIso -and $Global:WtgMountedIso -eq $IsoPath -and $Global:WtgMountLetter) { return $Global:WtgMountLetter }
    if ($Global:WtgMountedIso) {
        try { Dismount-DiskImage -ImagePath $Global:WtgMountedIso -EA Stop | Out-Null } catch {}
    }
    $Global:WtgMountedIso = $null
    $Global:WtgMountLetter = $null
    try {
        $mounted = $false
        try {
            $img = Get-DiskImage -ImagePath $IsoPath -EA Stop
            if ($img -and $img.Attached) { $mounted = $true }
        } catch {}
        if (-not $mounted) { Mount-DiskImage -ImagePath $IsoPath -Access ReadOnly -EA Stop | Out-Null }
        $vol = Get-DiskImage -ImagePath $IsoPath | Get-Volume | Where-Object { $_.DriveLetter } | Select-Object -First 1
        if ($vol -and $vol.DriveLetter) {
            $Global:WtgMountedIso = $IsoPath
            $Global:WtgMountLetter = [string]$vol.DriveLetter
            return $Global:WtgMountLetter
        }
    } catch {}
    return $null
}

# --- Listar ediciones dentro del WIM/ESD ---
function Get-WtgImageIndexes {
    param([string]$WimPath)
    $list = @()
    try {
        $imgs = Get-WindowsImage -Path $WimPath -EA Stop
        foreach ($i in $imgs) {
            $list += [pscustomobject]@{ Index = [int]$i.ImageIndex; Name = [string]$i.ImageName }
        }
    } catch {
        try {
            $tmp = Join-Path $env:TEMP "shdw_wtg_wiminfo.txt"
            if (Test-Path $tmp) { Remove-Item $tmp -Force -EA 0 }
            Start-Process -FilePath "dism.exe" -ArgumentList "/Get-WimInfo /WimFile:`"$WimPath`"" -WindowStyle Hidden -RedirectStandardOutput $tmp -Wait | Out-Null
            $curIdx = 0
            foreach ($ln in (Get-Content $tmp -EA SilentlyContinue)) {
                if ($ln -match '^\s*\S*(?:ndex|ndice)\S*\s*:\s*(\d+)') { $curIdx = [int]$Matches[1] }
                elseif ($ln -match '^\s*(?:Name|Nombre)\s*:\s*(.+?)\s*$' -and $curIdx -gt 0) {
                    $list += [pscustomobject]@{ Index = $curIdx; Name = $Matches[1] }
                    $curIdx = 0
                }
            }
        } catch {}
    }
    return ,@($list)
}

# --- Montar la ISO elegida y llenar el combo de ediciones ---
function Invoke-WtgLoadEditions {
    $Global:WtgEditionCombo.Items.Clear()
    $Global:WtgEditions = @()
    $Global:WtgWimPath = $null
    $iso = $Global:WtgIsoBox.Text.Trim()
    if (-not $iso -or -not (Test-Path $iso)) {
        $Global:WtgIsoStatus.Text = "Selecciona un archivo ISO de Windows 10/11 con el boton EXAMINAR."
        $Global:WtgIsoStatus.ForeColor = $Global:Theme.TextMuted
        return
    }
    $Global:WtgIsoStatus.Text = "Montando ISO y leyendo ediciones..."
    $Global:WtgIsoStatus.ForeColor = $Global:Theme.Info
    [System.Windows.Forms.Application]::DoEvents()
    $ltr = Invoke-WtgMountIso -IsoPath $iso
    if (-not $ltr) {
        $Global:WtgIsoStatus.Text = "No se pudo montar la ISO. Verifica que sea una ISO valida de Windows."
        $Global:WtgIsoStatus.ForeColor = $Global:Theme.Danger
        return
    }
    $wim = "$ltr`:\sources\install.wim"
    if (-not (Test-Path $wim)) { $wim = "$ltr`:\sources\install.esd" }
    if (-not (Test-Path $wim)) {
        $Global:WtgIsoStatus.Text = "La ISO no contiene sources\install.wim ni install.esd (no parece una ISO de Windows)."
        $Global:WtgIsoStatus.ForeColor = $Global:Theme.Danger
        return
    }
    $Global:WtgWimPath = $wim
    $Global:WtgEditions = Get-WtgImageIndexes -WimPath $wim
    if ($Global:WtgEditions.Count -eq 0) {
        $Global:WtgIsoStatus.Text = "No se pudieron leer las ediciones del WIM/ESD."
        $Global:WtgIsoStatus.ForeColor = $Global:Theme.Danger
        return
    }
    foreach ($ed in $Global:WtgEditions) {
        $Global:WtgEditionCombo.Items.Add(("{0} - {1}" -f $ed.Index, $ed.Name)) | Out-Null
    }
    # Preseleccionar la edicion Pro si existe
    $sel = 0
    for ($k = 0; $k -lt $Global:WtgEditions.Count; $k++) {
        if ($Global:WtgEditions[$k].Name -match '\bPro\b|\bPro ') { $sel = $k; break }
    }
    $Global:WtgEditionCombo.SelectedIndex = $sel
    $Global:WtgIsoStatus.Text = "ISO lista: $($Global:WtgEditions.Count) ediciones encontradas."
    $Global:WtgIsoStatus.ForeColor = $Global:Theme.Success
    Update-Status "ISO lista para Windows To Go ($($Global:WtgEditions.Count) ediciones)" "success"
}

# --- Panel con scroll de la pestana ---
$WtgScroll = New-Object System.Windows.Forms.Panel
$WtgScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$WtgScroll.AutoScroll = $true
$WtgScroll.BackColor = $Global:Theme.BG
$TabWTG.Controls.Add($WtgScroll)

$WtgScroll.Controls.Add((New-SectionTitle -Text "WINDOWS TO GO - WINDOWS PORTATIL EN USB" -X 15 -Y 10 -W 700))
$WtgScroll.Controls.Add((New-DescLabel -Text "Crea un Windows 10/11 completo que arranca desde tu USB y corre en cualquier PC. Todo queda guardado en el USB." -X 15 -Y 38 -W 940 -H 18))

# ================= CARD 1: UNIDAD USB =================
$WtgUsbCard = New-Card -X 15 -Y 64 -W 522 -H 148 -Accent "Warning"
$WtgScroll.Controls.Add($WtgUsbCard)
$WtgUsbCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "1 - UNIDAD USB DESTINO"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$Global:WtgUsbCombo = New-Object System.Windows.Forms.ComboBox
$Global:WtgUsbCombo.DropDownStyle = [System.Windows.Forms.ComboBoxStyle]::DropDownList
$Global:WtgUsbCombo.Location = New-Object System.Drawing.Point(12, 34)
$Global:WtgUsbCombo.Size = New-Object System.Drawing.Size(400, 26)
$Global:WtgUsbCombo.BackColor = $Global:Theme.SurfaceLight
$Global:WtgUsbCombo.ForeColor = $Global:Theme.TextMain
$Global:WtgUsbCombo.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$Global:WtgUsbCombo.Font = $Global:Fonts.Normal
$WtgUsbCard.Controls.Add($Global:WtgUsbCombo)
$WtgRefreshBtn = New-Btn -Text "ACTUALIZAR" -X 420 -Y 33 -W 90 -H 28 -Color "Secondary" -Tooltip "Volver a detectar las unidades USB conectadas"
$WtgRefreshBtn.Add_Click({ Update-WtgUsbList })
$WtgUsbCard.Controls.Add($WtgRefreshBtn)
$WtgUsbCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "ADVERTENCIA: la unidad seleccionada se BORRARA por completo."; Location = New-Object System.Drawing.Point(12, 70)
    Size = New-Object System.Drawing.Size(500, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.Danger
}))
$Global:WtgUsbInfo = New-Object System.Windows.Forms.Label
$Global:WtgUsbInfo.Location = New-Object System.Drawing.Point(12, 92)
$Global:WtgUsbInfo.Size = New-Object System.Drawing.Size(500, 16)
$Global:WtgUsbInfo.Font = $Global:Fonts.Small
$Global:WtgUsbInfo.ForeColor = $Global:Theme.TextMuted
$WtgUsbCard.Controls.Add($Global:WtgUsbInfo)
$WtgUsbCard.Controls.Add((New-DescLabel -Text "Requisito: USB de 32 GB o mas (se recomienda USB 3.0 para mejor velocidad)." -X 12 -Y 118 -W 500 -H 16))

# ================= CARD 2: ISO =================
$WtgIsoCard = New-Card -X 15 -Y 224 -W 522 -H 178 -Accent "Info"
$WtgScroll.Controls.Add($WtgIsoCard)
$WtgIsoCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "2 - IMAGEN WINDOWS (ISO)"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$Global:WtgIsoBox = New-Object System.Windows.Forms.TextBox
$Global:WtgIsoBox.Location = New-Object System.Drawing.Point(12, 34)
$Global:WtgIsoBox.Size = New-Object System.Drawing.Size(400, 24)
$Global:WtgIsoBox.ReadOnly = $true
$Global:WtgIsoBox.BackColor = $Global:Theme.SurfaceLight
$Global:WtgIsoBox.ForeColor = $Global:Theme.TextMain
$Global:WtgIsoBox.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$WtgIsoCard.Controls.Add($Global:WtgIsoBox)
$WtgBrowseBtn = New-Btn -Text "EXAMINAR" -X 420 -Y 33 -W 90 -H 28 -Color "Secondary" -Tooltip "Buscar un archivo ISO de Windows 10/11 en tu PC"
$WtgBrowseBtn.Add_Click({
    $dlg = New-Object System.Windows.Forms.OpenFileDialog
    $dlg.Filter = "Imagen ISO (*.iso)|*.iso|Todos los archivos (*.*)|*.*"
    $dlg.Title = "Selecciona la ISO de Windows"
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $Global:WtgIsoBox.Text = $dlg.FileName
        Invoke-WtgLoadEditions
    }
})
$WtgIsoCard.Controls.Add($WtgBrowseBtn)
$WtgFidoBtn = New-Btn -Text "DESCARGAR ISO OFICIAL" -X 12 -Y 70 -W 220 -H 28 -Color "Info" -Tooltip "Abre Fido (de Rufus) para descargar una ISO oficial de Windows 10/11 desde los servidores de Microsoft"
$WtgFidoBtn.Add_Click({
    Update-Status "Abriendo Fido para descargar la ISO oficial de Microsoft..."
    Write-Log "WTG: abriendo Fido (descarga de ISO)"
    try {
        Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "irm https://github.com/pbatard/Fido/raw/master/Fido.ps1 | iex"'
        Update-Status "Fido abierto: descarga la ISO y luego pulsa EXAMINAR" "success"
        [System.Windows.Forms.MessageBox]::Show("Se abrio Fido (de Rufus) en una ventana nueva.`n`n1. Elige la version de Windows (10 u 11).`n2. Descarga la ISO a tu PC.`n3. Cuando termine, pulsa EXAMINAR y selecciona la ISO descargada.", "SHADOWIEX - Descargar ISO oficial", 0, 64) | Out-Null
    } catch { Update-Status "Error abriendo Fido" "error" }
})
$WtgIsoCard.Controls.Add($WtgFidoBtn)
$WtgIsoCard.Controls.Add((New-DescLabel -Text "Fido = ISOs oficiales de Microsoft (Win 10/11)." -X 240 -Y 76 -W 270 -H 16))
$WtgIsoCard.Controls.Add((New-DescLabel -Text "EDICION A INSTALAR:" -X 12 -Y 108 -W 140 -H 16))
$Global:WtgEditionCombo = New-Object System.Windows.Forms.ComboBox
$Global:WtgEditionCombo.DropDownStyle = [System.Windows.Forms.ComboBoxStyle]::DropDownList
$Global:WtgEditionCombo.Location = New-Object System.Drawing.Point(156, 106)
$Global:WtgEditionCombo.Size = New-Object System.Drawing.Size(256, 24)
$Global:WtgEditionCombo.BackColor = $Global:Theme.SurfaceLight
$Global:WtgEditionCombo.ForeColor = $Global:Theme.TextMain
$Global:WtgEditionCombo.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$Global:WtgEditionCombo.Font = $Global:Fonts.Normal
$WtgIsoCard.Controls.Add($Global:WtgEditionCombo)
$Global:WtgIsoStatus = New-Object System.Windows.Forms.Label
$Global:WtgIsoStatus.Location = New-Object System.Drawing.Point(12, 138)
$Global:WtgIsoStatus.Size = New-Object System.Drawing.Size(498, 16)
$Global:WtgIsoStatus.Font = $Global:Fonts.Small
$Global:WtgIsoStatus.ForeColor = $Global:Theme.TextMuted
$Global:WtgIsoStatus.Text = "Selecciona una ISO de Windows 10/11."
$WtgIsoCard.Controls.Add($Global:WtgIsoStatus)

# ================= CARD 3: OPCIONES =================
$WtgOptCard = New-Card -X 15 -Y 414 -W 522 -H 148 -Accent "Secondary"
$WtgScroll.Controls.Add($WtgOptCard)
$WtgOptCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "3 - OPCIONES DE ARRANQUE"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$Global:WtgRadioUEFI = New-Object System.Windows.Forms.RadioButton
$Global:WtgRadioUEFI.Text = "UEFI - GPT  (recomendado, PCs modernos)"
$Global:WtgRadioUEFI.Location = New-Object System.Drawing.Point(12, 36)
$Global:WtgRadioUEFI.Size = New-Object System.Drawing.Size(400, 20)
$Global:WtgRadioUEFI.ForeColor = $Global:Theme.TextMain
$Global:WtgRadioUEFI.BackColor = [System.Drawing.Color]::Transparent
$WtgOptCard.Controls.Add($Global:WtgRadioUEFI)
$Global:WtgRadioBIOS = New-Object System.Windows.Forms.RadioButton
$Global:WtgRadioBIOS.Text = "BIOS - MBR  (heredado, PCs antiguos)"
$Global:WtgRadioBIOS.Location = New-Object System.Drawing.Point(12, 60)
$Global:WtgRadioBIOS.Size = New-Object System.Drawing.Size(400, 20)
$Global:WtgRadioBIOS.ForeColor = $Global:Theme.TextMain
$Global:WtgRadioBIOS.BackColor = [System.Drawing.Color]::Transparent
$WtgOptCard.Controls.Add($Global:WtgRadioBIOS)
$Global:WtgChkPortable = New-Object System.Windows.Forms.CheckBox
$Global:WtgChkPortable.Text = "Marcar como Windows To Go (PortableOperatingSystem)"
$Global:WtgChkPortable.Location = New-Object System.Drawing.Point(12, 90)
$Global:WtgChkPortable.Size = New-Object System.Drawing.Size(500, 20)
$Global:WtgChkPortable.Checked = $true
$Global:WtgChkPortable.ForeColor = $Global:Theme.TextMain
$Global:WtgChkPortable.BackColor = [System.Drawing.Color]::Transparent
$WtgOptCard.Controls.Add($Global:WtgChkPortable)
$Global:WtgChkHiber = New-Object System.Windows.Forms.CheckBox
$Global:WtgChkHiber.Text = "Desactivar hibernacion dentro del USB"
$Global:WtgChkHiber.Location = New-Object System.Drawing.Point(12, 114)
$Global:WtgChkHiber.Size = New-Object System.Drawing.Size(500, 20)
$Global:WtgChkHiber.Checked = $true
$Global:WtgChkHiber.ForeColor = $Global:Theme.TextMain
$Global:WtgChkHiber.BackColor = [System.Drawing.Color]::Transparent
$WtgOptCard.Controls.Add($Global:WtgChkHiber)
$Global:WtgRadioUEFI.Checked = $true

# ================= CARD 4: CREAR =================
$WtgRunCard = New-Card -X 15 -Y 574 -W 522 -H 108 -Accent "Primary"
$WtgScroll.Controls.Add($WtgRunCard)
$WtgRunCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "4 - CREAR"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$Global:WtgCreateBtn = New-Btn -Text "CREAR WINDOWS TO GO" -X 12 -Y 34 -W 498 -H 44 -Color "Primary" -Tooltip "Particiona el USB, aplica la imagen de Windows y crea los archivos de arranque"
$Global:WtgCreateBtn.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$WtgRunCard.Controls.Add($Global:WtgCreateBtn)
$WtgRunCard.Controls.Add((New-DescLabel -Text "Duracion estimada: 10 a 30 minutos segun la velocidad del USB. No desconectes el USB durante el proceso." -X 12 -Y 86 -W 500 -H 16))

# ================= CARD 5: PROGRESO Y REGISTRO =================
$WtgProgCard = New-Card -X 553 -Y 64 -W 522 -H 330 -Accent "Accent"
$WtgScroll.Controls.Add($WtgProgCard)
$WtgProgCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "PROGRESO Y REGISTRO"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$Global:WtgLogBox = New-Object System.Windows.Forms.RichTextBox
$Global:WtgLogBox.Location = New-Object System.Drawing.Point(12, 34)
$Global:WtgLogBox.Size = New-Object System.Drawing.Size(498, 240)
$Global:WtgLogBox.ReadOnly = $true
$Global:WtgLogBox.BackColor = $Global:Theme.BG
$Global:WtgLogBox.ForeColor = $Global:Theme.TextMain
$Global:WtgLogBox.Font = $Global:Fonts.Mono
$Global:WtgLogBox.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$Global:WtgLogBox.DetectUrls = $false
$WtgProgCard.Controls.Add($Global:WtgLogBox)
$Global:WtgProgBar = New-Object System.Windows.Forms.ProgressBar
$Global:WtgProgBar.Location = New-Object System.Drawing.Point(12, 284)
$Global:WtgProgBar.Size = New-Object System.Drawing.Size(498, 18)
$WtgProgCard.Controls.Add($Global:WtgProgBar)
$Global:WtgProgLabel = New-Object System.Windows.Forms.Label
$Global:WtgProgLabel.Location = New-Object System.Drawing.Point(12, 308)
$Global:WtgProgLabel.Size = New-Object System.Drawing.Size(498, 16)
$Global:WtgProgLabel.Font = $Global:Fonts.Small
$Global:WtgProgLabel.ForeColor = $Global:Theme.TextMuted
$Global:WtgProgLabel.Text = "En espera."
$WtgProgCard.Controls.Add($Global:WtgProgLabel)

# ================= CARD 6: GUIA DE USO =================
$WtgInfoCard = New-Card -X 553 -Y 406 -W 522 -H 230 -Accent "Success"
$WtgScroll.Controls.Add($WtgInfoCard)
$WtgInfoCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "COMO SE USA"; Location = New-Object System.Drawing.Point(12, 10)
    Size = New-Object System.Drawing.Size(300, 18); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.Highlight
}))
$WtgSteps = @(
    "1. Conecta el USB, elige la unidad y tu ISO de Windows 10/11.",
    "2. Pulsa CREAR WINDOWS TO GO y espera a que termine el proceso.",
    "3. Conecta el USB a la PC de destino y enciendela.",
    "4. Entra al menu de arranque (F12, F9, F8 o ESC segun la marca) y elige el USB.",
    "5. La primera vez, Windows configura el equipo; todo queda en el USB.",
    "6. El modo UEFI-GPT funciona con Secure Boot activado en la mayoria de PCs.",
    "",
    "El mismo USB sirve para varias PCs sin instalarles nada."
)
$WtgStepY = 34
foreach ($WtgStep in $WtgSteps) {
    $WtgInfoCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
        Text = $WtgStep; Location = New-Object System.Drawing.Point(12, $WtgStepY)
        Size = New-Object System.Drawing.Size(498, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted
    }))
    $WtgStepY += 20
}

# --- Evento: al cambiar el USB seleccionado, mostrar info ---
$Global:WtgUsbCombo.Add_SelectedIndexChanged({
    $i = $Global:WtgUsbCombo.SelectedIndex
    if ($i -ge 0 -and $i -lt $Global:WtgDisks.Count) {
        $d = $Global:WtgDisks[$i]
        $sz = [math]::Round($d.Size / 1GB, 1)
        $rec = if ($d.Size -ge 32GB) { "capacidad OK" } else { "MENOR a 32 GB - puede no ser suficiente" }
        $Global:WtgUsbInfo.Text = "Disco $($d.Number): $($d.FriendlyName) - $sz GB - $rec"
        $Global:WtgUsbInfo.ForeColor = if ($d.Size -ge 32GB) { $Global:Theme.Success } else { $Global:Theme.Warning }
    }
})

# --- Evento: CREAR WINDOWS TO GO ---
$Global:WtgCreateBtn.Add_Click({
    if ($Global:WtgBusy) { return }

    # Validaciones
    if (-not $Global:WtgDisks -or $Global:WtgDisks.Count -eq 0 -or $Global:WtgUsbCombo.SelectedIndex -lt 0) {
        [System.Windows.Forms.MessageBox]::Show("Selecciona primero una unidad USB.", "SHADOWIEX - Windows To Go", 0, 48) | Out-Null
        return
    }
    if (-not $Global:WtgWimPath -or -not (Test-Path $Global:WtgWimPath)) {
        [System.Windows.Forms.MessageBox]::Show("Selecciona una ISO valida de Windows y espera a que se carguen las ediciones.", "SHADOWIEX - Windows To Go", 0, 48) | Out-Null
        return
    }
    if ($Global:WtgEditionCombo.SelectedIndex -lt 0) {
        [System.Windows.Forms.MessageBox]::Show("Selecciona la edicion de Windows a instalar.", "SHADOWIEX - Windows To Go", 0, 48) | Out-Null
        return
    }
    $disk = $Global:WtgDisks[$Global:WtgUsbCombo.SelectedIndex]
    $imgIdx = $Global:WtgEditions[$Global:WtgEditionCombo.SelectedIndex].Index
    $imgName = $Global:WtgEditions[$Global:WtgEditionCombo.SelectedIndex].Name
    if ($disk.IsBoot -or $disk.IsSystem) {
        [System.Windows.Forms.MessageBox]::Show("La unidad seleccionada parece ser el disco del sistema. Operacion cancelada por seguridad.", "SHADOWIEX - Windows To Go", 0, 16) | Out-Null
        return
    }

    # Confirmacion destructiva
    $sz = [math]::Round($disk.Size / 1GB, 1)
    $modoTxt = if ($Global:WtgRadioUEFI.Checked) { "UEFI - GPT" } else { "BIOS - MBR" }
    $confirm = "Se va a BORRAR POR COMPLETO esta unidad USB:`n`n   Disco $($disk.Number): $($disk.FriendlyName)`n   Capacidad: $sz GB`n`nEdicion a instalar: $imgName`nModo de arranque: $modoTxt`n`nEsta operacion NO se puede deshacer. Continuar?"
    $r = [System.Windows.Forms.MessageBox]::Show($confirm, "SHADOWIEX - Confirmar Windows To Go", 4, 48)
    if ($r -ne [System.Windows.Forms.MessageBoxButtons]::Yes) {
        Update-Status "Creacion de Windows To Go cancelada" "warning"
        return
    }

    $Global:WtgBusy = $true
    $Global:WtgCreateBtn.Enabled = $false
    $Global:WtgLogBox.Clear()
    Set-WtgProgress 0 "Iniciando..."
    try {
        Write-WtgLog "Iniciando creacion de Windows To Go" "step"
        Write-WtgLog "USB: Disco $($disk.Number) - $($disk.FriendlyName) ($sz GB)"
        Write-WtgLog "Imagen: $($Global:WtgWimPath)"
        Write-WtgLog "Edicion: [$imgIdx] $imgName"
        Write-WtgLog "Modo: $modoTxt"

        # ===== PASO 1: PARTICIONAR =====
        Update-Status "Windows To Go: 1/5 particionando USB..."
        $letters = Get-WtgFreeLetters
        if (-not $letters -or $letters.Count -lt 1) { throw "No hay letras de unidad libres" }
        $uefi = $Global:WtgRadioUEFI.Checked
        if ($uefi) {
            if ($letters.Count -lt 2) { throw "Se necesitan 2 letras de unidad libres (hay $($letters.Count))" }
            $bootLtr = $letters[0]
            $winLtr = $letters[1]
        } else {
            $winLtr = $letters[0]
            $bootLtr = $null
        }
        $dpFile = Join-Path $env:TEMP "shdw_wtg_diskpart.txt"
        $dpLines = @("select disk $($disk.Number)", "clean")
        if ($uefi) {
            $dpLines += @(
                "convert gpt",
                "create partition efi size=300",
                "format quick fs=fat32 label=SHADOWIEX_BOOT",
                "assign letter=$bootLtr",
                "create partition primary",
                "format quick fs=ntfs label=WindowsToGo",
                "assign letter=$winLtr"
            )
        } else {
            $dpLines += @(
                "convert mbr",
                "create partition primary",
                "format quick fs=ntfs label=WindowsToGo",
                "assign letter=$winLtr",
                "active"
            )
        }
        $dpLines | Out-File $dpFile -Encoding ASCII -Force
        $dpOut = Join-Path $env:TEMP "shdw_wtg_diskpart_out.txt"
        if (Test-Path $dpOut) { Remove-Item $dpOut -Force -EA 0 }
        $p = Start-Process -FilePath "diskpart.exe" -ArgumentList "/s `"$dpFile`"" -WindowStyle Hidden -RedirectStandardOutput $dpOut -PassThru -Wait
        if (-not (Test-Path "$winLtr`:\")) { throw "diskpart fallo al preparar el USB (codigo $($p.ExitCode)). Verifica que el USB no este en uso." }
        if ($uefi -and -not (Test-Path "$bootLtr`:\")) { throw "No se creo la particion EFI ($bootLtr`:)" }
        Write-WtgLog "USB particionado correctamente ($winLtr`: = Windows$(if ($uefi) { ", $bootLtr`: = EFI" }))" "ok"
        Set-WtgProgress 5 "Particionado completado"

        # ===== PASO 2: APLICAR IMAGEN =====
        Update-Status "Windows To Go: 2/5 aplicando imagen de Windows (10-30 min)..."
        Set-WtgProgress 5 "Aplicando imagen de Windows... 0%"
        Write-WtgLog "Aplicando imagen al USB. Esto tardara entre 10 y 30 minutos..." "step"
        $dismOut = Join-Path $env:TEMP "shdw_wtg_dism.txt"
        if (Test-Path $dismOut) { Remove-Item $dismOut -Force -EA 0 }
        $dismArgs = "/Apply-Image /ImageFile:`"$($Global:WtgWimPath)`" /Index:$imgIdx /ApplyDir:$winLtr`:\"
        $p = Start-Process -FilePath "dism.exe" -ArgumentList $dismArgs -WindowStyle Hidden -RedirectStandardOutput $dismOut -PassThru
        $lastPct = -1
        while (-not $p.HasExited) {
            $txt = $null
            try {
                if (Test-Path $dismOut) {
                    $fs = [System.IO.File]::Open($dismOut, 'Open', 'Read', 'ReadWrite')
                    $sr = New-Object System.IO.StreamReader($fs)
                    $txt = $sr.ReadToEnd()
                    $sr.Close()
                }
            } catch { $txt = $null }
            if ($txt) {
                $ms = [regex]::Matches($txt, '(\d{1,3})(?:[.,]\d)?\s*%')
                if ($ms.Count -gt 0) {
                    $pct = [int]$ms[$ms.Count - 1].Groups[1].Value
                    if ($pct -ne $lastPct) {
                        $lastPct = $pct
                        $shown = 5 + [int][math]::Floor($pct * 0.85)
                        Set-WtgProgress $shown "Aplicando imagen de Windows... $pct%"
                    }
                }
            }
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 300
        }
        if ($p.ExitCode -ne 0) {
            $errTxt = ""
            try { $errTxt = (Get-Content $dismOut -Raw -EA SilentlyContinue) } catch {}
            throw "DISM fallo (codigo $($p.ExitCode)). $errTxt"
        }
        Set-WtgProgress 90 "Imagen aplicada"
        Write-WtgLog "Imagen de Windows aplicada correctamente" "ok"

        # ===== PASO 3: ARCHIVOS DE ARRANQUE =====
        Update-Status "Windows To Go: 3/5 creando archivos de arranque..."
        if ($uefi) {
            $bbArgs = "$winLtr`:\Windows /s $bootLtr`: /f UEFI"
        } else {
            $bbArgs = "$winLtr`:\Windows /s $winLtr`: /f BIOS"
        }
        $bb = Start-Process -FilePath "bcdboot.exe" -ArgumentList $bbArgs -WindowStyle Hidden -PassThru -Wait
        if ($bb.ExitCode -ne 0) { throw "bcdboot fallo (codigo $($bb.ExitCode))" }
        Set-WtgProgress 93 "Arranque creado"
        Write-WtgLog "Archivos de arranque creados (bcdboot $(if ($uefi) { 'UEFI' } else { 'BIOS' }))" "ok"

        # ===== PASO 4: AJUSTES WINDOWS TO GO =====
        Update-Status "Windows To Go: 4/5 aplicando ajustes..."
        if ($Global:WtgChkPortable.Checked) {
            try {
                reg load "HKLM\SHDW_WTG" "$winLtr`:\Windows\System32\config\SYSTEM" | Out-Null
                reg add "HKLM\SHDW_WTG\ControlSet001\Control" /v PortableOperatingSystem /t REG_DWORD /d 1 /f | Out-Null
                reg unload "HKLM\SHDW_WTG" | Out-Null
                Write-WtgLog "Marcado como Windows To Go (PortableOperatingSystem=1)" "ok"
            } catch { Write-WtgLog "No se pudo aplicar PortableOperatingSystem" "warn" }
        }
        if ($Global:WtgChkHiber.Checked) {
            try {
                reg load "HKLM\SHDW_WTG" "$winLtr`:\Windows\System32\config\SYSTEM" | Out-Null
                reg add "HKLM\SHDW_WTG\ControlSet001\Control\Power" /v HibernateEnabled /t REG_DWORD /d 0 /f | Out-Null
                reg unload "HKLM\SHDW_WTG" | Out-Null
                Write-WtgLog "Hibernacion desactivada dentro del USB" "ok"
            } catch { Write-WtgLog "No se pudo desactivar la hibernacion" "warn" }
        }
        try {
            "Windows To Go creado con SHADOWIEX v16.0 el $(Get-Date -Format 'yyyy-MM-dd HH:mm')`r`nEdicion: $imgName`r`nModo: $modoTxt`r`nRepositorio: github.com/WalterShadow2001/shadowiex`r`nPagina: shadowiex.vercel.app" | Out-File "$winLtr`:\LEEME_SHADOWIEX_WTG.txt" -Encoding UTF8 -Force
        } catch {}

        # ===== PASO 5: FINALIZAR =====
        Update-Status "Windows To Go: 5/5 finalizando..."
        if ($Global:WtgMountedIso) {
            try { Dismount-DiskImage -ImagePath $Global:WtgMountedIso -EA Stop | Out-Null; Write-WtgLog "ISO desmontada" } catch {}
        }
        $Global:WtgMountedIso = $null
        $Global:WtgMountLetter = $null
        Set-WtgProgress 100 "Windows To Go creado correctamente"
        Write-WtgLog "===== WINDOWS TO GO CREADO CON EXITO =====" "ok"
        Write-WtgLog "Conecta el USB a cualquier PC y arranca desde el (menu F12/F9/ESC)."
        Update-Status "Windows To Go creado correctamente" "success"
        [System.Windows.Forms.MessageBox]::Show("Windows To Go creado con exito.`n`nArranca cualquier PC desde el USB (menu de arranque: F12, F9 o ESC).`nLa primera vez, Windows configurara el equipo.", "SHADOWIEX - Windows To Go", 0, 64) | Out-Null
    } catch {
        Write-WtgLog "ERROR: $_" "err"
        Update-Status "Error creando Windows To Go: $_" "error"
        Set-WtgProgress 0 "Error: $_"
        [System.Windows.Forms.MessageBox]::Show("Ocurrio un error:`n`n$_", "SHADOWIEX - Windows To Go", 0, 16) | Out-Null
    } finally {
        $Global:WtgBusy = $false
        $Global:WtgCreateBtn.Enabled = $true
    }
})

# --- Desmontar ISO al cerrar la aplicacion ---
$Global:Form.Add_FormClosing({
    if ($Global:WtgMountedIso) {
        try { Dismount-DiskImage -ImagePath $Global:WtgMountedIso -EA Stop | Out-Null } catch {}
    }
})

# --- Inicializar la lista de USB y mensaje inicial ---
Update-WtgUsbList
Write-WtgLog "Modulo Windows To Go listo. Selecciona un USB y una ISO para comenzar." "step"

# ============================================================================
#  ACTIVAR TAB
# ============================================================================
$ActScroll = New-Object System.Windows.Forms.Panel
$ActScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$ActScroll.AutoScroll = $true
$ActScroll.BackColor = $Global:Theme.BG
$TabAct.Controls.Add($ActScroll)

$ActScroll.Controls.Add((New-SectionTitle -Text "ACTIVACION DE WINDOWS Y OFFICE" -X 15 -Y 10))

$masStatus = Find-MAS
$masText = if ($masStatus) { "MAS_AIO.cmd detectado" } else { "MAS no encontrado - se descargara al activar" }
$masColor = if ($masStatus) { $Global:Theme.Success } else { $Global:Theme.Warning }
$ActScroll.Controls.Add((New-DescLabel -Text $masText -X 15 -Y 38 -W 400 -H 18))

# Check activation
$btnCheckAct = New-Btn -Text "VERIFICAR ACTIVACION" -X 15 -Y 60 -W 200 -H 38 -Color "Info"
$btnCheckAct.Add_Click({
    Update-Status "Verificando activacion..."
    $output = ""
    $products = Get-CimInstance SoftwareLicensingProduct | Where-Object { $_.PartialProductKey }
    if ($products) {
        foreach ($p in $products) {
            $status = switch ($p.LicenseStatus) { 0 {"[SIN ACTIVAR]"} 1 {"[ACTIVADO]"} 2 {"[GRACIA]"} default {"[?]"} }
            $output += "$($p.Name)`r`n  Estado: $status`r`n  Clave parcial: $($p.PartialProductKey)`r`n`r`n"
        }
    } else { $output = "No se encontraron productos con clave." }
    $diagForm = New-Object System.Windows.Forms.Form
    $diagForm.Text = "SHADOWIEX - Activacion"
    $diagForm.Size = New-Object System.Drawing.Size(500, 350)
    $diagForm.BackColor = $Global:Theme.BG
    $diagForm.StartPosition = "CenterParent"
    $diagForm.TopMost = $true
    $txtBox = New-Object System.Windows.Forms.TextBox
    $txtBox.Multiline = $true; $txtBox.ReadOnly = $true
    $txtBox.ScrollBars = [System.Windows.Forms.ScrollBars]::Vertical
    $txtBox.Dock = [System.Windows.Forms.DockStyle]::Fill
    $txtBox.BackColor = $Global:Theme.Surface; $txtBox.ForeColor = $Global:Theme.TextMain
    $txtBox.Font = $Global:Fonts.Mono; $txtBox.Text = $output
    $diagForm.Controls.Add($txtBox)
    [void]$diagForm.ShowDialog()
    Update-Status "Verificacion completada" "success"
    Write-Log "Verificacion de activacion"
})
$ActScroll.Controls.Add($btnCheckAct)

# MAS iex
$btnMASiex = New-Btn -Text "MAS ONLINE (iex)" -X 225 -Y 60 -W 200 -H 38 -Color "Accent"
$btnMASiex.Add_Click({ Invoke-MAS_iex })
$ActScroll.Controls.Add($btnMASiex)

# Activation cards
$ActList = @(
    @{Name="MAS INTERACTIVO"; Desc="Menu completo MAS (offline)"; Color="Success"; Action={Invoke-MASInteractive}},
    @{Name="HWID - WINDOWS"; Desc="Activacion permanente Win 10/11"; Color="Primary"; Action={Invoke-MAS_HWID}},
    @{Name="OHOOK - OFFICE"; Desc="Activacion Microsoft Office"; Color="Primary"; Action={Invoke-MAS_Ohook}},
    @{Name="TSFORGE"; Desc="Windows / Office / ESU"; Color="Secondary"; Action={Invoke-MAS_TSforge}},
    @{Name="KMS ONLINE"; Desc="Activacion KMS Win+Office"; Color="Secondary"; Action={Invoke-MAS_KMS}}
)

$AY = 115; $AX = 15; $ACol = 0
foreach ($A in $ActList) {
    $Card = New-Card -X $AX -Y $AY -W 248 -H 90
    $ActScroll.Controls.Add($Card)
    $Btn = New-Btn -Text $A.Name -X 10 -Y 10 -W 228 -H 36 -Color $A.Color
    $CurrAct = $A.Action
    $Btn.Add_Click({ Update-Status "Abriendo activador..."; & $CurrAct; Update-Status "Activador lanzado" "success" }.GetNewClosure())
    $Card.Controls.Add($Btn)
    $Card.Controls.Add((New-DescLabel -Text $A.Desc -X 10 -Y 55 -W 228 -H 18))
    $ACol++
    if ($ACol -ge 4) { $ACol = 0; $AX = 15; $AY += 98 } else { $AX += 256 }
}

# Info panel
$InfoPanel = New-Object System.Windows.Forms.Panel
$InfoPanel.Location = New-Object System.Drawing.Point(15, 330)
$InfoPanel.Size = New-Object System.Drawing.Size(750, 50)
$InfoPanel.BackColor = $Global:Theme.Surface
$ActScroll.Controls.Add($InfoPanel)
$InfoPanel.Controls.Add((New-DescLabel -Text "HWID: Win10/11 permanente | TSforge: Todos los Windows | Ohook: Office completo" -X 15 -Y 8 -W 720 -H 16))
$InfoPanel.Controls.Add((New-DescLabel -Text "Distribuir Shadowiex.ps1 junto con MAS_AIO.cmd | Descargas Office directo desde Microsoft (es-MX)" -X 15 -Y 28 -W 720 -H 16))

# ============================================================================
#  OPTIMIZAR TAB
# ============================================================================
$TweakScroll = New-Object System.Windows.Forms.Panel
$TweakScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$TweakScroll.AutoScroll = $true
$TweakScroll.BackColor = $Global:Theme.BG
$TabTweaks.Controls.Add($TweakScroll)

$TweakScroll.Controls.Add((New-SectionTitle -Text "OPTIMIZACION DEL SISTEMA" -X 15 -Y 10))

$TweaksList = @(
    @{Name="CHRIS TITUS TOOL"; Desc="Herramienta de optimizacion de Chris Titus"; Color="Primary"; Action={
        Update-Status "Lanzando Chris Titus WinUtil..."
        try {
            Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "irm christitus.com/win | iex"' -Verb RunAs
            Update-Status "Chris Titus Tool lanzado" "success"; Write-Log "Chris Titus Tool lanzado"
        } catch { Update-Status "Error lanzando Chris Titus Tool" "error" }
    }},
    @{Name="ESSENTIAL TWEAKS"; Desc="Optimizaciones de rendimiento"; Color="Success"; Action={
        Update-Status "Aplicando Essential Tweaks..."
        try {
            reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f | Out-Null
            reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f | Out-Null
            @("DiagTrack","dmwappushservice","WMPNetworkSvc","WerSvc") | ForEach-Object { try { Set-Service $_ -StartupType Disabled -EA 0 } catch {} }
            powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c | Out-Null
            Set-Service SysMain -StartupType Disabled -EA 0; Stop-Service SysMain -Force -EA 0
            Update-Status "Essential Tweaks aplicados" "success"; Write-Log "Essential Tweaks aplicados"
        } catch { Update-Status "Error" "error" }
    }},
    @{Name="DESACTIVAR TELEMETRIA"; Desc="Detiene telemetria completa"; Color="Primary"; Action={
        Update-Status "Desactivando telemetria..."
        try { reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f | Out-Null; @("DiagTrack","dmwappushservice") | ForEach-Object { Stop-Service $_ -Force -EA 0; Set-Service $_ -StartupType Disabled -EA 0 }; Update-Status "Telemetria desactivada" "success"; Write-Log "Telemetria desactivada" } catch { Update-Status "Error" "error" }
    }},
    @{Name="DESACTIVAR DEFENDER"; Desc="Desactiva Windows Defender"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show("Desactivar Windows Defender?`n`nEsto reduce la seguridad del sistema.", "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) { try { Set-MpPreference -DisableRealtimeMonitoring $true -EA 0; Set-MpPreference -MAPSReporting 0 -EA 0; Update-Status "Defender desactivado" "warning"; Write-Log "Defender desactivado" } catch { Update-Status "Error" "error" } }
    }},
    @{Name="ACTIVAR DEFENDER"; Desc="Reactiva Windows Defender"; Color="Success"; Action={
        try { Set-MpPreference -DisableRealtimeMonitoring $false -EA 0; Set-MpPreference -MAPSReporting 1 -EA 0; Update-Status "Defender activado" "success"; Write-Log "Defender activado" } catch { Update-Status "Error" "error" }
    }},
    @{Name="LIMPIAR TEMPORALES"; Desc="Elimina archivos temporales"; Color="Secondary"; Action={
        Update-Status "Limpiando temporales..."
        try { $before = (Get-PSDrive C).Used; Get-ChildItem "$env:TEMP\*" -Recurse -Force -EA 0 | Remove-Item -Recurse -Force -EA 0; Get-ChildItem "$env:windir\Temp\*" -Recurse -Force -EA 0 | Remove-Item -Recurse -Force -EA 0; $after = (Get-PSDrive C).Used; $freed = [math]::Round(($before - $after) / 1MB, 1); Update-Status "Temporales limpiados (~$freed MB)" "success"; Write-Log "Temporales: $freed MB" } catch { Update-Status "Error" "error" }
    }},
    @{Name="OPTIMIZAR RED"; Desc="Resetea TCP/IP, Winsock, DNS"; Color="Secondary"; Action={
        Update-Status "Optimizando red..."
        try { netsh int ip reset 2>&1 | Out-Null; netsh winsock reset 2>&1 | Out-Null; ipconfig /flushdns 2>&1 | Out-Null; Update-Status "Red optimizada - reinicia" "success"; Write-Log "Red optimizada" } catch { Update-Status "Error" "error" }
    }},
    @{Name="DESACTIVAR SERVICIOS"; Desc="Desactiva servicios innecesarios"; Color="Warning"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show("Desactivar servicios innecesarios?`nSysMain, WSearch, Xbox, DiagTrack, etc.", "SHADOWIEX", 4)
        if ($R -eq 6) { Update-Status "Desactivando servicios..."; @("SysMain","WSearch","XblAuthManager","XblGameSave","XboxNetApiSvc","XboxGipSvc","DiagTrack","dmwappushservice","PhoneSvc","WMPNetworkSvc") | ForEach-Object { try { Set-Service $_ -StartupType Disabled -EA 0; Stop-Service $_ -Force -EA 0 } catch {} }; Update-Status "Servicios deshabilitados" "success"; Write-Log "Servicios deshabilitados" }
    }},
    @{Name="HABILITAR SERVICIOS"; Desc="Re-habilita servicios de Windows"; Color="Info"; Action={
        Update-Status "Habilitando servicios..."; @("SysMain","WSearch","DiagTrack","dmwappushservice") | ForEach-Object { try { Set-Service $_ -StartupType Automatic -EA 0; Start-Service $_ -EA 0 } catch {} }; Update-Status "Servicios rehabilitados" "success"; Write-Log "Servicios rehabilitados"
    }},
    @{Name="DESACTIVAR ANIMACIONES"; Desc="Desactiva animaciones visuales"; Color="Primary"; Action={
        Update-Status "Desactivando animaciones..."
        try { Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value "0" -EA 0; Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "EnableTransparency" -Value 0 -EA 0; Update-Status "Animaciones desactivadas" "success"; Write-Log "Animaciones desactivadas" } catch { Update-Status "Error" "error" }
    }},
    @{Name="LIMPIAR CACHE ICONOS"; Desc="Reconstruye cache de iconos"; Color="Info"; Action={
        Update-Status "Limpiando cache de iconos..."
        try { Stop-Process -Name explorer -Force -EA 0; Start-Sleep -Seconds 2; Remove-Item "$env:LOCALAPPDATA\IconCache.db" -Force -EA 0; Remove-Item "$env:LOCALAPPDATA\Microsoft\Windows\Explorer\iconcache*" -Force -EA 0; Start-Process explorer.exe; Update-Status "Cache reconstruida" "success"; Write-Log "Cache iconos limpiada" } catch { Update-Status "Error" "error" }
    }},
    @{Name="VACIAR PAPELERA"; Desc="Vacia papelera de reciclaje"; Color="Secondary"; Action={
        Update-Status "Vaciando papelera..."; Clear-RecycleBin -Force -EA 0; Update-Status "Papelera vaciada" "success"; Write-Log "Papelera vaciada"
    }},
    @{Name="ADMIN. ARRANQUE"; Desc="Abre gestor de arranque del sistema"; Color="Primary"; Action={
        Update-Status "Abriendo administrador de arranque..."; Start-Process taskmgr.exe -ArgumentList "/0 /startup"; Write-Log "Admin arranque abierto"
    }}
)

$TweakY = 40; $TweakX = 15; $TCol = 0
foreach ($T in $TweaksList) {
    $Card = New-Card -X $TweakX -Y $TweakY -W 248 -H 90
    $TweakScroll.Controls.Add($Card)
    $Btn = New-Btn -Text $T.Name -X 10 -Y 10 -W 228 -H 36 -Color $T.Color
    $CurrTweakAction = $T.Action
    $Btn.Add_Click({ & $CurrTweakAction }.GetNewClosure())
    $Card.Controls.Add($Btn)
    $Card.Controls.Add((New-DescLabel -Text $T.Desc -X 10 -Y 55 -W 228 -H 18))
    $TCol++
    if ($TCol -ge 4) { $TCol = 0; $TweakX = 15; $TweakY += 98 } else { $TweakX += 256 }
}

# --- Seccion: REMOVER ANTIVIRUS ---
$AVSectionY = if ($TCol -eq 0) { $TweakY } else { $TweakY + 98 }
$AVSectionY += 15
$TweakScroll.Controls.Add((New-SectionTitle -Text "REMOVER ANTIVIRUS (DESINSTALACION FORZADA)" -X 15 -Y $AVSectionY))

$AVTools = @(
    @{Name="AVAST CLEAR"; Desc="Desinstalacion forzada de Avast (Modo Seguro recomendado)"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "AVAST CLEAR - Desinstalador oficial forzado`n`nAVISO: Se recomienda reiniciar en Modo Seguro antes de ejecutar.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando Avast Clear..."
            $avDest = Join-Path $env:TEMP "SHADOWIEX_avast_clear.exe"
            try {
                if (Test-Path $avDest) { Remove-Item -Force $avDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                # URL oficial desde la pagina de soporte de Avast
                (New-Object System.Net.WebClient).DownloadFile("https://honzik.avcdn.net/setup/avast-av/release/avast_av_clear.exe", $avDest)
                if ((Test-Path $avDest) -and (Get-Item $avDest).Length -gt 100KB) {
                    Update-Status "Avast Clear descargado - ejecutando..." "success"; Write-Log "Avast Clear ejecutado"
                    Start-Process $avDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $avDest) { Remove-Item -Force $avDest }
                Write-Log "Avast Clear fallback a pagina oficial"
                Start-Process "https://www.avast.com/en-us/uninstall-utility"
            }
        }
    }},
    @{Name="AVG CLEAR"; Desc="Desinstalacion forzada de AVG Antivirus"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "AVG CLEAR - Desinstalador oficial forzado`n`nAVISO: Se recomienda reiniciar en Modo Seguro antes de ejecutar.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando AVG Clear..."
            $avgDest = Join-Path $env:TEMP "SHADOWIEX_avg_clear.exe"
            try {
                if (Test-Path $avgDest) { Remove-Item -Force $avgDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                (New-Object System.Net.WebClient).DownloadFile("https://honzik.avcdn.net/setup/avast-av/release/avast_av_clear.exe", $avgDest)
                if ((Test-Path $avgDest) -and (Get-Item $avgDest).Length -gt 100KB) {
                    Update-Status "AVG Clear descargado - ejecutando..." "success"; Write-Log "AVG Clear ejecutado"
                    Start-Process $avgDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $avgDest) { Remove-Item -Force $avgDest }
                Write-Log "AVG Clear fallback a pagina oficial"
                Start-Process "https://support.avg.com/SupportArticle/virus-removal-tool"
            }
        }
    }},
    @{Name="MCAFEE MCPR"; Desc="McAfee Consumer Product Removal Tool"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "MCAFEE MCPR - Herramienta de remocion oficial`n`nEste proceso eliminara completamente McAfee del sistema.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando McAfee MCPR..."
            $mcDest = Join-Path $env:TEMP "SHADOWIEX_MCPR.exe"
            try {
                if (Test-Path $mcDest) { Remove-Item -Force $mcDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                (New-Object System.Net.WebClient).DownloadFile("https://download.mcafee.com/molbin/aff/landingpages/mcpr/MCPR.exe", $mcDest)
                if ((Test-Path $mcDest) -and (Get-Item $mcDest).Length -gt 100KB) {
                    Update-Status "McAfee MCPR descargado - ejecutando..." "success"; Write-Log "McAfee MCPR ejecutado"
                    Start-Process $mcDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $mcDest) { Remove-Item -Force $mcDest }
                Write-Log "McAfee MCPR fallback a pagina oficial"
                Start-Process "https://service.mcafee.com/webcenter/portal/McAfee/article/TS101331"
            }
        }
    }},
    @{Name="KASPERSKY REMOVE"; Desc="kavremover - Herramienta oficial de Kaspersky"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "KASPERSKY KAVREMOVER - Herramienta de remocion oficial`n`nEste proceso eliminara completamente Kaspersky del sistema.`nPuede requerir reinicio.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando Kaspersky kavremover..."
            $ksDest = Join-Path $env:TEMP "SHADOWIEX_kavremover.exe"
            try {
                if (Test-Path $ksDest) { Remove-Item -Force $ksDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                (New-Object System.Net.WebClient).DownloadFile("https://media.kaspersky.com/utilities/VirusUtilities/EN/kavremover.exe", $ksDest)
                if ((Test-Path $ksDest) -and (Get-Item $ksDest).Length -gt 100KB) {
                    Update-Status "Kaspersky kavremover descargado - ejecutando..." "success"; Write-Log "Kaspersky kavremover ejecutado"
                    Start-Process $ksDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $ksDest) { Remove-Item -Force $ksDest }
                Write-Log "Kaspersky kavremover fallback a pagina oficial"
                Start-Process "https://support.kaspersky.com/common/uninstall/1464"
            }
        }
    }},
    @{Name="NORTON REMOVE"; Desc="Norton Remove and Reinstall Tool"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "NORTON REMOVE AND REINSTALL - Herramienta oficial`n`nEste proceso eliminara completamente Norton del sistema.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando Norton Remove..."
            $nrDest = Join-Path $env:TEMP "SHADOWIEX_Norton_Removal.exe"
            try {
                if (Test-Path $nrDest) { Remove-Item -Force $nrDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                (New-Object System.Net.WebClient).DownloadFile("https://service.symantec.com/EXTERNAL/fresh/dispatch-main/v1/asset/nrntool/latest", $nrDest)
                if ((Test-Path $nrDest) -and (Get-Item $nrDest).Length -gt 100KB) {
                    Update-Status "Norton Remove descargado - ejecutando..." "success"; Write-Log "Norton Remove ejecutado"
                    Start-Process $nrDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $nrDest) { Remove-Item -Force $nrDest }
                Write-Log "Norton Remove fallback a pagina oficial"
                Start-Process "https://support.norton.com/sp/en/us/home/current/solutions/v93402178_EndUserProfile_en_us"
            }
        }
    }},
    @{Name="ESET REMOVER"; Desc="ESET Uninstaller Tool oficial"; Color="Danger"; Action={
        $R = [System.Windows.Forms.MessageBox]::Show(
            "ESET UNINSTALLER - Herramienta de remocion oficial`n`nEste proceso eliminara completamente productos ESET del sistema.`nPuede requerir reinicio en Modo Seguro.`n`nDeseas continuar?",
            "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($R -eq 6) {
            Update-Status "Descargando ESET Uninstaller..."
            $esDest = Join-Path $env:TEMP "SHADOWIEX_ESET_Uninstaller.exe"
            try {
                if (Test-Path $esDest) { Remove-Item -Force $esDest }
                [Net.ServicePointManager]::SecurityProtocol = 3072
                (New-Object System.Net.WebClient).DownloadFile("https://download.eset.com/com/eset/tools/uninstaller/ESETUninstaller.exe", $esDest)
                if ((Test-Path $esDest) -and (Get-Item $esDest).Length -gt 100KB) {
                    Update-Status "ESET Uninstaller descargado - ejecutando..." "success"; Write-Log "ESET Uninstaller ejecutado"
                    Start-Process $esDest -Verb RunAs
                } else { throw "descarga incompleta" }
            } catch {
                Update-Status "Descarga directa fallida - abriendo pagina oficial..." "warning"
                if (Test-Path $esDest) { Remove-Item -Force $esDest }
                Write-Log "ESET Uninstaller fallback a pagina oficial"
                Start-Process "https://support.eset.com/en/kb141/install-eset-uninstaller-tool"
            }
        }
    }}
)

$AVY = $AVSectionY + 30; $AVX = 15; $AVCol = 0
foreach ($AV in $AVTools) {
    $Card = New-Card -X $AVX -Y $AVY -W 248 -H 90
    $TweakScroll.Controls.Add($Card)
    $Btn = New-Btn -Text $AV.Name -X 10 -Y 10 -W 228 -H 36 -Color $AV.Color
    $CurrAVAction = $AV.Action
    $Btn.Add_Click({ & $CurrAVAction }.GetNewClosure())
    $Card.Controls.Add($Btn)
    $Card.Controls.Add((New-DescLabel -Text $AV.Desc -X 10 -Y 55 -W 228 -H 18))
    $AVCol++
    if ($AVCol -ge 4) { $AVCol = 0; $AVX = 15; $AVY += 98 } else { $AVX += 256 }
}

# --- Seccion: REMOVER OFFICE ---
$OfficeSectionY = if ($AVCol -eq 0) { $AVY } else { $AVY + 98 }
$OfficeSectionY += 15
$TweakScroll.Controls.Add((New-SectionTitle -Text "REMOVER OFFICE (DESINSTALACION FORZADA)" -X 15 -Y $OfficeSectionY))

$OfficeRemoveY = $OfficeSectionY + 30
# Card 1: Force Clean
$OC1 = New-Card -X 15 -Y $OfficeRemoveY -W 248 -H 90
$TweakScroll.Controls.Add($OC1)
$BtnOC1 = New-Btn -Text "OFFICE FORCE CLEAN" -X 10 -Y 10 -W 228 -H 36 -Color "Danger"
$BtnOC1.Add_Click({
    $R = [System.Windows.Forms.MessageBox]::Show(
        "OFFICE FORCE CLEAN - Desinstalacion forzada de Microsoft Office`n`nEste proceso eliminara TODAS las instalaciones de Office (C2R y MSI),`nlimpiara registros y archivos residuales.`n`nAVISO: Se requiere reinicio despues del proceso.`n`nDeseas continuar?",
        "SHADOWIEX", 4, [System.Windows.Forms.MessageBoxIcon]::Warning)
    if ($R -eq 6) {
        Update-Status "Generando script de limpieza Office..."
        try {
            $scriptContent = @'
# SHADOWIEX - Office Force Clean v1.0
$Host.UI.RawUI.WindowTitle = "SHADOWIEX - Office Force Clean"
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SHADOWIEX - Office Force Clean" -ForegroundColor Cyan
Write-Host "  Desinstalacion forzada de Office" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# --- PASO 1: Cerrar procesos de Office ---
Write-Host "[1/7] Cerrando procesos de Office..." -ForegroundColor Yellow
$officeProcs = @("WINWORD","EXCEL","OUTLOOK","POWERPNT","MSACCESS","ONENOTE","MSPUB","MSQUERY",
                 "LYNC","SKYPE","TEAMS","CLICKTORUN","OFFICETELEMETRY","MSOSYNC","GROOVE",
                 "ONEDRIVE","WINPROJ","VISIO","MSMPENG","MSASCUI","SECHEALTH")
$killed = 0
$officeProcs | ForEach-Object {
    try { $p = Get-Process -Name $_ -EA 0; if ($p) { Stop-Process -Name $_ -Force -EA 0; $killed++ } } catch {}
}
Start-Sleep -Seconds 2
Write-Host "  Procesos cerrados: $killed" -ForegroundColor Gray

# --- PASO 2: Detener servicios de Office ---
Write-Host "[2/7] Deteniendo servicios de Office..." -ForegroundColor Yellow
$officeSvcs = @("ClickToRunSvc","osppsvc","OfficeSvc","ose64","ose")
$officeSvcs | ForEach-Object {
    try { Stop-Service -Name $_ -Force -EA 0; Set-Service -Name $_ -StartupType Disabled -EA 0 } catch {}
}
Start-Sleep -Seconds 1

# --- PASO 3: Desinstalar Office ClickToRun ---
Write-Host "[3/7] Desinstalando Office ClickToRun..." -ForegroundColor Yellow
$ctrExe = "$env:CommonProgramFiles\Microsoft Shared\ClickToRun\OfficeClickToRun.exe"
if (Test-Path $ctrExe) {
    Write-Host "  C2R detectado: $ctrExe" -ForegroundColor Gray
    try {
        Stop-Process -Name "OfficeClickToRun" -Force -EA 0
        Start-Sleep -Seconds 2
        # Leer productos instalados
        $regPath = "HKLM:\SOFTWARE\Microsoft\Office\ClickToRun\Configuration"
        if (Test-Path $regPath) {
            $products = (Get-ItemProperty $regPath -EA 0).ProductReleaseIds
            if ($products) {
                Write-Host "  Productos C2R: $products" -ForegroundColor Gray
            }
        }
        # Ejecutar desinstalacion C2R
        $proc = Start-Process $ctrExe -ArgumentList "scenario=install scenariosubtype=uninstall level=1" -Wait -PassThru -EA 0
        if ($proc.ExitCode -eq 0) { Write-Host "  C2R desinstalado correctamente" -ForegroundColor Green }
        else { Write-Host "  C2R proceso terminado (codigo: $($proc.ExitCode))" -ForegroundColor DarkYellow }
    } catch { Write-Host "  Error desinstalando C2R: $_" -ForegroundColor Red }
} else {
    Write-Host "  ClickToRun no encontrado" -ForegroundColor Gray
}

# --- PASO 4: Desinstalar Office MSI ---
Write-Host "[4/7] Buscando instalaciones Office MSI..." -ForegroundColor Yellow
$uninstallPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
)
$msiCount = 0
$uninstallPaths | ForEach-Object {
    Get-ItemProperty $_ -EA 0 | Where-Object {
        $_.DisplayName -match "Microsoft Office" -and $_.DisplayName -notmatch "Viewer|Compatibility|Update|Shared"
    } | ForEach-Object {
        $name = $_.DisplayName
        $uninstallStr = $_.UninstallString
        Write-Host "  Encontrado: $name" -ForegroundColor Gray
        if ($uninstallStr) {
            try {
                if ($uninstallStr -match "msiexec.*\{([A-F0-9\-]+)\}") {
                    $guid = $Matches[1]
                    Write-Host "    MSI desinstalando ($guid)..." -ForegroundColor DarkGray
                    Start-Process msiexec.exe -ArgumentList "/x `"$guid`" /qn /norestart" -Wait -EA 0
                } elseif ($uninstallStr -match "msiexec") {
                    $cmd = $uninstallStr -replace "/I","/X"
                    $cmd += " /qn /norestart"
                    Start-Process cmd -ArgumentList "/c `"$cmd`"" -Wait -EA 0
                } else {
                    $cmd = $uninstallStr
                    if ($cmd -notmatch "/quiet|/qn") { $cmd += " /quiet /norestart" }
                    Start-Process cmd -ArgumentList "/c `"$cmd`"" -Wait -EA 0
                }
                $msiCount++
                Write-Host "    Desinstalado" -ForegroundColor Green
            } catch { Write-Host "    Error: $_" -ForegroundColor Red }
        }
    }
}
if ($msiCount -eq 0) { Write-Host "  No se encontraron instalaciones MSI" -ForegroundColor Gray }

# --- PASO 5: Limpiar registros de Office ---
Write-Host "[5/7] Limpiando registros de Office..." -ForegroundColor Yellow
$regKeys = @(
    "HKLM:\SOFTWARE\Microsoft\Office",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Office",
    "HKCU:\SOFTWARE\Microsoft\Office",
    "HKLM:\SOFTWARE\Microsoft\Office\ClickToRun",
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*"
)
$regCleaned = 0
foreach ($rk in $regKeys) {
    try { Remove-Item -Path $rk -Recurse -Force -EA 0; $regCleaned++ } catch {}
}
# Limpiar entradas especificas de Office en Uninstall
$uninstallPaths | ForEach-Object {
    Get-ItemProperty $_ -EA 0 | Where-Object { $_.DisplayName -match "Microsoft Office" } | ForEach-Object {
        $keyPath = $_.PSPath
        try { Remove-Item -Path $keyPath -Recurse -Force -EA 0; $regCleaned++ } catch {}
    }
}
Write-Host "  Registros limpiados: $regCleaned" -ForegroundColor Gray

# --- PASO 6: Limpiar archivos residuales ---
Write-Host "[6/7] Eliminando archivos residuales..." -ForegroundColor Yellow
$folders = @(
    "$env:ProgramFiles\Microsoft Office",
    "${env:ProgramFiles(x86)}\Microsoft Office",
    "$env:ProgramFiles\Microsoft Office 15",
    "$env:ProgramFiles\Microsoft Office 16",
    "$env:ProgramFiles\Microsoft Office\root",
    "${env:ProgramFiles(x86)}\Microsoft Office\root",
    "$env:CommonProgramFiles\Microsoft Shared\ClickToRun",
    "${env:CommonProgramFiles(x86)}\Microsoft Shared\ClickToRun",
    "$env:CommonProgramFiles\microsoft shared\Office16",
    "${env:CommonProgramFiles(x86)}\microsoft shared\Office16",
    "$env:LOCALAPPDATA\Microsoft\Office",
    "$env:LOCALAPPDATA\Microsoft\Office16.0",
    "$env:APPDATA\Microsoft\Office",
    "$env:APPDATA\Microsoft\Templates",
    "$env:ProgramData\Microsoft\Office",
    "$env:ProgramData\Microsoft\ClickToRun"
)
$folderCount = 0
$sizeFreed = 0
foreach ($f in $folders) {
    if (Test-Path $f) {
        try {
            $size = (Get-ChildItem $f -Recurse -Force -EA 0 | Measure-Object -Property Length -Sum -EA 0).Sum
            $sizeFreed += $size
            Remove-Item -Path $f -Recurse -Force -EA 0
            $folderCount++
        } catch {}
    }
}
$freedMB = [math]::Round($sizeFreed / 1MB, 1)
Write-Host "  Carpetas eliminadas: $folderCount (~$freedMB MB)" -ForegroundColor Gray

# --- PASO 7: Resumen ---
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  LIMPIEZA COMPLETADA" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Procesos cerrados:    $killed" -ForegroundColor White
Write-Host "  Instalaciones MSI:    $msiCount" -ForegroundColor White
Write-Host "  Registros limpiados:  $regCleaned" -ForegroundColor White
Write-Host "  Carpetas eliminadas:  $folderCount (~$freedMB MB)" -ForegroundColor White
Write-Host ""
Write-Host "  IMPORTANTE: Reinicia el equipo para completar la limpieza." -ForegroundColor Yellow
Write-Host ""
Read-Host "Presiona Enter para cerrar"
'@
            $scriptPath = Join-Path $env:TEMP "SHADOWIEX_OfficeForceClean.ps1"
            $scriptContent | Out-File $scriptPath -Encoding UTF8 -Force
            Update-Status "Ejecutando Office Force Clean..." "success"
            Write-Log "Office Force Clean ejecutado"
            Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`"" -Verb RunAs
        } catch { Update-Status "Error: $_" "error" }
    }
}.GetNewClosure())
$OC1.Controls.Add($BtnOC1)
$OC1.Controls.Add((New-DescLabel -Text "Elimina Office C2R+MSI, registros y archivos" -X 10 -Y 55 -W 228 -H 18))

# Card 2: Official Microsoft Tool
$OC2 = New-Card -X 271 -Y $OfficeRemoveY -W 248 -H 90
$TweakScroll.Controls.Add($OC2)
$BtnOC2 = New-Btn -Text "OFFICE TOOL OFICIAL" -X 10 -Y 10 -W 228 -H 36 -Color "Secondary"
$BtnOC2.Add_Click({
    Update-Status "Abriendo herramienta oficial Microsoft..."
    try {
        Start-Process "https://aka.ms/OfficeUninstall"
        Write-Log "Office official uninstall tool abierto"
    } catch { Update-Status "Error abriendo herramienta" "error" }
})
$OC2.Controls.Add($BtnOC2)
$OC2.Controls.Add((New-DescLabel -Text "Abre la herramienta oficial de Microsoft para desinstalar Office" -X 10 -Y 55 -W 228 -H 18))

# ============================================================================
#  CONFIG TAB
# ============================================================================
$ConfigScroll = New-Object System.Windows.Forms.Panel
$ConfigScroll.Dock = [System.Windows.Forms.DockStyle]::Fill
$ConfigScroll.AutoScroll = $true
$ConfigScroll.BackColor = $Global:Theme.BG
$TabConfig.Controls.Add($ConfigScroll)

$WG = Test-Winget; $CH = Test-Choco; $masFound = Find-MAS

$ConfigScroll.Controls.Add((New-SectionTitle -Text "HERRAMIENTAS DISPONIBLES" -X 15 -Y 10))

$toolsY = 38
$wgVal = if($WG){"Instalado"}else{"No disponible"}
$wgClr = if($WG){$Global:Theme.Success}else{$Global:Theme.Danger}
Add-InfoRow -Parent $ConfigScroll -Label "Winget:" -Value $wgVal -X 20 -Y $toolsY -ValueColor $wgClr
$toolsY += 26
$chVal = if($CH){"Instalado"}else{"No disponible"}
$chClr = if($CH){$Global:Theme.Success}else{$Global:Theme.Danger}
Add-InfoRow -Parent $ConfigScroll -Label "Chocolatey:" -Value $chVal -X 20 -Y $toolsY -ValueColor $chClr
$toolsY += 26
$masVal = if($masFound){"Encontrado"}else{"No encontrado"}
$masClr = if($masFound){$Global:Theme.Success}else{$Global:Theme.Warning}
Add-InfoRow -Parent $ConfigScroll -Label "MAS_AIO.cmd:" -Value $masVal -X 20 -Y $toolsY -ValueColor $masClr
$toolsY += 36

$ConfigScroll.Controls.Add((New-SectionTitle -Text "INFORMACION DEL SISTEMA" -X 15 -Y $toolsY))
$toolsY += 28

$OS = Get-CimInstance Win32_OperatingSystem; $CS = Get-CimInstance Win32_ComputerSystem; $MB = Get-CimInstance Win32_BaseBoard

$sysData = @(
    @{L="Sistema:"; V=$OS.Caption},
    @{L="Version:"; V="Build $($OS.BuildNumber) ($($OS.OSArchitecture))"},
    @{L="Fabricante:"; V=$CS.Manufacturer},
    @{L="Modelo:"; V=$CS.Model},
    @{L="Placa Base:"; V="$($MB.Manufacturer) $($MB.Product)"},
    @{L="Procesador:"; V=$(try{(Get-CimInstance Win32_Processor).Name}catch{"N/A"})},
    @{L="RAM Total:"; V="$([math]::Round($CS.TotalPhysicalMemory / 1GB, 2)) GB"},
    @{L="Usuario:"; V="$env:USERDOMAIN\$env:USERNAME"},
    @{L="Equipo:"; V=$env:COMPUTERNAME},
    @{L="Instalado:"; V=$(try{$OS.InstallDate.ToString("yyyy-MM-dd")}catch{"N/A"})},
    @{L="Ultimo Arranque:"; V=$(try{$OS.LastBootUpTime.ToString("yyyy-MM-dd HH:mm")}catch{"N/A"})}
)
foreach ($s in $sysData) {
    Add-InfoRow -Parent $ConfigScroll -Label $s.L -Value $s.V -X 20 -Y $toolsY
    $toolsY += 24
}

$toolsY += 12
$ConfigScroll.Controls.Add((New-SectionTitle -Text "ACCIONES RAPIDAS" -X 15 -Y $toolsY))
$toolsY += 28

$quickBtns = @(
    @{N="MSINFO32"; X=15; C="Info"; A={Start-Process msinfo32.exe}},
    @{N="DISCOS"; X=145; C="Info"; A={Start-Process diskmgmt.msc}},
    @{N="DISPOSITIVOS"; X=275; C="Info"; A={Start-Process devmgmt.msc}},
    @{N="REGEDIT"; X=405; C="Warning"; A={Start-Process regedit.exe}},
    @{N="SERVICIOS"; X=15; C="Secondary"; Y=38; A={Start-Process services.msc}},
    @{N="TAREAS"; X=145; C="Secondary"; Y=38; A={Start-Process taskmgr.exe}},
    @{N="EVENTOS"; X=275; C="Secondary"; Y=38; A={Start-Process eventvwr.msc}},
    @{N="LIMPIEZA DISCO"; X=405; C="Success"; Y=38; A={Start-Process cleanmgr.exe}}
)
foreach ($qb in $quickBtns) {
    $qy = if ($qb.Y) { $toolsY + $qb.Y } else { $toolsY }
    $btn = New-Btn -Text $qb.N -X $qb.X -Y $qy -W 120 -H 32 -Color $qb.C
    $currQBAction = $qb.A
    $btn.Add_Click({ & $currQBAction }.GetNewClosure())
    $ConfigScroll.Controls.Add($btn)
}

$toolsY += 82

# --- Tarjeta: sitio oficial ---
$WebCard = New-Card -X 530 -Y $toolsY -W 380 -H 70 -Accent "Accent"
$ConfigScroll.Controls.Add($WebCard)
$WebCard.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = "SITIO OFICIAL"; Location = New-Object System.Drawing.Point(12, 8)
    Size = New-Object System.Drawing.Size(200, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted
}))
$WebCard.Controls.Add((New-Btn -Text "PAGINA WEB" -X 12 -Y 32 -W 175 -H 28 -Color "Primary" -Tooltip "Abrir la pagina oficial de descargas de SHADOWIEX" -Action { Start-Process "https://shadowiex.vercel.app" }))
$WebCard.Controls.Add((New-Btn -Text "GITHUB" -X 195 -Y 32 -W 173 -H 28 -Color "Secondary" -Tooltip "Abrir el repositorio en GitHub" -Action { Start-Process "https://github.com/WalterShadow2001/shadowiex" }))

$CreditPanel = New-Object System.Windows.Forms.Panel
$CreditPanel.Location = New-Object System.Drawing.Point(15, $toolsY)
$CreditPanel.Size = New-Object System.Drawing.Size(500, 70)
$CreditPanel.BackColor = $Global:Theme.Surface
$ConfigScroll.Controls.Add($CreditPanel)
$CreditPanel.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "SHADOWIEX v16.0 Professional PC Toolkit"; Location = New-Object System.Drawing.Point(15, 10); Size = New-Object System.Drawing.Size(470, 20); Font = $Global:Fonts.Header; ForeColor = $Global:Theme.TextDim}))
$CreditPanel.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "Creado por WDPN (WalterShadow2001)"; Location = New-Object System.Drawing.Point(15, 32); Size = New-Object System.Drawing.Size(470, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextMuted}))
$CreditPanel.Controls.Add((New-Object System.Windows.Forms.Label -Property @{Text = "github.com/WalterShadow2001/shadowiex  |  shadowiex.vercel.app"; Location = New-Object System.Drawing.Point(15, 50); Size = New-Object System.Drawing.Size(470, 16); Font = $Global:Fonts.Small; ForeColor = $Global:Theme.TextDim}))

# ============================================================================
#  STATUS BAR
# ============================================================================
$StatusStrip = New-Object System.Windows.Forms.StatusStrip
$StatusStrip.BackColor = $Global:Theme.Surface
$StatusStrip.Font = $Global:Fonts.Small
$StatusStrip.Padding = New-Object System.Windows.Forms.Padding(0, 0, 10, 0)

$Global:StatusLabel = New-Object System.Windows.Forms.ToolStripStatusLabel
$Global:StatusLabel.Text = "  Listo"
$Global:StatusLabel.ForeColor = $Global:Theme.TextMuted
$StatusStrip.Items.Add($Global:StatusLabel)

$Sep1 = New-Object System.Windows.Forms.ToolStripStatusLabel
$Sep1.Text = "  |"; $Sep1.ForeColor = $Global:Theme.Border
$StatusStrip.Items.Add($Sep1)

$WGStatus = New-Object System.Windows.Forms.ToolStripStatusLabel
$WGStatus.Text = "  Winget: $(if($WG){'OK'}else{'NO'})"; $WGStatus.ForeColor = if($WG){$Global:Theme.Success}else{$Global:Theme.Danger}
$StatusStrip.Items.Add($WGStatus)

$CHStatus = New-Object System.Windows.Forms.ToolStripStatusLabel
$CHStatus.Text = "  Choco: $(if($CH){'OK'}else{'NO'})"; $CHStatus.ForeColor = if($CH){$Global:Theme.Success}else{$Global:Theme.Danger}
$StatusStrip.Items.Add($CHStatus)

$MASStatusBar = New-Object System.Windows.Forms.ToolStripStatusLabel
$MASStatusBar.Text = "  MAS: $(if($masFound){'OK'}else{'--'})"; $MASStatusBar.ForeColor = if($masFound){$Global:Theme.Success}else{$Global:Theme.Warning}
$StatusStrip.Items.Add($MASStatusBar)

# Leyenda derecha - Creado por
$CreditSpring = New-Object System.Windows.Forms.ToolStripStatusLabel
$CreditSpring.Spring = $true
$StatusStrip.Items.Add($CreditSpring)

$CreditLabel = New-Object System.Windows.Forms.ToolStripStatusLabel
$CreditLabel.Text = "Creado por Walter D.P.  "
$CreditLabel.ForeColor = $Global:Theme.Primary
$CreditLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Italic)
$CreditLabel.Alignment = [System.Windows.Forms.ToolStripItemAlignment]::Right
$StatusStrip.Items.Add($CreditLabel)

$Global:Form.Controls.Add($StatusStrip)

# ============================================================================
#  INICIAR
# ============================================================================
Write-Log "SHADOWIEX v16.0 iniciado"
Update-Status "SHADOWIEX v16.0 Professional - Listo"
[void]$Global:Form.ShowDialog()