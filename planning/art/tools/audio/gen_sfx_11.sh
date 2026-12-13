# Generate every ElevenLabs sound effect listed in art/prompts/sfx/sfx_11.py, 2 at a time; skips files that exist.
cd "$(dirname "$0")/../../.."
OUT=art/wip/audio/sfx; mkdir -p $OUT
python3 -c "
import sys; sys.path.insert(0,'art/prompts/sfx'); from sfx_11 import SFX, STYLE
for k,(s,v,c,p) in SFX.items(): print(k+'\t'+str(s)+'\t'+p+STYLE)
" > /private/tmp/claude-501/brand/sfx_jobs.tsv
gen(){ id=$1; sec=$2; txt=$3
  [ -s $OUT/$id.mp3 ] && file $OUT/$id.mp3 | grep -q Audio && return
  for try in 1 2 3; do
    elevenlabs text-to-sound-effects convert --text "$txt" --duration-seconds $sec --prompt-influence 0.55 --format raw > $OUT/$id.mp3 2>/dev/null
    file $OUT/$id.mp3 | grep -q Audio && { echo "ok $id"; return; }; sleep 5
  done; echo "FAILED $id"; }
n=0
while IFS=$'\t' read -r id sec txt; do
  gen "$id" "$sec" "$txt" & n=$((n+1))
  if [ $((n % 2)) -eq 0 ]; then wait; fi
done < /private/tmp/claude-501/brand/sfx_jobs.tsv
wait; echo ALL DONE
