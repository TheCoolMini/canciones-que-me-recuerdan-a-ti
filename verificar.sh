#!/bin/bash

# Script para verificar que todos los archivos estén en su lugar
# Ejecuta este script antes de subir a GitHub para asegurarte de que todo está bien

echo "═══════════════════════════════════════════════════════════════"
echo "  VERIFICANDO ESTRUCTURA DEL PROYECTO"
echo "═══════════════════════════════════════════════════════════════"
echo ""

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Contador de errores
errores=0
archivos_faltantes=0

# Lista de carpetas que deben existir
carpetas=(
    "like-you-do-joji"
    "die-for-you-the-weeknd"
    "como-tu-magic-music-box-leon-larregui"
    "beso-josean-log"
    "i-wanna-be-yours-arctic-monkeys"
    "sabor-a-chocolate-elefante"
    "entre-canibales-soda-stereo"
    "querer-querernos-canserbero"
    "birdie-leon-larregui"
    "locos-leon-larregui"
    "piel-canela-los-panchos"
    "labios-rotos-zoe"
)

echo "Verificando archivos principales..."
echo ""

# Verificar index.html
if [ -f "index.html" ]; then
    echo -e "${GREEN}✓${NC} index.html encontrado"
else
    echo -e "${RED}✗${NC} index.html NO encontrado"
    ((errores++))
fi

# Verificar carpeta musicas
if [ -d "musicas" ]; then
    echo -e "${GREEN}✓${NC} Carpeta musicas/ encontrada"
    echo ""
else
    echo -e "${RED}✗${NC} Carpeta musicas/ NO encontrada"
    ((errores++))
    exit 1
fi

# Verificar cada carpeta de canción
echo "Verificando carpetas de canciones..."
echo ""

for carpeta in "${carpetas[@]}"; do
    ruta="musicas/$carpeta"
    
    if [ -d "$ruta" ]; then
        # Verificar audio.mp3
        if [ -f "$ruta/audio.mp3" ]; then
            # Verificar que no esté vacío
            if [ -s "$ruta/audio.mp3" ]; then
                tamano=$(du -h "$ruta/audio.mp3" | cut -f1)
                echo -e "${GREEN}✓${NC} $carpeta/audio.mp3 (${tamano})"
            else
                echo -e "${YELLOW}⚠${NC} $carpeta/audio.mp3 (vacío - NECESITAS AGREGARLO)"
                ((archivos_faltantes++))
            fi
        else
            echo -e "${RED}✗${NC} $carpeta/audio.mp3 (NO EXISTE)"
            ((errores++))
        fi
        
        # Verificar foto.jpg
        if [ -f "$ruta/foto.jpg" ]; then
            # Verificar que no esté vacío
            if [ -s "$ruta/foto.jpg" ]; then
                tamano=$(du -h "$ruta/foto.jpg" | cut -f1)
                echo -e "${GREEN}✓${NC} $carpeta/foto.jpg (${tamano})"
            else
                echo -e "${YELLOW}⚠${NC} $carpeta/foto.jpg (vacío - NECESITAS AGREGARLO)"
                ((archivos_faltantes++))
            fi
        else
            echo -e "${RED}✗${NC} $carpeta/foto.jpg (NO EXISTE)"
            ((errores++))
        fi
        
        echo ""
    else
        echo -e "${RED}✗${NC} Carpeta $carpeta NO existe"
        ((errores++))
        echo ""
    fi
done

# Resumen
echo "═══════════════════════════════════════════════════════════════"
echo "  RESUMEN"
echo "═══════════════════════════════════════════════════════════════"
echo ""

if [ $errores -eq 0 ] && [ $archivos_faltantes -eq 0 ]; then
    echo -e "${GREEN}¡PERFECTO!${NC} Todos los archivos están en su lugar y no están vacíos."
    echo "Tu proyecto está listo para subir a GitHub."
    echo ""
    echo "Siguiente paso: Ejecuta los comandos en COMANDOS.txt"
elif [ $archivos_faltantes -gt 0 ]; then
    echo -e "${YELLOW}ATENCIÓN:${NC} Tienes $archivos_faltantes archivos vacíos."
    echo "Necesitas copiar tus archivos MP3 y JPG reales a las carpetas."
    echo ""
    echo "La estructura está bien, pero los archivos están vacíos."
else
    echo -e "${RED}ERRORES ENCONTRADOS:${NC} $errores"
    echo "Revisa los mensajes arriba y corrige los errores."
    echo ""
    echo "Consulta ESTRUCTURA.txt para ver cómo debe verse tu proyecto."
fi

echo ""
echo "═══════════════════════════════════════════════════════════════"
