set -e
cd /home/claude/zmedia
for b in 1 2 3 4 5; do
  python3 -c "
import json,shutil
s=json.load(open('schedule.json'))
for o in s[60+($b-1)*92:60+$b*92]: shutil.copy(o['file'],o['name'])"
  git add -A && git -c user.name=Claude -c user.email=noreply@anthropic.com commit -q -m "Media batch $((b+1))" && git -c push.negotiate=true push -q origin zappling-media-tmp && echo "pushed batch $((b+1)) through $((60+b*92))"
done
