"""World data: enemies, bosses, chapters, stages, waves.
From design/combat-balance.md §11, GDD §5.4, §7.2, §9, design/strings.md §9.
GAP marks values no document fixed (listed in tech/data-schemas.md §9).
"""
import random

from combat import dmg, stun, buff, debuff, shield, energy, pstat, scripted

ARCHETYPES = {  # combat §11.2, at D 0
    "grunt":      {"hp": 400, "atk": 35, "def": 30, "spd": 90,  "targeting": "front_row", "row": "front"},
    "ranged":     {"hp": 280, "atk": 40, "def": 20, "spd": 100, "targeting": "random",    "row": "back"},
    "skirmisher": {"hp": 300, "atk": 30, "def": 20, "spd": 120, "targeting": "lowest_hp_pct", "row": "front", "dodge": 0.10},
    "brute":      {"hp": 900, "atk": 50, "def": 50, "spd": 70,  "targeting": "front_row", "row": "front",
                   "every_n": {"n": 4, "effect": dmg(70, "ally.front_row")}},   # hits OUR front row
}
ELITE = {"hp_mult": 3.0, "atk_mult": 1.5, "sprite_scale": 1.5, "aura": True}   # combat §11.2
ELITE_SKILLS = {  # combat §11.4
    "enrage": [pstat("atk", 30, condition={"self_hp_below": 0.5})],
    "guard":  [shield(20, "self", source="self.max_hp", trigger="every_s", s=10)],
    "rally":  [pstat("atk", 15, target="enemy.allies", condition={"while_alive": True})],
    "venom":  [dict(type="poison", target="same", pct=3, s=4, trigger="basic_hit")],
}

# combat §11.3: chapter -> archetype -> (enemy id, element, extra)
CHAPTER_ENEMIES = {
    1: {"grunt": ("minotaur", "storm"), "ranged": ("satyr_piper", "flame"), "skirmisher": ("harpy", "storm"), "brute": ("cyclops", "flame")},
    2: {"grunt": ("draugr", "tide"), "ranged": ("frost_giant_hurler", "tide"), "skirmisher": ("frost_wolf", "storm"), "brute": ("troll", "storm")},
    3: {"grunt": ("mummy", "abyss"), "ranged": ("serpent_priest", "abyss"), "skirmisher": ("scarab_swarm", "flame"), "brute": ("jackal_guard", "flame")},
    4: {"grunt": ("galla", "abyss"), "ranged": ("scorpion_archer", "divine"), "skirmisher": ("anzu", "tide"), "brute": ("mushhushshu_enemy", "tide")},
}
ENEMY_EXTRA = {"serpent_priest": {"basic_effects": [dict(type="poison", target="same", pct=3, s=4)]}}
SPECIAL_ENEMIES = {  # spawned by bosses
    "titan_elite": {"archetype": "brute", "element": "abyss", "elite": True, "elite_skill": "enrage", "sprite": "enemy_titan"},
    "chaos_monster": {"archetype": "grunt", "element": "abyss", "sprite": "enemy_chaos_monster"},
}
# GAP: "chapter tweak" appears in the §11.1 formula but no values exist. All 1.0 to start;
# the balance tooling fits them.
CHAPTER_TWEAK = {1: 1.0, 2: 1.0, 3: 1.0, 4: 1.0}

# Attack speed spread (owner Q57, 2026-12-14): each enemy type and each boss gets its own SPD
# against its archetype / boss template, traded against ATK so damage per second stays the
# same: stat_tweak = {"spd": t, "atk": 1 / (1 + t) - 1}. No two types of one archetype share
# an SPD, and no two bosses do.
ENEMY_SPEED = {   # SPD tweak vs the archetype (grunt 90, ranged 100, skirmisher 120, brute 70)
    # grunt
    "minotaur": 0.10,            # 99: charging bull
    "draugr": -0.10,             # 81: plodding dead
    "mummy": -0.20,              # 72: slowest grunt, heaviest blows
    "galla": 0.20,               # 108: demon, quickest grunt
    "chaos_monster": 0.0,        # 90: Tiamat's spawn keeps the template
    # ranged
    "satyr_piper": 0.10,         # 110: quick tunes
    "frost_giant_hurler": -0.20, # 80: big, slow boulders
    "serpent_priest": -0.05,     # 95
    "scorpion_archer": 0.15,     # 115: fastest ranged
    # skirmisher
    "harpy": 0.10,               # 132
    "frost_wolf": 0.05,          # 126
    "scarab_swarm": 0.15,        # 138: fastest enemy
    "anzu": -0.10,               # 108: big storm bird
    # brute
    "cyclops": -0.10,            # 63
    "troll": 0.10,               # 77
    "jackal_guard": 0.20,        # 84: quickest brute
    "mushhushshu_enemy": 0.0,    # 70
    "titan_elite": -0.20,        # 56: the slowest, hardest hits
}
BOSS_SPEED = {    # SPD tweak vs the boss template (80)
    "medusa": 0.10,        # 88
    "kronos_boss": -0.10,  # 72
    "fenrir": 0.25,        # 100: the wolf is the fastest story boss
    "ymir_boss": -0.20,    # 64: the slowest boss
    "sobek": 0.05,         # 84
    "apep_boss": 0.15,     # 92
    "humbaba": -0.05,      # 76
    "tiamat_boss": -0.15,  # 68
    "typhon": 0.20,        # 96
    "bull_heaven": 0.0,    # 80
}


def speed_tweak(t):
    """{"spd": t, "atk": compensation} so ATK × SPD stays the same (Q57)."""
    return {"spd": t, "atk": round(1 / (1 + t) - 1, 4)} if t else {}


BOSS_TEMPLATE ={"hp_x_grunt": 25, "atk_x_grunt": 3, "def_x_grunt": 2, "spd": 80, "act10_hp_mult": 1.5}   # §11.5

BOSSES = {  # combat §11.5, strings §9.5/9.6
    "medusa":      {"chapter": 1, "act": 5,  "element": "abyss", "sprite": "boss_medusa", "mechanics": [
        {"id": "stone_gaze", "every_s": 12, "warn_s": 2, "warn_key": "boss.medusa.gaze", "vfx": "boss_medusa_gaze",
         "effects": [dict(type="petrify", target="ally.front_row", s=3)]}]},
    "kronos_boss": {"chapter": 1, "act": 10, "element": "abyss", "sprite": "boss_kronos", "unlocks_unit": "kronos", "mechanics": [
        {"id": "devour_time", "every_s": 15, "warn_s": 2, "warn_key": "boss.kronos.devour", "vfx": "boss_kronos_devour",
         "effects": [dict(type="energy", target="ally.all", n=-30)]},
        {"id": "titans", "at_hp_below": 0.5, "once": True, "warn_key": "boss.kronos.titans", "vfx": "boss_titan_rise",
         "effects": [dict(type="spawn", enemy="titan_elite", n=2)]}]},
    "fenrir":      {"chapter": 2, "act": 5,  "element": "storm", "sprite": "boss_fenrir", "targeting": "lowest_hp_pct", "mechanics": [
        {"id": "enrage", "at_hp_below": 0.5, "once": True, "warn_key": "boss.fenrir.enrage", "vfx": "boss_fenrir_enrage",
         "effects": [pstat("spd", 40), pstat("atk", 20)]}]},
    "ymir_boss":   {"chapter": 2, "act": 10, "element": "tide", "sprite": "boss_ymir", "unlocks_unit": "ymir", "mechanics": [
        {"id": "endless_winter", "every_s": 10, "warn_s": 2, "warn_key": "boss.ymir.winter", "vfx": "boss_ymir_snowstorm",
         "effects": [debuff("spd", 10, None, "ally.all", max_stacks=3, cleansable=True)]},
        {"id": "back_freeze", "at_hp_below": 0.5, "once": True, "warn_key": "boss.ymir.freeze",
         "effects": [dict(type="freeze", target="ally.back_row", s=2)]}]},
    "sobek":       {"chapter": 3, "act": 5,  "element": "tide", "sprite": "boss_sobek", "mechanics": [
        {"id": "death_roll", "every_s": 14, "warn_s": 2, "warn_key": "boss.sobek.roll", "vfx": "boss_sobek_roll",
         "effects": [scripted("death_roll", "boss.sobek.roll", target="ally.random", stun_s=3, dps_pct_atk=40, break_pct_boss_max_hp=8)]}]},
    "apep_boss":   {"chapter": 3, "act": 10, "element": "abyss", "sprite": "boss_apep", "unlocks_unit": "apep", "mechanics": [
        {"id": "eclipse", "every_s": 20, "every_s_below_half": 14, "warn_s": 2, "warn_key": "boss.apep.eclipse", "vfx": "boss_apep_eclipse",
         "effects": [dict(type="status", status="darkness", target="ally.all", s=6)]}]},
    "humbaba":     {"chapter": 4, "act": 5,  "element": "flame", "sprite": "boss_humbaba", "mechanics": [
        {"id": "seven_radiances", "start": True, "warn_key": "boss.humbaba.layers", "vfx": "boss_humbaba_radiance",
         "effects": [scripted("radiance_layers", "boss.humbaba.layers", layers=7, layer_pct_max_hp=4, reduction_per_layer=8, regrow_every_s=15,
                              break_vfx="boss_radiance_break", regrow_vfx="boss_radiance_regrow")]}]},
    "tiamat_boss": {"chapter": 4, "act": 10, "element": "abyss", "sprite": "boss_tiamat", "unlocks_unit": "tiamat", "mechanics": [
        {"id": "chaos_rises", "every_s": 20, "warn_s": 2, "warn_key": "boss.tiamat.spawn", "effects": [dict(type="spawn", enemy="chaos_monster", n=2)]},
        {"id": "flood", "at_hp_below": 0.5, "then_every_s": 25, "warn_s": 2, "warn_key": "boss.tiamat.flood", "vfx": "ult_primordial_flood",
         "effects": [dmg(150, "ally.all")]}]},
}
RAID_BOSSES = {  # combat §11.5
    "typhon":      {"raid": "raid_1", "element": "storm", "d": 80, "hp_mult": 999, "sprite": "boss_typhon", "mechanics": [
        {"id": "storm_front", "every_s": 15, "warn_s": 2, "warn_key": "boss.typhon.storm", "vfx": "boss_typhon_bolt",
         "effects": [dmg(100, "ally.all"), stun(1, "ally.random")]}]},
    "bull_heaven": {"raid": "raid_2", "element": "divine", "d": 160, "hp_mult": 999, "sprite": "boss_bull_heaven", "mechanics": [
        {"id": "charge", "every_s": 12, "warn_s": 2, "warn_key": "boss.bull.charge", "vfx": "boss_bull_impact",
         "effects": [stun(2, "ally.front_row"), dict(type="expose_back_row", s=4)]}]},
}
RAIDS = {  # GDD §5.4, §9.4; combat §11.5 tiers
    "raid_1": {"name_key": "raid.1.name", "boss": "typhon", "unlock": {"chapter_cleared": 2}, "bg": "bg_etna", "set": "titanbane",
               "relic_myths": ["greek", "norse"], "duration_s": 90,
               "tiers": {"bronze": {"d": 60, "gear": "common"}, "silver": {"d": 80, "gear": "rare"}, "gold": {"d": 100, "gear": "epic"}, "divine": {"d": 130, "gear": "legendary"}}},
    "raid_2": {"name_key": "raid.2.name", "boss": "bull_heaven", "unlock": {"chapter_cleared": 4}, "bg": "bg_uruk", "set": "lion_gate",
               "relic_myths": ["egyptian", "mesopotamian"], "duration_s": 90,
               "tiers": {"bronze": {"d": 140, "gear": "common"}, "silver": {"d": 160, "gear": "rare"}, "gold": {"d": 180, "gear": "epic"}, "divine": {"d": 210, "gear": "legendary"}}},
}

CHAPTERS = {  # GDD §5.4, strings §9.1
    1: {"myth": "greek", "part": 1, "short": "othrys", "bg": ["bg_othrys_a", "bg_othrys_b"], "boss_bg": "bg_othrys_boss",
        "music": "othrys_battle_loop", "act5_boss": "medusa", "act10_boss": "kronos_boss", "egg": None, "raid_tickets": False,
        "legend_lines": ["hoplite", "heracles"], "element_lean": ["storm", "flame", "divine"]},
    2: {"myth": "norse", "part": 1, "short": "ginnungagap", "bg": ["bg_ginnungagap_a", "bg_ginnungagap_b"], "boss_bg": "bg_ginnungagap_boss",
        "music": "ginnungagap_battle_loop", "act5_boss": "fenrir", "act10_boss": "ymir_boss", "egg": None, "raid_tickets": True,
        "legend_lines": ["shieldmaiden", "valkyrie"], "element_lean": ["tide", "storm"]},
    3: {"myth": "egyptian", "part": 1, "short": "amduat", "bg": ["bg_amduat_a", "bg_amduat_b"], "boss_bg": "bg_amduat_boss",
        "music": "amduat_battle_loop", "act5_boss": "sobek", "act10_boss": "apep_boss", "egg": "amduat", "raid_tickets": True,
        "legend_lines": ["medjay", "sphinx"], "element_lean": ["abyss", "flame"]},
    4: {"myth": "mesopotamian", "part": 1, "short": "apsu", "bg": ["bg_apsu_a", "bg_apsu_b"], "boss_bg": "bg_apsu_boss",
        "music": "apsu_battle_loop", "act5_boss": "humbaba", "act10_boss": "tiamat_boss", "egg": None, "raid_tickets": True,
        "legend_lines": ["priestess", "gilgamesh"], "element_lean": ["tide", "abyss", "divine"]},
}

LEGEND_TRIALS = {  # GDD §5.4, strings §9.3
    "hoplite": "thermopylae", "heracles": "nemea", "shieldmaiden": "bravellir", "valkyrie": "vigridr",
    "medjay": "ta_seti", "sphinx": "rostau", "priestess": "eanna", "gilgamesh": "mashu",
}
# GAP: GDD §9.2 promises "often a rule twist" but names none. One twist per trial, used on
# stages 3 and 5 (stages 1, 2 and 4 play straight). Each twist teaches the line's role.
LEGEND_TWISTS = {
    "thermopylae": {"id": "front_only_damage", "rule": {"enemy_targeting": "front_row_only"}, "hint_key": "legend.twist.hold_front"},
    "nemea":       {"id": "boss_rush", "rule": {"every_wave_has_elite": True}, "hint_key": "legend.twist.elites"},
    "bravellir":   {"id": "guardians_bonus", "rule": {"role_bonus": {"guardian": {"def": 20}}}, "hint_key": "legend.twist.shield_ring"},
    "vigridr":     {"id": "no_healing", "rule": {"healing_mult": 0.0, "revive_allowed": True}, "hint_key": "legend.twist.no_healing"},
    "ta_seti":     {"id": "back_row_enemies", "rule": {"enemy_rows": "back_heavy"}, "hint_key": "legend.twist.archers"},
    "rostau":      {"id": "silenced_start", "rule": {"start_energy": 0, "energy_gain_mult": 0.7}, "hint_key": "legend.twist.riddle"},
    "eanna":       {"id": "burn_field", "rule": {"ally_burn_pct_max_hp_per_s": 1.0}, "hint_key": "legend.twist.burning_court"},
    "mashu":       {"id": "darkness", "rule": {"crit_bonus": 15, "enemy_hp_mult": 1.2}, "hint_key": "legend.twist.dark_road"},
}

def story_d(c, a, w): return 40 * (c - 1) + 4 * (a - 1) + 0.2 * (w - 1)           # combat §11.1
def infinite_d(c, n): return 40 * c + 0.5 * (n - 1)
def legend_d(c, s):   return 40 * (c - 1) + 24 + 4 * s

# Formation (C2 §4): 2 enemy rows x 3 lanes; pos 1 = top lane, 2 = middle, 3 = bottom. Bosses and act-boss Elites take
# front pos 2. Others take their archetype's preferred row (top, bottom, then middle); overflow goes to the other row.
def place(slots):
    taken = {"front": set(), "back": set()}
    order = [1, 3, 2]
    for s in slots:
        if s.get("boss") or s.get("act_boss"):
            s["row"], s["pos"] = "front", 2; taken["front"].add(2)
    for s in slots:
        if s.get("boss") or s.get("act_boss"):
            continue
        pref = s["row"]; other = "back" if pref == "front" else "front"
        for row in (pref, other):
            free = [p for p in order if p not in taken[row]]
            if free:
                s["row"], s["pos"] = row, free[0]; taken[row].add(free[0]); break
        else:
            raise ValueError("more than 6 enemies in a wave")
    return slots

def wave_count(w):    # combat §11.3
    return 3 if w <= 4 else 4 if w <= 9 else 5 if w <= 14 else 3

ELITE_ORDER = ["enrage", "guard", "rally", "venom"]

def build_waves():
    """Story waves, generated from the §11.3 rules with a fixed seed (then hand-checked)."""
    rng = random.Random(20261213)
    arch = ["grunt", "ranged", "skirmisher", "brute"]
    acts = []
    for c in range(1, 5):
        pairs = [("grunt", "ranged"), ("grunt", "skirmisher"), ("ranged", "brute"), ("skirmisher", "brute"),
                 ("grunt", "brute"), ("ranged", "skirmisher")]
        for a in range(1, 11):
            lean = list(pairs[(a - 1 + c) % len(pairs)])
            waves = []
            for w in range(1, 16):
                n = wave_count(w)
                slots = []
                if w == 15:
                    boss = CHAPTERS[c]["act5_boss"] if a == 5 else CHAPTERS[c]["act10_boss"] if a == 10 else None
                    if boss:
                        slots.append({"boss": boss, "row": "front", "pos": 1})
                    else:
                        el_arch = lean[0]
                        slots.append({"enemy": CHAPTER_ENEMIES[c][el_arch][0], "elite": True,
                                      "elite_skill": ELITE_ORDER[(a + c) % 4], "act_boss": True, "row": "front", "pos": 1})
                    for i, ar in enumerate(lean):
                        slots.append({"enemy": CHAPTER_ENEMIES[c][ar][0], "row": ARCHETYPES[ar]["row"], "pos": i + 2})
                else:
                    for i in range(n):
                        ar = lean[i % 2] if rng.random() < 0.8 else rng.choice(arch)
                        slots.append({"enemy": CHAPTER_ENEMIES[c][ar][0], "row": ARCHETYPES[ar]["row"], "pos": i + 1})
                    if w >= 10 and rng.random() < 0.35:
                        slots[0]["elite"] = True
                        slots[0]["elite_skill"] = ELITE_ORDER[rng.randrange(4)]
                waves.append({"wave": w, "d": round(story_d(c, a, w), 2), "slots": place(slots)})
            acts.append({"id": f"story_{c}_{a}", "chapter": c, "act": a, "lean": lean, "waves": waves})
    return acts

def build_infinite():
    """Infinite waves are generated at runtime from these rules (endless)."""
    return {
        "per_chapter": {str(c): {"enemies": [v[0] for v in CHAPTER_ENEMIES[c].values()], "d_start": 40 * c, "d_per_wave": 0.5,
                                 "boss_every": 10, "boss_pool": [CHAPTERS[c]["act5_boss"]], "bg": CHAPTERS[c]["bg"]}
                        for c in CHAPTERS},
        "wave_size": {"1-19": 4, "20-99": 5, "100+": 6},       # GAP: no size rule for Infinite; starting values
        "elite_chance": {"from_wave": 10, "chance": 0.25},      # GAP
        "boss_wave": {"boss_hp_mult": 1.0, "adds": 2},           # boss every 10th wave uses the chapter's Act 5 boss (GAP)
        "seed_rule": "battle seed (C2 §6.1) with mode = infinite and stage_id = infinite_<chapter>",
        "placement": "C2 §4: enemies fill their preferred row (top, bottom, middle lane), overflow to the other row; the boss wave puts the boss at front pos 2",
    }

def build_legend_stages():
    out = []
    for c, ch in CHAPTERS.items():
        for line in ch["legend_lines"]:
            trial = LEGEND_TRIALS[line]
            for s in range(1, 6):
                lean = ["grunt", "brute"] if s < 3 else ["skirmisher", "ranged"] if s < 5 else ["brute", "ranged"]
                waves = []
                for w in range(1, 11):   # 10 waves per Legend Stage, ~4 min (owner 2026-12-13); one D per stage
                    slots = [{"enemy": CHAPTER_ENEMIES[c][lean[i % 2]][0], "row": ARCHETYPES[lean[i % 2]]["row"], "pos": i + 1}
                             for i in range(4 if w < 10 else 3)]
                    if w == 10:
                        slots.insert(0, {"enemy": CHAPTER_ENEMIES[c][lean[0]][0], "elite": True, "elite_skill": ELITE_ORDER[s % 4],
                                         "act_boss": True, "row": "front", "pos": 0})
                    waves.append({"wave": w, "slots": place(slots)})
                out.append({"id": f"legend_{trial}_{s}", "trial": trial, "line": line, "chapter": c, "stage": s,
                            "name_key": f"legend.{trial}.stage{s}", "d": legend_d(c, s),
                            "twist": LEGEND_TWISTS[trial] if s in (3, 5) else None, "waves": waves})
    return out


# ---------------------------------------------------------------- tutorial cold open (FTUE T2–T2b; designed 2026-12-13 for the handoff)
TUTORIAL = {
    "cold_open": {
        "bg": "bg_apsu_boss", "music": "main_theme",
        "squad": {"units": {"fl": "thor", "fr": "zeus", "bl": "ra", "br": "ishtar"}, "level": 40, "ascension": 3, "shiny": False},
        "rules": {"allies_invulnerable": True, "auto_ult": False, "manual_ult_only": "zeus", "speed_locked": 1,
                  "zeus_start_energy": 70, "energy_gain_mult": 1.0, "revive_offer": False},
        "waves": [
            {"wave": 1, "d": 20, "slots": [{"enemy": "chaos_monster", "row": "front", "pos": 1}, {"enemy": "chaos_monster", "row": "front", "pos": 3},
                                           {"enemy": "chaos_monster", "row": "back", "pos": 2}]},
            {"wave": 2, "d": 20, "enemy_hp_mult": 0.4,   # low HP so Zeus's ultimate clears it (T2b)
             "slots": [{"enemy": "chaos_monster", "row": "front", "pos": 1}, {"enemy": "chaos_monster", "row": "front", "pos": 2},
                       {"enemy": "chaos_monster", "row": "front", "pos": 3}, {"enemy": "chaos_monster", "row": "back", "pos": 2}]},
        ],
        "ult_prompt": {"when": "zeus_energy_full", "in_wave": 2, "slow_to": 0.3, "wait_for_tap": True, "pointer_on": "zeus_medallion",
                       "hint_key": "ftue.coldopen.tap_ult"},
        "tiamat_rise": [   # T2b, starts 0.6 s after the last enemy dies; times in seconds from that point
            {"t": 0.0, "do": "dim", "to": 0.5, "s": 0.4},
            {"t": 0.2, "do": "shake", "px": 2, "s": 1.6}, {"t": 0.2, "sfx": "cs_void_drone"},
            {"t": 0.6, "do": "boss_rise", "boss": "tiamat_boss", "from_y": 120, "s": 1.8, "pos": {"row": "back", "pos": 2}}, {"t": 0.6, "sfx": "boss_intro_roar"},
            {"t": 2.6, "do": "vfx", "id": "ult_primordial_flood", "anchor": "screen_center"}, {"t": 2.6, "sfx": "sig_tidal_wave"},
            {"t": 4.2, "do": "flash", "colour": "#ffffff", "s": 0.5},
            {"t": 4.7, "do": "go", "to": "comic", "panels": ["panel.prologue.01", "panel.prologue.02", "panel.prologue.03"], "skip_hidden": True},
        ],
        "resume_rule": "app closed during T2–T2c: replay from wave 1 (ftue §3.2)",
    },
}
