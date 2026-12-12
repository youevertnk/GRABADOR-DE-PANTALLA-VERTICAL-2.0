# Grabador vertical que sigue al mouse

Programa para Windows que graba la pantalla en **formato vertical (9:16)** siguiendo el puntero del mouse, ideal para videos de celular (TikTok, Reels, Shorts, WhatsApp). Incluye interfaz gráfica y audio.

## Características

- Interfaz para configurar todo antes de grabar, con vista previa de la escala (zoom).
- La cámara sigue al mouse con movimiento suave, o se queda quieta hasta que el mouse sale del recuadro.
- Zoom en vivo con **Alt + rueda del mouse** (la rueda sola sigue haciendo scroll normal).
- Marco rojo en pantalla que muestra el área grabada (no sale en el video).
- Puntero amarillo resaltado en el video.
- Audio: micrófono y/o sonido del PC (WASAPI loopback), mezclados en el video final.
- Formatos: 9:16 (1080x1920 y 720x1280), 4:5 y cuadrado.
- Salida en MP4 H.264, compatible con celulares.

## Controles durante la grabación

| Tecla | Acción |
|---|---|
| Alt + rueda | Zoom en vivo |
| F5 | Fijar / soltar la cámara |
| F6 / F7 | Acercar / alejar |
| F8 | Volver al zoom inicial |
| F9 | Detener y guardar |

## Instalación

Requiere Windows y Python 3.10 o superior.

```
python -m pip install -r requirements.txt
python grabador_con_audio_FINAL.py
```

También puedes hacer doble clic en `ABRIR_GRABADOR.bat`.

## Crear el .exe

Haz doble clic en `CREAR_EXE.bat`. Genera `dist/GrabadorVertical.exe` con todo incluido (no necesita Python).

> Windows SmartScreen o el antivirus pueden avisar al abrirlo, algo común en programas de PyInstaller que leen teclado y mouse. Compílalo tú mismo desde este código si prefieres no confiar en un binario ajeno.

## Notas

- Si usas parlantes en vez de audífonos, el micrófono también captará el sonido del PC.
- El audio del PC solo funciona en Windows.
