# 🎵 Canciones Que Me Recuerdan A Ti

Proyecto especial de música dedicado con amor.

## 📁 Estructura del Proyecto

```
proyecto-canciones/
├── index.html                    # Página principal
├── musicas/                      # Carpeta de canciones
│   ├── like-you-do-joji/
│   │   ├── audio.mp3            # ⚠️ NECESITAS AGREGAR TUS ARCHIVOS MP3
│   │   └── foto.jpg             # ⚠️ NECESITAS AGREGAR TUS IMÁGENES
│   ├── die-for-you-the-weeknd/
│   ├── como-tu-magic-music-box-leon-larregui/
│   ├── beso-josean-log/
│   ├── i-wanna-be-yours-arctic-monkeys/
│   ├── sabor-a-chocolate-elefante/
│   ├── entre-canibales-soda-stereo/
│   ├── querer-querernos-canserbero/
│   ├── birdie-leon-larregui/
│   ├── locos-leon-larregui/
│   ├── piel-canela-los-panchos/
│   └── labios-rotos-zoe/
└── README.md                     # Este archivo
```

## 🚀 Instrucciones Paso a Paso

### PASO 1: Preparar tus archivos localmente

1. **Descarga** esta carpeta completa del proyecto
2. **Copia** tus archivos MP3 y JPG en las carpetas correspondientes:
   - Cada carpeta necesita:
     - `audio.mp3` (tu canción)
     - `foto.jpg` (la portada/imagen)
3. **Verifica** que todas las carpetas tengan sus archivos

### PASO 2: Crear repositorio en GitHub

1. Ve a [GitHub.com](https://github.com)
2. Click en el botón **"New"** (o el ícono +)
3. Nombre sugerido: `canciones-para-ti` (o el que prefieras)
4. Puedes dejarlo **Público** o **Privado** (GitHub Pages funciona en ambos)
5. **NO** marques ninguna opción de inicialización
6. Click en **"Create repository"**

### PASO 3: Subir tu proyecto a GitHub

Abre la terminal (o Git Bash en Windows) en la carpeta de tu proyecto y ejecuta:

```bash
# 1. Inicializar Git en tu proyecto
git init

# 2. Agregar todos los archivos
git add .

# 3. Hacer el primer commit
git commit -m "Proyecto de canciones para mi novia 💕"

# 4. Renombrar rama a main
git branch -M main

# 5. Conectar con tu repositorio de GitHub
# ⚠️ Reemplaza TU-USUARIO y TU-REPOSITORIO con tus datos
git remote add origin https://github.com/TU-USUARIO/TU-REPOSITORIO.git

# 6. Subir todo a GitHub
git push -u origin main
```

**Nota:** La primera vez te pedirá tu usuario y contraseña de GitHub (o token de acceso personal).

### PASO 4: Activar GitHub Pages

1. Ve a tu repositorio en GitHub
2. Click en **"Settings"** (⚙️ Configuración)
3. En el menú izquierdo, busca **"Pages"**
4. En **"Branch"**, selecciona:
   - Branch: **main**
   - Folder: **/ (root)**
5. Click en **"Save"**
6. ¡Espera 1-2 minutos!

### PASO 5: ¡Listo! 🎉

Tu proyecto estará disponible en:
```
https://TU-USUARIO.github.io/TU-REPOSITORIO
```

Por ejemplo, si tu usuario es `pablo123` y tu repo es `canciones-para-ti`:
```
https://pablo123.github.io/canciones-para-ti
```

## ⚠️ Consideraciones Importantes

### Límites de GitHub
- **100MB por archivo**: Si algún MP3 pesa más, necesitarás comprimirlo
- **1GB total del repositorio**: Es bastante espacio, pero ten en cuenta

### Privacidad
- El código siempre será visible si el repo es público
- La contraseña (la fecha) está en el código HTML
- Si quieres más seguridad, puedes hacer el repo privado (GitHub Pages aún funcionará)

### Formato de archivos
- Audio: `.mp3` (asegúrate de que tengan este nombre exacto: `audio.mp3`)
- Imágenes: `.jpg` (asegúrate de que tengan este nombre exacto: `foto.jpg`)

## 🔧 Si algo sale mal

### Error: "Permission denied"
Necesitas configurar tu autenticación de Git. Usa un [Personal Access Token](https://github.com/settings/tokens).

### Error: "File too large"
Comprime el archivo MP3. Puedes usar herramientas online como:
- [MP3Smaller](https://www.mp3smaller.com/)
- [Online Audio Converter](https://online-audio-converter.com/)

### El sitio no carga
- Espera 2-5 minutos después de activar GitHub Pages
- Verifica que el archivo se llame exactamente `index.html`
- Revisa en Settings > Pages que esté activado

## 📞 Contacto

Si tienes problemas, revisa:
1. Que todos los archivos estén en las carpetas correctas
2. Que los nombres sean exactos (`audio.mp3` y `foto.jpg`)
3. Que hayas esperado unos minutos después de activar Pages

---

💕 Hecho con amor para alguien especial
