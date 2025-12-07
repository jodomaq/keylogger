# Keylogger en Python

⚠️ **ADVERTENCIA**: Este software es solo para fines educativos. El uso no autorizado de keyloggers puede ser ilegal. Asegúrate de tener permiso explícito antes de usar esta herramienta.

## Características

- Registro de todas las pulsaciones de teclas
- Envío periódico de logs por correo electrónico
- Configuración mediante variables de entorno (seguro)
- Manejo robusto de errores
- Registro con timestamps

## Instalación

```bash
pip install -r requirements.txt
```

## Configuración

1. Copia el archivo `.env.example` a `.env`:
   ```bash
   copy .env.example .env
   ```

2. Edita `.env` con tus credenciales:
   - Para Gmail, necesitas una "App Password" (no tu contraseña normal)
   - Ve a: https://myaccount.google.com/apppasswords
   - Genera una contraseña de aplicación y úsala en `KEYLOGGER_PASSWORD`

3. Configura el intervalo de envío en segundos (opcional)

## Uso

### Con envío de correo:
```bash
# Windows PowerShell
$env:KEYLOGGER_EMAIL="tu_correo@gmail.com"
$env:KEYLOGGER_PASSWORD="tu_app_password"
$env:KEYLOGGER_DEST_EMAIL="destino@gmail.com"
$env:KEYLOGGER_INTERVAL="3600"
python keylogger.py
```

### Solo registro local (sin correo):
```bash
python keylogger.py
```

El log se guardará en `keylogger.log`.

## Detener el programa

Presiona `Ctrl+C` en la terminal donde se está ejecutando.

## Mejoras implementadas

✅ Uso de variables de entorno para credenciales (más seguro)
✅ Eliminación de credenciales hardcodeadas
✅ Threading para envío periódico de logs sin bloquear el keylogger
✅ Manejo robusto de errores y excepciones específicas
✅ Validación de archivos antes de enviar
✅ Logging mejorado con encoding UTF-8
✅ Manejo de más teclas especiales (Tab, Backspace)
✅ Documentación y ejemplos
✅ Código más limpio y modular

## Consideraciones de seguridad

- **Nunca** subas archivos `.env` con credenciales a repositorios públicos
- Usa "App Passwords" de Gmail en lugar de tu contraseña principal
- Este programa requiere permisos de administrador en algunos sistemas
- Algunos antivirus pueden detectarlo como malware (es esperado para keyloggers)
