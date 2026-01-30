# 🤖 SaludamePC - v1.0

¡Hola! 👋 Gracias por el interés en este proyecto. **SaludamePC** está diseñado para darle un toque personal y humano al inicio de tu jornada tecnológica.

---

## 🌟 ¿Qué hace este proyecto?
Haz que tu PC te reciba con voz cada vez que la enciendas. El script detecta automáticamente el contexto para saludarte de forma inteligente:

* 👤 **Personalizado:** Te llama por tu nombre.
* 🕒 **Contextual:** Saluda según la hora (Buenos días, tardes o noches).
* 📅 **Informativo:** Te dice la fecha actual, la hora exacta y el clima.
* 💡 **Inspirador:** Finaliza con una frase célebre para empezar bien el día.

---

## 🛠️ Estructura del Proyecto
El proyecto consta de **3 archivos** que debes configurar:

| Archivo | Ubicación Recomendada | Función |
| :--- | :--- | :--- |
| 📄 `lanzador-saludo.vbs` | `shell:startup` | Lanza el script de forma invisible al iniciar Windows. |
| 📜 `saludo de voz.ps1` | `C:\Scripts\` | Contiene toda la lógica (puedes editarlo a tu gusto). |
| 📝 `frases.txt` | `C:\Scripts\` | Diccionario de frases célebres personalizables. |

---

## 🚀 Guía de Instalación

Sigue estos sencillos pasos para ponerlo en marcha:

### 1. Preparar la carpeta de scripts
1. Crea una carpeta en `C:\Scripts`.
2. Pega allí los archivos `saludo de voz.ps1` y `frases.txt`.
3. *Opcional:* Abre el archivo `.ps1` y ajusta los detalles según tu necesidad.

### 2. Configurar el inicio automático
1. Presiona la tecla `Windows + R`.
2. Escribe `shell:startup` y presiona Enter.
3. Pega el archivo `lanzador-saludo.vbs` en esa carpeta.

---

## ⚙️ Requisitos
* 💻 Windows 10 u 11.
* 🐚 PowerShell (con permisos para ejecutar scripts).
* 🌐 Conexión a internet (para obtener los datos del clima).

---

## ✨ ¡Disfruta mi proyecto!
Si tienes alguna idea para mejorarlo, ¡no dudes en comentarlo! 🚀

---
> Hecho con ❤️ para automatizar tu bienvenida al mundo digital.
