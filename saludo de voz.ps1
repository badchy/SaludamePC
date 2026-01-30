<#
    .SYNOPSIS
    Script de saludo por voz (TTS) al iniciar Windows.
    Corregido para Ing. Basilio.
#>

# === CONFIGURACIÓN ===
$Owner = "Ingeniero Basilio"
$rutaFrases = "C:\Scripts\frases.txt" # ¡Asegúrate de que esta carpeta y archivo existan!

# Cargar librerías de voz
Add-Type -AssemblyName System.Speech
$synth = New-Object System.Speech.Synthesis.SpeechSynthesizer

# Intentar configurar una voz en español
$vozEspanol = $synth.GetInstalledVoices() | Where-Object { $_.VoiceInfo.Culture -like "es-*" } | Select-Object -First 1
if ($vozEspanol) {
    $synth.SelectVoice($vozEspanol.VoiceInfo.Name)
}

$mensajeFinal = ""

# =======================================================
# 1. LÓGICA DE SALUDO (HORA)
# =======================================================
$hora = (Get-Date).Hour
$minutos = (Get-Date).Minute
$saludo = ""

if ($hora -ge 5 -and $hora -lt 12) {
    $saludo = "Buenos días"
}
# CORRECCIÓN: Se agregó "-and" antes de "$hora -le 18"
elseif ($hora -ge 12 -and $hora -le 18) {
    if ($hora -eq 18 -and $minutos -ge 31) {
        $saludo = "Buenas noches"
    } else {
        $saludo = "Buenas tardes"
    }
}
else {
    $saludo = "Buenas noches"
}

$mensajeFinal += "$saludo $Owner. "

# =======================================================
# 2. CLIMA (API Open-Meteo)
# =======================================================
# Verificación rápida de conexión
$hayInternet = Test-Connection -ComputerName 8.8.8.8 -Count 1 -Quiet

if ($hayInternet) {
    try {
        # Lima
        $url = "https://api.open-meteo.com/v1/forecast?latitude=-12.04&longitude=-77.04&current_weather=true&timezone=America%2FLima"
        $response = Invoke-RestMethod -Uri $url -Method Get -ErrorAction Stop
        
        $temp = [math]::Round($response.current_weather.temperature)
        $code = $response.current_weather.weathercode
        
        $estado = switch ($code) {
            0 {"despejado"}
            {$_ -ge 1 -and $_ -le 3} {"nublado"}
            45 {"con niebla"}
            {$_ -ge 51 -and $_ -le 67} {"con lluvia"}
            {$_ -ge 80 -and $_ -le 99} {"con tormenta"}
            Default {"normal"}
        }
        
        $culture = [System.Globalization.CultureInfo]::CreateSpecificCulture("es-PE")
        $fechaTexto = (Get-Date).ToString("dddd dd 'de' MMMM", $culture)

        $mensajeFinal += "Hoy es $fechaTexto. En Lima, el clima está $estado con $temp grados. "
    }
    catch {
        $mensajeFinal += "No pude obtener los datos del clima. "
    }
}

# =======================================================
# 3. FRASE CÉLEBRE
# =======================================================
$diaSemana = (Get-Date).DayOfWeek 
$tipoMensaje = ""

switch ($diaSemana) {
    "Monday"    { $tipoMensaje = "INSPIRADOR" }
    "Tuesday"   { $tipoMensaje = "OPTIMISTA" }
    "Wednesday" { $tipoMensaje = "OPTIMISTA" }
    "Thursday"  { $tipoMensaje = "OPTIMISTA" }
    "Friday"    { $tipoMensaje = "JUERGA" }
    "Saturday"  { $tipoMensaje = "RELAX" }
    "Sunday"    { $tipoMensaje = "RELAX" }
}

if (Test-Path $rutaFrases) {
    $contenido = Get-Content $rutaFrases -Encoding UTF8
    $frasesCandidatas = @()

    foreach ($linea in $contenido) {
        if ($linea -match ";") {
            $partes = $linea -split ";"
            # Verificamos que la línea tenga las 2 partes antes de procesar
            if ($partes.Count -ge 2) {
                $texto = $partes[0]
                $cat = $partes[1].Trim().ToUpper()
                if ($cat -eq $tipoMensaje) {
                    $frasesCandidatas += $texto
                }
            }
        }
    }

    if ($frasesCandidatas.Count -gt 0) {
        $fraseSeleccionada = $frasesCandidatas | Get-Random
        $mensajeFinal += "La frase de hoy es: $fraseSeleccionada"
    }
}

# =======================================================
# 4. HABLAR
# =======================================================
$synth.Speak($mensajeFinal)