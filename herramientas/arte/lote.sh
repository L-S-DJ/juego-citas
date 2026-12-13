#!/usr/bin/env bash
# Lote: un modelo por personaje + primer fondo. Reintenta por rondas; salta lo ya generado.
cd "$(dirname "$0")"
VERDE="Framing: waist-up, front three-quarter view, centered, vertical portrait 3:4, full head visible with margin above. Background: completely flat solid pure green #00FF00 chroma key, no shadows, no scenery, no green on the character."
declare -a J=(
"ch_carmelo_neutral.png|ref_carmelo.png|Character sprite for a visual novel: CARMELO 'El Dandy', 30-year-old Mexican man, short curly dark-brown hair, thick eyebrows, warm brown eyes, neat goatee and mustache, light-tan skin, crisp white dress shirt with a dark plum narrow tie, a flashy cheap gold-tone wristwatch, confident slightly theatrical smile. $VERDE"
"ch_lila_neutral.png|ref_lila.png|Character sprite for a visual novel: LILA, 24-year-old young woman, shoulder-length bob hair split in two colors (purple/lilac on one side, bright pink on the other) with bangs, pink-magenta eyes, black choker, black tank top, pink jacket slipping off one shoulder, cheerful friendly smile. $VERDE"
"ch_cami_neutral.png|ref_cami.png|Character sprite for a visual novel: CAMI, 23-year-old young woman, short fluffy curly black hair with bangs, big round thick black-rimmed glasses, white t-shirt with denim overall straps, playful teasing grin, one hand touching her hair. $VERDE"
"ch_rosy_neutral.png|ref_rosy.png|Character sprite for a visual novel: ROSY, 25-year-old young woman, very long straight black hair with center part, dark brown eyes, cream camisole top, serene gentle smile, calm elegant posture. $VERDE"
"ch_valeria_neutral.png|ref_valeria.png|Character sprite for a visual novel: VALERIA, 27-year-old woman, shoulder-length straight dark navy-blue hair, blue eyes, small drop earrings, tailored dark navy blazer over a white open-collar blouse, confident self-assured smile, impeccable posture. $VERDE"
"ch_dalia_neutral.png|ref_dalia.png|Character sprite for a visual novel: DALIA, 26-year-old young woman, long wavy black hair, teal-green eyes, pink t-shirt and denim, making a peace sign near her face, bright playful smile. $VERDE"
"ch_chela_neutral.png|ref_chela.png|Character sprite for a visual novel: CHELA, 29-year-old Mexican woman, warm brown skin, shoulder-length black hair with bangs, big expressive dark eyes, white blouse with black animal spots, comic overjoyed expression with both hands on her cheeks and open-mouth smile; lovable and dignified, drawn as attractive and well lit as the others. $VERDE"
"ch_beto_neutral.png||Character sprite for a visual novel: BETO 'El Cuate', 30-year-old Mexican man, Carmelo's call-center coworker and best friend, stocky build, short black hair, light stubble, soccer jersey with a fictional generic design (no logos), over-ear call-center headset around his neck, smug 'I told you so' smirk. $VERDE"
"ch_barrera_neutral.png||Character sprite for a visual novel: LICENCIADO BARRERA, 50-year-old Mexican call-center manager, receding hairline, short necktie, wrinkled light-blue shirt, rectangular glasses reflecting a blue screen with charts, stern tired expression, holding a tablet. $VERDE"
"ch_anselmo_neutral.png||Character sprite for a visual novel: DON ANSELMO, 65-year-old Mexican tailor and Carmelo's father, gray hair and gray mustache, half-moon reading glasses, yellow tailor's measuring tape around his neck, beige cardigan vest over a white shirt, warm tired kind smile. $VERDE"
"ch_lupe_neutral.png||Character sprite for a visual novel: TIA LUPE, 60-year-old Mexican aunt, dark hair with gray streaks in a bun, colorful striped rebozo shawl over her shoulders, woven market shopping bag on her arm, mischievous matchmaker smile. $VERDE"
"bg_callcenter_dia.png||Background art for a visual novel, NO people: interior of a modest call center office in colonia Napoles, Mexico City, daytime, rows of gray cubicles with headsets and computer monitors, fluorescent ceiling lights, motivational whiteboard with sales charts, large windows showing Mexico City buildings and blue sky. Wide landscape 16:9 composition, eye-level camera, detailed."
)
for ronda in $(seq 1 ${RONDAS:-12}); do
  pend=0
  for j in "${J[@]}"; do
    IFS='|' read -r out ref desc <<< "$j"
    [ -f "salida/$out" ] && continue
    ./generar.sh "$out" "$ref" "$desc" | tail -1
    [ -f "salida/$out" ] || pend=$((pend+1))
    # si el servicio sigue caído, no gastar la ronda entera
    if [ ! -f "salida/$out" ] && grep -q "HTTP 500" "salida/${out%.png}.log"; then break; fi
  done
  echo "ronda $ronda $(date +%H:%M) pendientes:$pend generadas:$(ls salida/*.png 2>/dev/null | grep -vc _crops)"
  [ $pend -eq 0 ] && { echo LISTO; exit 0; }
  sleep ${ESPERA:-600}
done
echo "SE AGOTARON LAS RONDAS"
