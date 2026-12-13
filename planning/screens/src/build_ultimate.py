import re
# Builds 09-ultimate-cutin.html = the current Home (01) + the ultimate overlay (ultimate_overlay.html),
# so the ultimate screen always follows Home's layout.
home = open('01-home.html', encoding='utf-8').read()
ov = open('ultimate_overlay.html', encoding='utf-8').read()
s = re.sub(r'<div class="t N ol" style="[^"]*">(2,481|2\.5K|612)</div>', '', home)   # Home's damage numbers: the overlay brings its own
s = re.sub(r'  <div class="ribbon3" style="left:396px;top:318px;[^\n]*\n', '', s)   # the frieze carries the skill name here
s = s.replace('  <!-- top-left: player medallion', ov + '\n\n  <!-- top-left: player medallion', 1)
s = s.replace('<title>01 Home (battle HUD) v4</title>', '<title>09 God ultimate</title>')
s = s.rsplit('<div class="mock-tag"', 1)[0] + '<div class="mock-tag" style="font-size:8px">09 God ultimate, 0.4 s after the tap (battle running) · placeholder art</div>\n</div></body></html>\n'
from build_screens import _abbr_text
open('09-ultimate-cutin.html', 'w', encoding='utf-8').write(_abbr_text(s))
print('09 built')
