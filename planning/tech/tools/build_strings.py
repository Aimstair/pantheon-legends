"""Build data/strings.json (key -> English text) from design/strings.md, then check every *_key in data/*.json resolves.

Run:  python3 tech/tools/build_strings.py          (writes data/strings.json, exits 1 on missing keys)

Mapping rules (strings.md is the source; edit text there, never in strings.json):
  1. Tables whose first column is "Key": the first text column maps to the key itself; any further columns map to
     <key>.<column> (column slugged: "Short description" -> short, "Body" -> body, "Line" -> line, "Description" -> desc).
  2. Units (§6.1–6.5, columns id | Name | Title | Lore): unit.<id>.name / .title / .lore.
  3. Skins (§6.5b, id | Name | Line): skin.<id>.name / .line.
  4. Skill names (§6.6, Unit | Basic | Passive | Ultimate | Flavor): the row is matched to a unit by its display name;
     the unit's skills in data/units.json take the cells in order (basic, passives split on " · ", ultimate);
     the flavor goes to skill.<ultimate id>.flavor. A key already filled by an earlier row keeps its first text.
  5. Pets (§7, id | Name | Lore | Active skill name): pet.<id>.name / .lore / .skill.
  6. Blessings (§8.1, id | Name | Flavor): blessing.<id>.name / .flavor.
  7. Chapters (§9.1): chapter.<n>.myth_part / .name / .short / .epithet / .intro.
  8. Acts (§9.2, Act | <chapter names>): act.<chapter>.<act>.
  9. Legend Stages (§9.3, Trial | Stage 1..5): legend.<trial>.name (the trial cell) and legend.<trial>.stage<n>;
     <trial> = the first word of the trial name, accents removed, lowercased, hyphens to underscores.
 10. Enemies and bosses (§9.5, id | Name | Bestiary line): enemy.<id>.name / .bestiary.
 11. Comic panels (§10, id | Scene | Caption | Speech): panel.<id lowercased, "-" -> ".">.caption / .speech
     ("PROLOGUE-01" -> panel.prologue.01.caption). Scene is art direction and isn't shipped.
"""
import json, re, sys, unicodedata, pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
MD = (ROOT / "design/strings.md").read_text(encoding="utf-8").splitlines()
UNITS = json.loads((ROOT / "data/units.json").read_text(encoding="utf-8"))["units"]

def slug(s):
    s = s.replace("ð", "d").replace("Ð", "d").replace("þ", "th")
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")

COL = {"text": None, "english": None, "name": None, "short description": "short", "description": "desc", "body": "body",
       "title": "title", "line": "line", "sender": "sender", "lore": "lore", "flavor": "flavor", "bestiary line": "bestiary"}

def cells(line):
    return [c.strip() for c in line.strip().strip("|").split("|")]

def clean(t):
    t = t.strip()
    if t in ("—", "-", ""): return None
    return t.strip("`")

out, conflicts, section = {}, [], ""

def put(k, v):
    if v is None: return
    if k in out and out[k] != v:
        conflicts.append((k, out[k], v)); return
    out.setdefault(k, v)

tables = []   # (section, header, rows)
i = 0
while i < len(MD):
    l = MD[i]
    if l.startswith("#"):
        section = l
    if l.startswith("|") and i + 1 < len(MD) and re.match(r"^\|[\s\-|:]+\|$", MD[i + 1].strip()):
        head = cells(l); rows = []; i += 2
        while i < len(MD) and MD[i].startswith("|"):
            rows.append(cells(MD[i])); i += 1
        tables.append((section, head, rows)); continue
    i += 1

name_to_unit = {}
for l in MD:   # "Short forms: `hoplite_colossus` → "Bronze Colossus", ..." lines
    if l.startswith("Short forms:"):
        for uid, nm in re.findall(r"`([a-z_]+)` → \"([^\"]+)\"", l):
            name_to_unit[nm] = uid; out.setdefault(f"unit.{uid}.short", nm)
for sec, head, rows in tables:
    h = [x.lower() for x in head]
    if h[0] == "key":
        for r in rows:
            k = clean(r[0])
            if not k or " " in k: continue
            for j, col in enumerate(h[1:], 1):
                if j >= len(r): break
                sub = COL.get(col, slug(col))
                put(k if j == 1 or sub is None else f"{k}.{sub}", clean(r[j]))
    elif h[:4] == ["id", "name", "title", "lore"]:
        for r in rows:
            uid = clean(r[0]); put(f"unit.{uid}.name", clean(r[1])); put(f"unit.{uid}.title", clean(r[2])); put(f"unit.{uid}.lore", clean(r[3]))
            name_to_unit[clean(r[1])] = uid
    elif h[:3] == ["id", "name", "line"] and "skin" in sec.lower():
        for r in rows: put(f"skin.{clean(r[0])}.name", clean(r[1])); put(f"skin.{clean(r[0])}.line", clean(r[2]))
    elif h[:4] == ["id", "name", "lore", "active skill name"]:
        for r in rows: put(f"pet.{clean(r[0])}.name", clean(r[1])); put(f"pet.{clean(r[0])}.lore", clean(r[2])); put(f"pet.{clean(r[0])}.skill", clean(r[3]))
    elif h[:3] == ["id", "name", "flavor"]:
        for r in rows: put(f"blessing.{clean(r[0])}.name", clean(r[1])); put(f"blessing.{clean(r[0])}.flavor", clean(r[2]))
    elif h[0] == "n" and "myth_part" in h:
        for r in rows:
            for j, sub in enumerate(["myth_part", "name", "short", "epithet", "intro"], 1): put(f"chapter.{clean(r[0])}.{sub}", clean(r[j]))
    elif h[0] == "act":
        for r in rows:
            n = re.sub(r"\D", "", r[0])
            for c in range(1, len(r)): put(f"act.{c}.{n}", clean(r[c]))
    elif h[0] == "trial":
        for r in rows:
            trial = slug(re.split(r"[ ,]", clean(r[0]))[0]); put(f"legend.{trial}.name", clean(r[0]))
            for s in range(1, 6):
                if s < len(r): put(f"legend.{trial}.stage{s}", clean(r[s]))
    elif h[:3] == ["id", "name", "bestiary line"]:
        for r in rows: put(f"enemy.{clean(r[0])}.name", clean(r[1])); put(f"enemy.{clean(r[0])}.bestiary", clean(r[2]))
    elif h[:4] == ["id", "scene", "caption", "speech"]:
        for r in rows:
            pid = "panel." + clean(r[0]).lower().replace("-", ".")
            put(f"{pid}.caption", clean(r[2])); put(f"{pid}.speech", clean(r[3]))

# skill names (rule 4)
by_id = {u["id"]: u for u in UNITS}
for sec, head, rows in tables:
    if [x.lower() for x in head[:4]] != ["unit", "basic", "passive", "ultimate"]: continue
    for r in rows:
        nm = clean(r[0]); uid = name_to_unit.get(nm)
        if not uid:   # a row may use the start of the full name ("Gilgamesh, King" -> "Gilgamesh, King of Uruk")
            hits = [v for k, v in name_to_unit.items() if k.startswith(nm)]
            uid = hits[0] if len(hits) == 1 else None
        if not uid or uid not in by_id: conflicts.append(("skill-row", r[0], "no unit with that name")); continue
        sk = by_id[uid]["skills"]
        put(sk["basic"]["name_key"], clean(r[1]))
        for p, nm in zip(sk["passives"], [x.strip() for x in (clean(r[2]) or "").split("·")]):
            put(p["name_key"], nm)
        put(sk["ultimate"]["name_key"], clean(r[3]))
        put(f"skill.{sk['ultimate']['id']}.flavor", clean(r[4]).strip('"') if len(r) > 4 and clean(r[4]) else None)

(ROOT / "data/strings.json").write_text(json.dumps({"source": "design/strings.md (built by tech/tools/build_strings.py)", "strings": dict(sorted(out.items()))},
                                                   ensure_ascii=False, indent=1), encoding="utf-8")

# check every key the data uses
need = set()
def walk(o):
    if isinstance(o, dict):
        for k, v in o.items():
            if (k.endswith("_key") or k == "key") and isinstance(v, str) and "{" not in v: need.add(v)
            walk(v)
    elif isinstance(o, list):
        for v in o: walk(v)
for f in (ROOT / "data").glob("*.json"):
    if f.name != "strings.json": walk(json.loads(f.read_text(encoding="utf-8")))
# every effect type, target, condition, trigger and stat in the data needs its §6.7 phrase
SKIP_TYPES = {"consumable", "non_consumable", "non_consumable_seasonal"}   # store product types, not effects
def walk_fx(o):
    if isinstance(o, dict):
        t = o.get("type")
        if isinstance(t, str) and "effects" not in o and t not in SKIP_TYPES and ("target" in o or "pct" in o or "s" in o or "n" in o or t in ("scripted", "cleanse", "survive_lethal", "block_control")):
            need.add(f"fx.{t}")
            if isinstance(o.get("target"), str): need.add(f"tgt.{o['target']}")
            if isinstance(o.get("stat"), str): need.add(f"stat.{o['stat']}")
            for c in (o.get("condition") or {}): need.add(f"cond.{c}")
        if isinstance(o.get("on"), str): need.add(f"trig.{o['on']}")
        for v in o.values(): walk_fx(v)
    elif isinstance(o, list):
        for v in o: walk_fx(v)
for f in ("units", "pets", "blessings", "gear", "synergies", "bosses", "enemies"):
    walk_fx(json.loads((ROOT / f"data/{f}.json").read_text(encoding="utf-8")))
missing = sorted(k for k in need if k not in out)
print(f"strings.json: {len(out)} keys · data uses {len(need)} · missing {len(missing)} · conflicts {len(conflicts)}")
for k in missing: print("  missing", k)
for c in conflicts[:40]: print("  conflict", c)
sys.exit(1 if missing else 0)
