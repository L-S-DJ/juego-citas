#!/usr/bin/env bash
# Uso: generar.sh <archivo_salida.png> "<referencias separadas por espacio>" "<descripcion>"
# Genera una imagen con Nano Banana (generate_image de agy) y la copia a salida/<archivo>.
set -u
cd "$(dirname "$0")"
OUT="$1"; REFS="$2"; DESC="$3"
ESTILO="Art style: EXACTLY match the style of referencia.jpeg: semi-realistic anime illustration, clean bold black ink outlines, soft cel shading, saturated warm colors, bright daylight, detailed expressive eyes, realistic proportions. Same face, hair, colors and outfit as the character reference."
PROMPT="Use the generate_image tool exactly once. Pass these local image files as reference images: referencia.jpeg $REFS (they are in the current directory). Image to create: $DESC $ESTILO No text, no watermark, no frame. After the image is generated, copy the generated file to the path salida/$OUT (create it with run_command using copy or Copy-Item). Then answer only with the final path."
agy --output-format stream-json --mode accept-edits --dangerously-skip-permissions --print-timeout 900s --model gemini-4-hydrogen-low -p "$PROMPT" > "salida/${OUT%.png}.log" 2>&1
ls -la "salida/$OUT" 2>/dev/null || { echo "FALLO $OUT"; grep -o '"response":"[^"]*"' "salida/${OUT%.png}.log" | tail -1; }
