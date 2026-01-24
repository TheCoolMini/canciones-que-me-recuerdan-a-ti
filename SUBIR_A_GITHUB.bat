@echo off
chcp 65001 >nul
color 0A
echo ═══════════════════════════════════════════════════════════════
echo   SUBIENDO PROYECTO A GITHUB
echo ═══════════════════════════════════════════════════════════════
echo.
echo 📁 Carpeta del proyecto: C:\Users\pablo\OneDrive\Desktop\proyecto-canciones
echo 🌐 Repositorio: https://github.com/TheCoolMini/canciones-que-me-recuerdan-a-ti
echo.
echo ═══════════════════════════════════════════════════════════════
echo.

:: Verificar si Git está instalado
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: Git no está instalado
    echo.
    echo Por favor instala Git desde: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo ✅ Git detectado correctamente
echo.

:: Navegar a la carpeta del proyecto
cd /d "C:\Users\pablo\OneDrive\Desktop\proyecto-canciones"
if errorlevel 1 (
    echo ❌ ERROR: No se pudo acceder a la carpeta del proyecto
    echo.
    echo Verifica que la ruta sea correcta:
    echo C:\Users\pablo\OneDrive\Desktop\proyecto-canciones
    echo.
    pause
    exit /b 1
)

echo ✅ Carpeta del proyecto encontrada
echo.

:: Inicializar Git
echo 🔧 Paso 1/6: Inicializando Git...
git init
if errorlevel 1 (
    echo ❌ Error al inicializar Git
    pause
    exit /b 1
)
echo ✅ Git inicializado
echo.

:: Agregar todos los archivos
echo 🔧 Paso 2/6: Agregando archivos...
git add .
if errorlevel 1 (
    echo ❌ Error al agregar archivos
    pause
    exit /b 1
)
echo ✅ Archivos agregados
echo.

:: Hacer commit
echo 🔧 Paso 3/6: Creando commit...
git commit -m "Primer commit: Canciones que me recuerdan a ti 💕"
if errorlevel 1 (
    echo ⚠️  Advertencia: No se pudo hacer commit
    echo Puede que no haya cambios para confirmar
)
echo ✅ Commit creado
echo.

:: Renombrar rama a main
echo 🔧 Paso 4/6: Renombrando rama a main...
git branch -M main
if errorlevel 1 (
    echo ❌ Error al renombrar rama
    pause
    exit /b 1
)
echo ✅ Rama renombrada a main
echo.

:: Agregar repositorio remoto
echo 🔧 Paso 5/6: Conectando con GitHub...
git remote add origin https://github.com/TheCoolMini/canciones-que-me-recuerdan-a-ti.git 2>nul
if errorlevel 1 (
    echo ⚠️  El remote ya existe, actualizando URL...
    git remote set-url origin https://github.com/TheCoolMini/canciones-que-me-recuerdan-a-ti.git
)
echo ✅ Conectado con GitHub
echo.

:: Subir a GitHub
echo 🔧 Paso 6/6: Subiendo archivos a GitHub...
echo.
echo ⚠️  IMPORTANTE: Se te pedirá tu usuario y contraseña de GitHub
echo.
git push -u origin main
if errorlevel 1 (
    echo.
    echo ❌ Error al subir archivos
    echo.
    echo Posibles causas:
    echo 1. Usuario o contraseña incorrectos
    echo 2. Necesitas un Personal Access Token (si tienes 2FA)
    echo    Créalo en: https://github.com/settings/tokens
    echo 3. El repositorio no existe o no tienes permisos
    echo.
    pause
    exit /b 1
)

echo.
echo ═══════════════════════════════════════════════════════════════
echo   🎉 ¡ÉXITO! PROYECTO SUBIDO A GITHUB
echo ═══════════════════════════════════════════════════════════════
echo.
echo ✅ Tus archivos están en:
echo    https://github.com/TheCoolMini/canciones-que-me-recuerdan-a-ti
echo.
echo ═══════════════════════════════════════════════════════════════
echo   📝 SIGUIENTE PASO: ACTIVAR GITHUB PAGES
echo ═══════════════════════════════════════════════════════════════
echo.
echo 1. Ve a: https://github.com/TheCoolMini/canciones-que-me-recuerdan-a-ti
echo 2. Click en "Settings" (Configuración)
echo 3. En el menú izquierdo, click en "Pages"
echo 4. En "Branch", selecciona "main" y carpeta "/ (root)"
echo 5. Click en "Save"
echo 6. Espera 1-2 minutos
echo.
echo 🌐 Tu sitio estará en:
echo    https://thecoolmini.github.io/canciones-que-me-recuerdan-a-ti
echo.
echo ═══════════════════════════════════════════════════════════════
echo.
echo 💕 ¡Disfruta tu proyecto!
echo.
pause
