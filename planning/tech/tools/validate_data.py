#!/usr/bin/env python3
"""Validate data/*.json: JSON Schemas (data/schemas/), the effect language, and every
cross-reference (units, enemies, bosses, art and effect files, text keys).

    python3 tech/tools/validate_data.py            # exit 1 on any error
    python3 tech/tools/validate_data.py --schemas  # (re)write data/schemas/*.schema.json first

The dev machine ports these same checks to a Dart test (tech/testing.md, T-DATA-*).
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
DATA = os.path.join(ROOT, "data")
ASSETS = os.path.join(ROOT, "assets")

# ---------------------------------------------------------------- the effect language (tech/data-schemas.md §6)
EFFECT_TYPES = {
    "damage", "damage_ignore_def", "damage_ignore_shield", "chain", "multi_hit", "splash", "overflow", "repeat_hit",
    "heal", "heal_from_damage", "shield", "taunt", "stun", "freeze", "petrify", "silence", "slow", "burn", "poison",
    "mark", "status", "buff", "debuff", "dispel_buffs", "cleanse", "energy", "energy_set", "energy_start", "execute",
    "revive", "survive_lethal", "summon", "spawn", "passive_stat", "every_n", "block_control", "immune",
    "expose_back_row", "scripted",
}
ENEMY_TARGETS = {"front", "random", "random_n", "all", "all_except_front", "lowest_hp", "highest_hp", "highest_atk",
                 "highest_atk_n", "back_most", "front_row", "back_row", "chain", "chain_first", "chain_next", "adjacent",
                 "same", "attacker", "marked", "next_lowest_hp", "enemy.all", "enemy.allies"}
ALLY_TARGETS = {"self", "ally.all", "ally.front_row", "ally.back_row", "ally.lowest_hp", "ally.lowest_hp_pct",
                "ally.least_energy", "ally.adjacent", "ally.first_fallen", "ally.revived", "ally.random", "ally.any",
                "ally.all_split", "ally.slot_minion", "ally.role.striker"}
TARGETS = ENEMY_TARGETS | ALLY_TARGETS
STATS = {"hp", "atk", "def", "spd", "crit", "crit_dmg", "energy_gain", "healing", "shield_given", "shield_received",
         "lifesteal", "dodge", "damage_taken_reduction", "damage_dealt", "damage_vs_elite_boss", "ult_damage",
         "ult_damage_vs_boss", "taunt_duration", "enemy_charge_rate", "all"}
SCRIPTED = {"same_target_stack", "death_roll", "radiance_layers"}
TRIGGERS = {"always", "run_start", "wave_start", "kill", "basic_hit", "hit_taken", "crit", "every_s", "ally_death",
            "self_death", "self_hp_below", "ally_revived", "ally_lethal_hit"}

errors = []
def err(msg): errors.append(msg)

def load(name):
    with open(os.path.join(DATA, f"{name}.json"), encoding="utf-8") as f:
        return json.load(f)

# ---------------------------------------------------------------- schemas
EFFECT = {"type": "object", "required": ["type"], "properties": {
    "type": {"enum": sorted(EFFECT_TYPES)}, "target": {"enum": sorted(TARGETS)}, "pct": {"type": ["number", "null"]},
    "s": {"type": ["number", "null"], "minimum": 0}, "n": {"type": "integer"}, "stat": {"type": "string"},
    "chance": {"type": "number", "minimum": 0, "maximum": 100}, "condition": {"type": "object"},
    "handler": {"enum": sorted(SCRIPTED)}, "text_key": {"type": "string"}, "params": {"type": "object"}}}
REWARD = {"type": "object", "required": ["item"], "properties": {"item": {"type": "string"}, "n": {"type": "number", "minimum": 0},
                                                                  "id": {"type": "string"}, "shiny": {"type": "boolean"}}}
SKILL = {"type": "object", "required": ["id", "kind", "name_key", "effects"], "properties": {
    "id": {"type": "string", "pattern": "^[a-z0-9_]+\\.[a-z0-9_]+$"}, "kind": {"enum": ["basic", "passive", "ultimate"]},
    "name_key": {"type": "string"}, "effects": {"type": "array", "minItems": 1, "items": {"$ref": "#/$defs/effect"}},
    "trigger": {"type": "object", "required": ["on"], "properties": {"on": {"enum": sorted(TRIGGERS)}}}, "vfx": {"type": "string"}}}
HEAD = {"$schema": {"type": "string"}, "data_version": {"type": "string", "pattern": "^\\d+\\.\\d+\\.\\d+$"}, "source": {"type": "string"}}
ELEMENT = {"enum": ["flame", "tide", "storm", "divine", "abyss"]}
MYTH = {"enum": ["greek", "norse", "egyptian", "mesopotamian"]}

def schema(title, props, required, extra_defs=None):
    s = {"$schema": "https://json-schema.org/draft/2020-12/schema", "$id": f"{title}.schema.json", "title": title,
         "type": "object", "required": ["data_version"] + required, "properties": dict(HEAD, **props),
         "$defs": {"effect": EFFECT, "reward": REWARD, "skill": SKILL, "element": ELEMENT, "myth": MYTH}}
    if extra_defs: s["$defs"].update(extra_defs)
    return s

# owner Q57 (2026-12-14): per-unit / per-enemy SPD traded against ATK (and Energy gain for units)
SPEED_TWEAK = {"type": "number", "minimum": -0.30, "maximum": 0.30}
STAT_TWEAK = {"type": "object", "additionalProperties": False, "properties": {"spd": SPEED_TWEAK, "atk": SPEED_TWEAK}}

SCHEMAS = {
    "units": schema("units", {"units": {"type": "array", "items": {"type": "object",
        "required": ["id", "name_key", "pantheon", "tier", "roles", "element", "tweak", "pool", "skills", "art", "summonable", "evolved"],
        "properties": {"id": {"type": "string", "pattern": "^[a-z_]+$"}, "pantheon": {"$ref": "#/$defs/myth"},
                       "tier": {"type": "integer", "minimum": 1, "maximum": 5},
                       "roles": {"type": "array", "minItems": 1, "maxItems": 2, "items": {"enum": ["striker", "mystic", "guardian", "support"]}},
                       "element": {"$ref": "#/$defs/element"},
                       "tweak": {"type": "object", "additionalProperties": {"type": "number", "minimum": -0.15, "maximum": 0.15},
                                 # owner Q57: SPD, ATK and Energy gain trade against each other past the ±15% cap
                                 "properties": {k: SPEED_TWEAK for k in ("spd", "atk", "energy_gain")}},
                       "pool": {"enum": ["standard", "event", "season"]},
                       "skills": {"type": "object", "required": ["basic", "passives", "ultimate"], "properties": {
                           "basic": {"$ref": "#/$defs/skill"}, "ultimate": {"$ref": "#/$defs/skill"},
                           "passives": {"type": "array", "minItems": 1, "maxItems": 2, "items": {"$ref": "#/$defs/skill"}}}},
                       "art": {"type": "object", "required": ["sprite", "face"]}}}},
        "minions": {"type": "object"}}, ["units"]),
    "evolutions": schema("evolutions", {"evolutions": {"type": "array", "items": {"type": "object", "required": ["line", "from", "to", "to_tier", "cost"],
        "properties": {"cost": {"type": "object", "required": ["sigils", "dust", "gold"]}}}}}, ["evolutions"]),
    "combat": schema("combat", {"constants": {"type": "object", "required": ["roles", "tiers", "energy", "mitigation"]},
                                "elements": {"type": "object", "minProperties": 5}, "statuses": {"type": "object"}}, ["constants", "elements", "statuses"]),
    "synergies": schema("synergies", {"pantheon": {"type": "object", "minProperties": 4}, "balanced_court": {"type": "object"}}, ["pantheon", "balanced_court"]),
    "blessings": schema("blessings", {"blessings": {"type": "array", "minItems": 15, "items": {"type": "object", "required": ["id", "rarity", "tags", "effects"],
        "properties": {"rarity": {"enum": ["common", "rare", "epic", "legendary", "mythic"]},
                       "tags": {"type": "array", "minItems": 1, "maxItems": 2, "items": {"enum": ["striker", "mystic", "guardian", "support", "tempo"]}},
                       "effects": {"type": "array", "items": {"$ref": "#/$defs/effect"}}}}},
        "rules": {"type": "object", "required": ["rarity_odds", "cost", "attunement"]}}, ["blessings", "rules"]),
    "gear": schema("gear", {"slots": {"type": "object"}, "main_value": {"type": "object"}, "sets": {"type": "object"},
                            "enhance": {"type": "object"}, "ascension": {"type": "object"}}, ["slots", "main_value", "sets"]),
    "pets": schema("pets", {"pets": {"type": "array", "items": {"type": "object", "required": ["id", "tier", "element", "passive", "active"],
        "properties": {"element": {"$ref": "#/$defs/element"}, "passive": {"$ref": "#/$defs/effect"},
                       "active": {"type": "array", "items": {"$ref": "#/$defs/effect"}}}}},
        "rules": {"type": "object"}, "eggs": {"type": "object"}}, ["pets", "rules", "eggs"]),
    "enemies": schema("enemies", {"archetypes": {"type": "object"}, "enemies": {"type": "array", "items": {"type": "object",
        "required": ["id", "archetype", "element", "sprite", "stat_tweak"], "properties": {"element": {"$ref": "#/$defs/element"},
                                                                             "stat_tweak": STAT_TWEAK}}}}, ["archetypes", "enemies"]),
    "bosses": schema("bosses", {"bosses": {"type": "array", "items": {"type": "object", "required": ["id", "kind", "element", "sprite", "mechanics", "stat_tweak"],
        "properties": {"kind": {"enum": ["story", "raid"]}, "stat_tweak": STAT_TWEAK, "mechanics": {"type": "array", "items": {"type": "object", "required": ["id", "effects"],
            "properties": {"effects": {"type": "array", "items": {"$ref": "#/$defs/effect"}}}}}}}}}, ["bosses"]),
    "stages": schema("stages", {"chapters": {"type": "array", "minItems": 4}, "raids": {"type": "array"}, "legend": {"type": "object"},
                                "infinite": {"type": "object"}, "story": {"type": "object"}}, ["chapters", "raids", "legend", "infinite", "story"]),
    "waves": schema("waves", {"acts": {"type": "array", "minItems": 40, "maxItems": 40, "items": {"type": "object", "required": ["id", "chapter", "act", "waves"],
        "properties": {"waves": {"type": "array", "minItems": 15, "maxItems": 15}}}}}, ["acts"]),
    "economy": schema("economy", {"offerings": {"type": "object"}, "xp_gold": {"type": "object"}}, ["offerings", "xp_gold"]),
    "gacha": schema("gacha", {"tier_rates": {"type": "object"}, "pity": {"type": "object"}, "price": {"type": "object"}}, ["tier_rates", "pity", "price"]),
    "rewards": schema("rewards", {"login": {"type": "object"}, "quests": {"type": "object"}, "achievements": {"type": "array"},
                                  "collection": {"type": "object"}, "pass": {"type": "object"}}, ["login", "quests", "pass"]),
    "items": schema("items", {"items": {"type": "object"}}, ["items"]),
    "unlocks": schema("unlocks", {"unlocks": {"type": "array", "items": {"type": "object", "required": ["system", "at"]}}}, ["unlocks"]),
    "shop": schema("shop", {"products": {"type": "array", "items": {"type": "object", "required": ["id", "type", "usd", "grants"],
        "properties": {"id": {"type": "string", "pattern": "^pl_[a-z0-9_]+$"}}}}, "skins": {"type": "object"}, "ads": {"type": "object"}}, ["products"]),
    "market": schema("market", {"fee": {"type": "object"}, "tax": {"type": "object"}, "listings": {"type": "object"}}, ["fee", "tax", "listings"]),
}

def write_schemas():
    os.makedirs(os.path.join(DATA, "schemas"), exist_ok=True)
    for name, s in SCHEMAS.items():
        with open(os.path.join(DATA, "schemas", f"{name}.schema.json"), "w") as f:
            json.dump(s, f, indent=1); f.write("\n")

# ---------------------------------------------------------------- checks
def walk_effects(node, where):
    """Yield every effect dict anywhere under node."""
    if isinstance(node, dict):
        if "type" in node and isinstance(node.get("type"), str) and node["type"] in EFFECT_TYPES | {"bad"}:
            yield node, where
        for k, v in node.items():
            yield from walk_effects(v, f"{where}.{k}")
    elif isinstance(node, list):
        for i, v in enumerate(node):
            yield from walk_effects(v, f"{where}[{i}]")

def strings_ids():
    txt = open(os.path.join(ROOT, "design", "strings.md"), encoding="utf-8").read()
    return set(re.findall(r"^\| ([a-z_0-9]+) \|", txt, re.M)), txt

def main():
    if "--schemas" in sys.argv:
        write_schemas()
    import jsonschema
    for name, s in SCHEMAS.items():
        try:
            jsonschema.validate(load(name), s)
        except jsonschema.ValidationError as e:
            err(f"{name}.json schema: {e.message} at {list(e.absolute_path)}")
    units = {u["id"]: u for u in load("units")["units"]}
    enemies = {e["id"]: e for e in load("enemies")["enemies"]}
    bosses = {b["id"]: b for b in load("bosses")["bosses"]}
    vfx = set(os.listdir(os.path.join(ASSETS, "vfx")))
    ids, strings_txt = strings_ids()

    # effects everywhere
    for name in ["units", "pets", "blessings", "gear", "synergies", "bosses", "enemies"]:
        for eff, where in walk_effects(load(name), name):
            t = eff.get("target")
            if t and t not in TARGETS: err(f"{where}: unknown target {t}")
            st = eff.get("stat")
            if eff["type"] in ("passive_stat", "buff", "debuff") and st not in STATS: err(f"{where}: unknown stat {st}")
            if eff["type"] == "scripted" and eff.get("handler") not in SCRIPTED: err(f"{where}: unknown handler")

    # units
    for uid, u in units.items():
        for k in ("sprite", "showcase"):
            if k in u["art"] and not os.path.exists(os.path.join(ASSETS, u["art"][k])): err(f"units.{uid}: missing {u['art'][k]}")
        if uid not in ids: err(f"units.{uid}: no unit.{uid} row in strings.md §6")
        for sk in [u["skills"]["basic"], u["skills"]["ultimate"]] + u["skills"]["passives"]:
            if sk.get("vfx") and sk["vfx"] not in vfx: err(f"units.{uid}.{sk['id']}: missing effect assets/vfx/{sk['vfx']}")
        if u.get("unlock", {}).get("boss") and u["unlock"]["boss"] not in bosses: err(f"units.{uid}: unlock boss missing")
        if u.get("evolves_to") and u["evolves_to"] not in units: err(f"units.{uid}: evolves_to missing")
        if u["tier"] >= 4 and "showcase" not in u["art"] and not u["evolved"]: err(f"units.{uid}: God/Primordial without a 256 px showcase")
        cs = u.get("cutscene")
        if cs and cs["signature_vfx"] not in vfx: err(f"units.{uid}: cutscene vfx missing")
    gods = [u for u in units.values() if u["tier"] == 4 and u["summonable"]]
    prim = [u for u in units.values() if u["tier"] == 5]
    if len(gods) != 8: err(f"expected 8 summonable Gods, found {len(gods)}")
    if len(prim) != 4: err(f"expected 4 Primordials, found {len(prim)}")
    if len([u for u in units.values() if u["summonable"]]) != 24: err("expected 24 summonable units (GDD §5.3)")

    # evolutions
    for e in load("evolutions")["evolutions"]:
        for k in ("from", "to"):
            if e[k] not in units: err(f"evolutions: {e[k]} not a unit")
        if e.get("vfx") and e["vfx"] not in vfx: err(f"evolutions {e['to']}: missing {e['vfx']}")

    # enemies, bosses
    for eid, e in enemies.items():
        if not os.path.exists(os.path.join(ASSETS, e["sprite"])): err(f"enemies.{eid}: missing {e['sprite']}")
        if eid not in ids: err(f"enemies.{eid}: no strings row")
    for bid, b in bosses.items():
        if not os.path.exists(os.path.join(ASSETS, b["sprite"])): err(f"bosses.{bid}: missing {b['sprite']}")
        if bid not in ids: err(f"bosses.{bid}: no strings row")
        for m in b["mechanics"]:
            if m.get("vfx") and m["vfx"] not in vfx: err(f"bosses.{bid}.{m['id']}: missing effect {m['vfx']}")
            if m.get("warn_key") and m["warn_key"] not in strings_txt: err(f"bosses.{bid}.{m['id']}: warn key {m['warn_key']} not in strings")
            for eff, _ in walk_effects(m, bid):
                if eff["type"] == "spawn" and eff["enemy"] not in enemies: err(f"bosses.{bid}: spawns unknown {eff['enemy']}")

    # waves and legend stages
    for act in load("waves")["acts"]:
        for w in act["waves"]:
            if not 3 <= len(w["slots"]) <= 6: err(f"waves.{act['id']} w{w['wave']}: {len(w['slots'])} slots")
            cells = [(x["row"], x["pos"]) for x in w["slots"]]
            if len(cells) != len(set(cells)) or any(r not in ("front", "back") or p not in (1, 2, 3) for r, p in cells):
                err(f"waves.{act['id']} w{w['wave']}: slots off the 2x3 grid (C2 §4)")
            for s in w["slots"]:
                ref = s.get("enemy") or s.get("boss")
                if ref not in enemies and ref not in bosses: err(f"waves.{act['id']} w{w['wave']}: unknown {ref}")
                if s.get("enemy") and enemies[s["enemy"]]["chapter"] != act["chapter"]: err(f"waves.{act['id']}: {s['enemy']} not from chapter {act['chapter']}")
    st = load("stages")
    for s in st["legend"]["stages"]:
        if s["line"] not in {e["line"] for e in load("evolutions")["evolutions"]}: err(f"legend {s['id']}: unknown line")
    for ch in st["chapters"]:
        for bg in ch["bg"] + [ch["boss_bg"]]:
            if not os.path.exists(os.path.join(ASSETS, "backgrounds", bg + ".png")): err(f"chapter {ch['id']}: missing {bg}")
    for r in st["raids"]:
        if r["boss"] not in bosses: err(f"raid {r['id']}: unknown boss")

    # gacha sanity
    g = load("gacha")
    total = sum(g["tier_rates"].values())
    if abs(total - 1.0) > 1e-9: err(f"gacha tier rates sum to {total}")
    b = load("blessings")
    if abs(sum(b["rules"]["rarity_odds"].values()) - 1.0) > 1e-9: err("Blessing rarity odds don't sum to 1")
    pets = load("pets")
    for egg, e in pets["eggs"].items():
        if abs(sum(e["pets"].values()) - 1.0) > 1e-9: err(f"egg {egg} weights don't sum to 1")
    for p in pets["pets"]:
        if p.get("vfx") and p["vfx"] not in vfx: err(f"pet {p['id']}: missing {p['vfx']}")

    # shop: paid items never grant earned-only items (GDD §8). Offerings are sold directly since 2026-12-13 (owner decision)
    banned = {"fate_thread", "essence", "egg", "raid_ticket", "sigil", "relic", "crest", "dust", "core"}
    for p in load("shop")["products"]:
        for gr in p["grants"]:
            if gr["item"] in banned: err(f"shop {p['id']}: grants firewall item {gr['item']}")
    for t in load("rewards")["pass"]["tiers"]:
        for gr in t["paid"]:
            if gr["item"] in banned: err(f"pass tier {t['tier']}: paid track grants {gr['item']}")

    # music ids name files in assets/audio/music; pool ids name units
    from pathlib import Path
    R = Path(ROOT)
    music = {f.stem for f in (R / "assets/audio/music").glob("*.ogg")}
    def walk_music(o, where):
        if isinstance(o, dict):
            for k, v in o.items():
                if k == "music" and isinstance(v, str) and v not in music: err(f"{where}: music {v} has no file")
                walk_music(v, where)
        elif isinstance(o, list):
            for v in o: walk_music(v, where)
    for f in ("stages", "world", "events", "rewards"):
        if (R / f"data/{f}.json").exists(): walk_music(load(f), f)
    U_LIST = load("units")["units"]
    uids = {u["id"] for u in U_LIST}
    pools = g.get("pools", {})
    for k in ("launch_gods", "tutorial_demigods"):
        for uid in pools.get(k, []):
            if uid not in uids: err(f"gacha pool {k}: unknown unit {uid}")

    # skill sound map keys are data ids and every sound resolves to a file or a _N variant group (art/audio.md)
    sfx = {f.stem for f in (R / "assets/audio/sfx").glob("*.ogg")}
    smap = json.loads((R / "assets/audio/sfx/skill_sound_map.json").read_text(encoding="utf-8"))
    skill_ids = {sk["id"] for u in U_LIST for sk in [u["skills"]["basic"], u["skills"]["ultimate"], *u["skills"]["passives"]]}
    mech_ids = {f"{bo['id']}.{m['id']}" for bo in load("bosses")["bosses"] for m in bo.get("mechanics", [])}
    pet_ids = {p["id"] for p in pets["pets"]}
    for sec, valid in (("ultimates", skill_ids), ("passives", skill_ids), ("pets", pet_ids), ("bosses", mech_ids)):
        for k, v in smap.get(sec, {}).items():
            if k not in valid: err(f"skill_sound_map {sec}: unknown id {k}")
            for name in ([v] if isinstance(v, str) else v):
                if name not in sfx and not any(x.startswith(name + "_") and x[len(name) + 1:].isdigit() for x in sfx):
                    err(f"skill_sound_map {sec}.{k}: no sound {name}")

    if errors:
        print(f"{len(errors)} problem(s):"); [print(" -", e) for e in errors]; sys.exit(1)
    print(f"data OK · {len(SCHEMAS)} schemas · {len(units)} units · {len(enemies)} enemies · {len(bosses)} bosses")

if __name__ == "__main__":
    main()
