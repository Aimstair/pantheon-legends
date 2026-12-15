#!/usr/bin/env python3
"""Build every data/*.json file from the approved design documents (C3).

    python3 tech/tools/build_data.py          # writes data/*.json
    python3 tech/tools/validate_data.py       # schemas + cross-reference checks

The sources live in tech/tools/data_src/ (combat.py, world.py, economy.py), one Python
table per design-doc table, with the doc section beside each value. Change a number
there, never in data/*.json by hand, then rebuild. The game reads data/*.json only.
"""
import copy
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", ".."))
OUT = os.path.join(ROOT, "data")
sys.path.insert(0, os.path.join(HERE, "data_src"))

import combat as C   # noqa: E402
import world as W    # noqa: E402
import economy as E  # noqa: E402

DATA_VERSION = "1.0.0"


def write(name, payload, source):
    doc = {"$schema": f"schemas/{name}.schema.json", "data_version": DATA_VERSION, "source": source}
    doc.update(payload)
    with open(os.path.join(OUT, f"{name}.json"), "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=1)
        f.write("\n")
    return doc


def apply_set(effects, changes):
    for idx, fields in changes.items():
        effects[idx].update(fields)


def art(uid):
    a = {"sprite": f"units/unit_{uid}.png", "shiny_sprite": f"units/unit_{uid}_shiny.png", "face": list(C.FACE[uid])}
    if os.path.exists(os.path.join(ROOT, "assets", "units", f"unit_{uid}_256.png")):   # showcases: Gods, Primordials, Völva
        a["showcase"] = f"units/unit_{uid}_256.png"; a["shiny_showcase"] = f"units/unit_{uid}_256_shiny.png"
    return a


def build_units():
    units = copy.deepcopy(C.U)
    for uid, u in units.items():
        u["summonable"] = u["pool"] == "standard"
        u["evolved"] = False
        u["evolves_to"] = None
        u["evolved_from"] = None
        u["line"] = u.get("line")
        u["art"] = art(uid)
        if uid in C.CUTSCENES:
            u["cutscene"] = C.CUTSCENES[uid]
        u["tradable_when"] = ("shiny" if u["tier"] >= 4 and u["pool"] == "standard" else
                              "shiny_paid" if u["pool"] == "season" else None)
    evolutions = []
    for line, frm, to, tier, step, up, new_passive, evo_vfx in C.EVOLUTIONS:
        base = units[frm]
        u = copy.deepcopy(base)
        u.update(id=to, name_key=f"unit.{to}.name", tier=tier, summonable=False, evolved=True, evolved_from=frm, evolves_to=None)
        u["art"] = art(to)
        u.pop("cutscene", None)
        u.pop("unlock", None)
        u["tradable_when"] = "shiny" if u["pool"] in ("standard", "event") else None   # every shiny evolved form trades as its own item, form kept (owner 2026-12-13)
        ult = u["skills"]["ultimate"]
        ult["id"] = up.get("ult_name", f"{to}.ult")
        ult["name_key"] = f"skill.{to}.ult.name"            # every form names its own skills (strings.md §6.6 row per form)
        u["skills"]["basic"]["id"] = f"{to}.basic"
        u["skills"]["basic"]["name_key"] = f"skill.{to}.basic.name"
        if "ult_replace" in up:
            ult["effects"] = copy.deepcopy(up["ult_replace"])
        if "ult_set" in up:
            apply_set(ult["effects"], up["ult_set"])
        if "ult_add" in up:
            ult["effects"] += copy.deepcopy(up["ult_add"])
        if "ult_vfx" in up:
            ult["vfx"] = up["ult_vfx"]
        if "basic_vfx" in up:
            u["skills"]["basic"]["vfx"] = up["basic_vfx"]
        for pid, chg in up.get("passive_set", {}).items():
            for p in u["skills"]["passives"]:
                if p["id"] == pid:
                    apply_set(p["effects"], chg)
        if base["evolved"]:   # a second evolution replaces the first evolved passive (strings §6.6: "Phalanx · Bronze Body")
            u["skills"]["passives"] = u["skills"]["passives"][:1]
        u["skills"]["passives"].append(copy.deepcopy(new_passive))
        units[to] = u
        units[frm]["evolves_to"] = to
        cost = dict(C.EVOLUTION_COSTS[step])
        cost["sigil_myth"] = base["pantheon"]
        if "crests" in cost:
            cost["crest_line"] = line
        if "event_relics" in cost:
            cost["event"] = base.get("event")
        evolutions.append({"line": line, "from": frm, "to": to, "to_tier": tier, "cost": cost,
                           "requires": C.EVOLUTION_REQUIREMENTS, "vfx": evo_vfx})
    C.apply_speed_spread(units)   # owner Q57: every form its own SPD, ATK and Energy gain compensated
    # sort: pantheon, tier, id
    order = {"greek": 0, "norse": 1, "egyptian": 2, "mesopotamian": 3}
    ulist = sorted(units.values(), key=lambda x: (order[x["pantheon"]], x["tier"], x["id"]))
    return ulist, evolutions


def main():
    os.makedirs(OUT, exist_ok=True)
    units, evolutions = build_units()
    write("units", {"units": units, "minions": C.MINIONS}, "combat-balance.md §9, GDD §5.3")
    write("evolutions", {"evolutions": evolutions, "lines": sorted({e["line"] for e in evolutions})}, "GDD §5.5, combat §9, economy §6.1")
    write("combat", {"constants": C.COMBAT, "elements": C.ELEMENTS, "statuses": C.STATUSES}, "combat-balance.md §1–§6, §12")
    write("synergies", C.SYNERGIES, "combat-balance.md §5")
    write("blessings", {"blessings": [{"id": b, "name_key": f"blessing.{b}.name", "rarity": r, "tags": t, "effects": fx}
                                      for b, r, t, fx in C.BLESSINGS], "rules": C.BLESSING_RULES}, "GDD §7.4, combat §8")
    write("gear", C.GEAR, "combat §7, GDD §7.1, economy §8")
    write("pets", {"pets": [dict(id=k, name_key=f"pet.{k}.name", sprite=f"pets/pet_{k}.png", shiny_sprite=f"pets/pet_{k}_shiny.png",
                                 skill_name_key=f"pet.{k}.skill", **v) for k, v in C.PETS.items()],
                   "rules": C.PET_RULES, "eggs": C.EGGS}, "combat §10, GDD §5.7, economy §11.1")

    enemies = []
    for c, row in W.CHAPTER_ENEMIES.items():
        for arch, (eid, el) in row.items():
            e = {"id": eid, "name_key": f"enemy.{eid}.name", "chapter": c, "archetype": arch, "element": el,
                 "sprite": f"enemies/enemy_{eid}.png", "tweak": W.CHAPTER_TWEAK[c], "stat_tweak": W.speed_tweak(W.ENEMY_SPEED[eid])}
            e.update(W.ENEMY_EXTRA.get(eid, {}))
            enemies.append(e)
    for eid, v in W.SPECIAL_ENEMIES.items():
        enemies.append(dict(id=eid, name_key=f"enemy.{eid}.name", chapter=None, tweak=1.0, stat_tweak=W.speed_tweak(W.ENEMY_SPEED[eid]),
                            **{k: (f"enemies/{v2}.png" if k == "sprite" else v2) for k, v2 in v.items()}))
    write("enemies", {"archetypes": W.ARCHETYPES, "elite": W.ELITE, "elite_skills": W.ELITE_SKILLS, "enemies": enemies,
                      "chapter_tweak": {str(k): v for k, v in W.CHAPTER_TWEAK.items()}}, "combat §11.2–§11.4")
    assert set(W.BOSS_SPEED) == set(W.BOSSES) | set(W.RAID_BOSSES) and set(W.ENEMY_SPEED) == {e["id"] for e in enemies}
    bosses = [dict(id=k, name_key=f"enemy.{k}.name", kind="story", stat_tweak=W.speed_tweak(W.BOSS_SPEED[k]), **{kk: (f"bosses/{vv}.png" if kk == "sprite" else vv) for kk, vv in v.items()})
              for k, v in W.BOSSES.items()]
    bosses += [dict(id=k, name_key=f"enemy.{k}.name", kind="raid", stat_tweak=W.speed_tweak(W.BOSS_SPEED[k]), **{kk: (f"bosses/{vv}.png" if kk == "sprite" else vv) for kk, vv in v.items()})
               for k, v in W.RAID_BOSSES.items()]
    write("bosses", {"template": W.BOSS_TEMPLATE, "bosses": bosses}, "combat §11.5")

    chapters = [dict(id=c, name_key=f"chapter.{c}.name", **v) for c, v in W.CHAPTERS.items()]
    raids = [dict(id=k, **v) for k, v in W.RAIDS.items()]
    write("stages", {
        "d_formulas": {"story": {"chapter": 40, "act": 4, "wave": 0.2}, "infinite": {"chapter": 40, "wave": 0.5},
                       "legend": {"chapter": 40, "offset": 24, "stage": 4}},
        "chapters": chapters, "raids": raids,
        "story": {"acts_per_chapter": 10, "waves_per_act": 15, "revives_per_act": 1, "boss_acts": [5, 10]},
        "legend": {"attempts_per_day": 5, "ad_attempts": 1, "trials": [{"id": t, "line": l, "name_key": f"legend.{t}.name"} for l, t in W.LEGEND_TRIALS.items()],
                   "stages": W.build_legend_stages()},
        "tutorial": W.TUTORIAL,
        "infinite": W.build_infinite(),
        "recommended_power": {"per_chapter_base": {str(c): 1500 for c in W.CHAPTERS}, "growth": 1.024, "fitted": False},
    }, "combat §11, GDD §5.4, §9")
    write("waves", {"acts": W.build_waves(), "generator": "tech/tools/data_src/world.py build_waves(), seed 20261213"}, "combat §11.3")

    write("economy", E.ECONOMY, "economy.md v1.1")
    write("gacha", E.GACHA, "economy.md §4, GDD §6")
    write("rewards", {"login": E.LOGIN, "quests": E.QUESTS, "achievements": E.ACHIEVEMENTS, "collection": E.COLLECTION,
                      "invites": E.INVITES, "pass": {"tiers": E.pass_tiers(), "seasons": E.SEASONS}},
          "economy.md §10–§11, GDD §9.8–§9.9")
    write("items", {"items": E.ITEMS, "myths": E.MYTHS}, "strings.md §5, GDD §8")
    write("unlocks", {"unlocks": E.UNLOCKS}, "GDD §7.2, ftue.md §4")
    write("shop", {"products": E.PRODUCTS, "skins": E.SKINS, "ads": E.ADS}, "GDD §10, economy §11.7–§11.8")
    write("market", E.MARKET, "GDD §9.11, economy §11.9")
    print("wrote", len(os.listdir(OUT)), "files to data/ ·", len(units), "units ·", len(evolutions), "evolutions")


if __name__ == "__main__":
    main()
