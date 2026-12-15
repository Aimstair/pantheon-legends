"""Combat data, transcribed from design/combat-balance.md v1.3 and GDD v3.0.

Every number here comes from an approved document; the section is noted beside it.
Values marked GAP were not in any document and are starting values chosen while
writing C3 (listed in tech/data-schemas.md §9 for owner review).
"""

# ---------------------------------------------------------------- constants
ELEMENTS = {
    # GDD §4.6
    "flame":  {"strong_vs": ["storm"],  "weak_vs": ["tide"]},
    "tide":   {"strong_vs": ["flame"],  "weak_vs": ["storm"]},
    "storm":  {"strong_vs": ["tide"],   "weak_vs": ["flame"]},
    "divine": {"strong_vs": ["abyss"],  "weak_vs": []},   # Divine and Abyss both deal x1.25 to each other (GDD §4.6)
    "abyss":  {"strong_vs": ["divine"], "weak_vs": []},
}

COMBAT = {
    "version": 1,
    "source": "design/combat-balance.md v1.3",
    "roles": {  # §2.1, level 1, tier multiplier 1.0
        "guardian": {"hp": 1200, "atk": 60,  "def": 80, "spd": 90,  "crit": 0.05, "crit_dmg": 1.50, "energy_gain": 1.00},
        "striker":  {"hp": 700,  "atk": 120, "def": 40, "spd": 110, "crit": 0.15, "crit_dmg": 1.60, "energy_gain": 1.00},
        "mystic":   {"hp": 650,  "atk": 100, "def": 35, "spd": 95,  "crit": 0.08, "crit_dmg": 1.50, "energy_gain": 1.15},
        "support":  {"hp": 800,  "atk": 70,  "def": 50, "spd": 100, "crit": 0.05, "crit_dmg": 1.50, "energy_gain": 1.10},
    },
    "hybrid_blend": {"primary": 0.6, "secondary": 0.4},          # §2.1
    "tweak_limit": 0.15,                                          # §2.1, per stat (SPD, ATK, Energy gain: see SPEED, Q57)
    "tiers": {                                                    # §2.2
        "1": {"name_key": "unit.tier.t1",    "mult": 0.8, "level_cap": 30},
        "2": {"name_key": "unit.tier.t2",    "mult": 1.0, "level_cap": 40},
        "3": {"name_key": "unit.tier.t3",    "mult": 1.4, "level_cap": 60},
        "4": {"name_key": "unit.tier.t4",    "mult": 2.0, "level_cap": 80},
        "5": {"name_key": "unit.tier.t5", "mult": 2.6, "level_cap": 100},
    },
    "level_factor_per_level": 0.06,                               # §2.2 levelFactor = 1 + k(level-1)
    "ascension_mult": {"0": 0.0, "1": 0.05, "2": 0.10, "3": 0.20, "4": 0.35, "5": 0.50},   # §2.3, all stats
    # GAP: GDD §7.3 says the passive is "upgraded" at 3★ and 5★ but no number exists anywhere.
    "ascension_passive_mult": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.15, "4": 1.15, "5": 1.30},
    "shiny_mult": 0.20,                                           # §2.3 / GDD §5.6
    "caps": {"crit": 1.00, "dodge": 0.40, "damage_reduction": 0.75},   # §2.3
    "attack_interval_base_s": 1.6,                                # §3.1 interval = base × 100 / SPD
    "first_attack_jitter_s": [0.0, 1.6],                          # §3.1 was 0–0.4 s; one base interval (owner Q57, 2026-12-14)
    "mitigation": {"def_ratio_k": 2.5, "min": 0.20},              # §3.2
    "element_mult": {"advantage": 1.25, "disadvantage": 0.85, "neutral": 1.0},
    "element_crit_bonus": 0.10,
    "shield_default_s": 6,                                        # §3.3
    "energy": {"basic_hit": 20, "hit_taken": 10, "kill": 10, "max": 100},   # §3.4
    "auto_ult": {"healer_hp_threshold": 0.60, "healer_max_wait_s": 5},       # §3.5
    "hit_stop_s": {"1": 0, "2": 0, "3": 0.15, "4": 0.30, "5": 0.50, "chain": 0.10, "auto": 0},
    "chain": {"window_s": 2.0, "bonus_per_link": 0.10, "max_links": 4},
    "wave_transition": {"duration_s": 1.0, "heal_pct_max_hp": 0.10},        # §3.6
    "revive": {"hp_pct": 0.50, "energy": 50},
    "boss_control_duration_mult": 0.5,                            # §6
    "skill_level_bonus_per_level": 0.10,                          # §9, levels 1-5
    "skill_level_max": 5,
    "power": {                                                    # §12
        "hp_div": 8, "atk_mult": 2, "def_mult": 1.5, "skill_level_bonus": 0.05,
        "pet_factor_l1": 0.03, "pet_factor_l60": 0.08,
    },
    "recommended_power": {"source": "stages.recommended_power"},  # §12.3; the one source is stages.json (fitted by C7 fit_rp)
    "power_colours": {"green_at": 1.00, "yellow_at": 0.80},
    "enemy_growth": 1.024,                                        # §11.1
    # GAP: enemies have no CRIT values in §11.2. Starting value: enemies never crit.
    "enemy_crit": 0.0,
    # GAP: Kronos "enemies gain 20% less Energy" and silence on enemies. Enemies have no Energy
    # bar; their timed mechanics charge like one. See tech/data-schemas.md §6.4.
    "enemy_mechanic_charge": "timer",
}

STATUSES = {  # §6
    "stun":       {"control": True,  "stack": "replace_if_longer"},
    "freeze":     {"control": True,  "stack": "replace_if_longer"},
    "petrify":    {"control": True,  "stack": "replace_if_longer", "damage_taken_mult": 0.5},
    "slow":       {"control": False, "stack": "strongest"},
    "silence":    {"control": False, "stack": "refresh"},
    "mark":       {"control": False, "stack": "move", "damage_taken_bonus": 0.15, "until": "wave_end"},
    "burn":       {"control": False, "stack": "per_caster", "max_stacks": 3},
    "poison":     {"control": False, "stack": "per_caster_refresh", "ramp_per_s": 0.10},
    "atk_down":   {"control": False, "stack": "strongest"},
    "def_down":   {"control": False, "stack": "strongest"},
    "atk_up":     {"control": False, "stack": "strongest"},
    "spd_up":     {"control": False, "stack": "strongest"},
    "taunt":      {"control": False, "stack": "latest"},
    "shield":     {"control": False, "stack": "stack_oldest_first"},
    "darkness":   {"control": False, "stack": "refresh", "healing_mult": 0.5},   # Apep's Eclipse
}

# ---------------------------------------------------------------- effect helpers
def dmg(pct, target, **kw):        return dict(type="damage", target=target, pct=pct, **kw)
def heal(pct, target, stat="atk", **kw): return dict(type="heal", target=target, pct=pct, stat=stat, **kw)
def shield(pct, target, source="self", **kw): return dict(type="shield", target=target, pct=pct, source=source, **kw)
def taunt(s, **kw):                return dict(type="taunt", target="self", s=s, **kw)
def stun(s, target, **kw):         return dict(type="stun", target=target, s=s, **kw)
def buff(stat, pct, s, target, **kw):   return dict(type="buff", target=target, stat=stat, pct=pct, s=s, **kw)
def debuff(stat, pct, s, target, **kw): return dict(type="debuff", target=target, stat=stat, pct=pct, s=s, **kw)
def energy(n, target, **kw):       return dict(type="energy", target=target, n=n, **kw)
def pstat(stat, pct, target="self", **kw): return dict(type="passive_stat", target=target, stat=stat, pct=pct, **kw)
def scripted(handler, text_key, **params): return dict(type="scripted", handler=handler, text_key=text_key, params=params)

def skill(sid, kind, effects, trigger=None, vfx=None, **kw):
    s = {"id": sid, "kind": kind, "name_key": f"skill.{sid}.name", "effects": effects}
    if trigger: s["trigger"] = trigger
    if vfx: s["vfx"] = vfx
    s.update(kw)
    return s

ALWAYS = {"on": "always"}

# ---------------------------------------------------------------- units (§9)
# Each unit: id, pantheon, tier, roles, element, tweak, basic, passives, ultimate, art.
# Evolved forms are full entries (no inheritance at runtime); the builder copies the
# base form's skills and applies the upgrade listed in §9.
U = {}

def unit(uid, pantheon, tier, roles, element, tweak, basic, passives, ult, pool="standard", **kw):
    U[uid] = dict(id=uid, name_key=f"unit.{uid}.name", pantheon=pantheon, tier=tier, roles=roles,
                  element=element, tweak=tweak, pool=pool, skills=dict(basic=basic, passives=passives, ultimate=ult), **kw)

# ---- Greek §9.1
unit("hoplite", "greek", 1, ["guardian"], "flame", {"def": 0.10},
     skill("hoplite.basic", "basic", [dmg(90, "front")], vfx="melee_hoplite"),
     [skill("hoplite.phalanx", "passive", [pstat("def", 10, condition={"per_ally": {"row": "front", "any_of": {"pantheon": "greek", "role": "guardian"}}, "max_pct": 20})], ALWAYS)],
     skill("hoplite.ult", "ultimate", [taunt(4), shield(15, "ally.front_row", source="self.max_hp")], vfx="ult_shield_wall"),
     line="hoplite")
unit("odysseus", "greek", 2, ["support"], "tide", {"spd": 0.10},
     skill("odysseus.basic", "basic", [dmg(80, "highest_atk")], vfx="proj_arrow"),
     [skill("odysseus.cunning", "passive", [energy(20, "ally.all")], {"on": "run_start"})],
     skill("odysseus.ult", "ultimate", [energy(30, "ally.all"), buff("atk", 15, 5, "ally.all")], vfx="ult_trojan_horse"))
unit("heracles", "greek", 3, ["striker", "guardian"], "flame", {"hp": 0.10},
     skill("heracles.basic", "basic", [dmg(120, "front")], vfx="melee_heracles"),
     [skill("heracles.labors", "passive", [pstat("atk", 2, scope="run", max_stacks=12)], {"on": "kill"}, vfx="proc_labor_stack")],
     skill("heracles.ult", "ultimate", [dmg(380, "front"), taunt(2), shield(10, "self", source="self.max_hp")], vfx="ult_club_nemea"),
     line="heracles")
unit("athena", "greek", 4, ["guardian"], "divine", {"atk": 0.10},
     skill("athena.basic", "basic", [dmg(100, "front")], vfx="melee_athena"),
     [skill("athena.aegis", "passive", [pstat("damage_taken_reduction", 10, target="ally.back_row")], ALWAYS)],
     skill("athena.ult", "ultimate", [taunt(4), shield(20, "ally.all", source="self.max_hp"), stun(1, "front_row")], vfx="ult_gorgoneion"))
unit("zeus", "greek", 4, ["mystic"], "storm", {"atk": 0.10, "hp": -0.05},
     skill("zeus.basic", "basic", [dmg(110, "random")], vfx="proj_zeus_bolt"),
     [skill("zeus.thunderer", "passive", [dict(type="chain", target="chain_next", n=1, pct=50, chance=20)], {"on": "basic_hit"}, vfx="proc_zeus_chain")],
     skill("zeus.ult", "ultimate", [dict(type="chain", target="chain", n=4, pct=260), stun(1, "chain_first")], vfx="ult_aegis_storm"))
unit("kronos", "greek", 5, ["mystic"], "abyss", {"hp": 0.10},
     skill("kronos.basic", "basic", [dmg(120, "back_most")], vfx="proj_kronos_sand"),
     [skill("kronos.devourer", "passive", [pstat("enemy_charge_rate", -20, target="enemy.all", boss_pct=-10), pstat("spd", 10, target="ally.all")], ALWAYS, vfx="proc_clock_tick")],
     skill("kronos.ult", "ultimate", [dmg(300, "all"), dict(type="slow", target="all", pct=30, s=4), dict(type="energy_set", target="ally.least_energy", n=50)], vfx="ult_scythe_ages"),
     unlock={"boss": "kronos_boss"})

# ---- Norse §9.2
unit("shieldmaiden", "norse", 1, ["guardian"], "tide", {"hp": 0.05},
     skill("shieldmaiden.basic", "basic", [dmg(90, "front")], vfx="melee_shieldmaiden"),
     [skill("shieldmaiden.linden", "passive", [dict(type="every_n", n=4, action="hit_taken", effect=pstat("damage_taken_reduction", 40, scope="that_hit"))], ALWAYS)],
     skill("shieldmaiden.ult", "ultimate", [dmg(200, "front"), stun(1, "front"), shield(15, "self", source="self.max_hp")], vfx="ult_shield_charge"),
     line="shieldmaiden")
unit("sigurd", "norse", 2, ["striker"], "storm", {"atk": 0.05},
     skill("sigurd.basic", "basic", [dmg(115, "front")], vfx="melee_sigurd"),
     [skill("sigurd.dragon_blood", "passive", [pstat("damage_vs_elite_boss", 15)], ALWAYS, vfx="fx_gram_glow")],
     skill("sigurd.ult", "ultimate", [dict(type="damage_ignore_def", target="highest_hp", pct=350, ignore=30)], vfx="ult_gram"))
unit("valkyrie", "norse", 3, ["support", "striker"], "divine", {"spd": 0.10},
     skill("valkyrie.basic", "basic", [dmg(100, "front")], vfx="melee_valkyrie"),
     [skill("valkyrie.chooser", "passive", [dict(type="revive", target="ally.first_fallen", pct=30)], {"on": "ally_death", "once_per": "run"}, vfx="fx_revive")],
     skill("valkyrie.ult", "ultimate", [dmg(180, "random_n", n=3), heal(8, "ally.all", stat="target.max_hp")], vfx="ult_ride_valkyries"),
     line="valkyrie")
unit("thor", "norse", 4, ["striker"], "storm", {"atk": 0.10},
     skill("thor.basic", "basic", [dmg(125, "front")], vfx="melee_thor"),
     [skill("thor.mjolnir", "passive", [dict(type="every_n", n=3, action="basic_attack", effect=dict(type="repeat_hit", n=2))], ALWAYS, vfx="proc_mjolnir_return")],
     skill("thor.ult", "ultimate", [dmg(450, "front"), dmg(120, "all_except_front"), stun(1.5, "front")], vfx="ult_thunderstrike"))
unit("loki", "norse", 4, ["mystic"], "flame", {"spd": 0.10},
     skill("loki.basic", "basic", [dmg(100, "random"), debuff("atk", 5, 6, "same", max_stacks=3)], vfx="proj_loki_dagger"),
     [skill("loki.shapeshifter", "passive", [pstat("dodge", 15)], ALWAYS, vfx="proc_loki_dodge")],
     skill("loki.ult", "ultimate", [dmg(200, "all"), debuff("atk", 25, 5, "all"), debuff("def", 20, 5, "all")], vfx="ult_loki_mischief"))
unit("ymir", "norse", 5, ["guardian"], "tide", {"hp": 0.15},
     skill("ymir.basic", "basic", [dmg(110, "front_row")], vfx="fx_ymir_roar"),
     [skill("ymir.frost", "passive", [debuff("spd", 5, 4, "attacker", max_stacks=4)], {"on": "hit_taken"})],
     skill("ymir.ult", "ultimate", [taunt(5), shield(30, "self", source="self.max_hp"), dmg(200, "all"), dict(type="freeze", target="all", s=1.5)], vfx="ult_rime_wrath"),
     unlock={"boss": "ymir_boss"})

# ---- Egyptian §9.3
unit("medjay", "egyptian", 1, ["striker"], "flame", {"crit_points": 0.05},
     skill("medjay.basic", "basic", [dmg(110, "lowest_hp")], vfx="proj_arrow"),
     [skill("medjay.desert_hunter", "passive", [pstat("crit", 10)], ALWAYS)],
     skill("medjay.ult", "ultimate", [dict(type="multi_hit", target="random", n=5, pct=90)], vfx="ult_arrow_rain"),
     line="medjay")
unit("setne", "egyptian", 2, ["mystic"], "abyss", {"energy_gain": 0.10},
     skill("setne.basic", "basic", [dmg(100, "front")], vfx="proj_setne_page"),
     [skill("setne.book", "passive", [pstat("damage_dealt", 15, condition={"target_hp_below": 0.30})], ALWAYS)],
     skill("setne.ult", "ultimate", [dmg(220, "all"), dict(type="silence", target="all", s=3, boss_s=1)], vfx="ult_book_thoth"))
unit("sphinx", "egyptian", 3, ["guardian"], "storm", {"def": 0.10},
     skill("sphinx.basic", "basic", [dmg(100, "front")], vfx="melee_sphinx"),
     [skill("sphinx.riddle", "passive", [stun(1, "attacker", chance=15, cooldown_per_target_s=3)], {"on": "hit_taken"}, vfx="proc_riddle")],
     skill("sphinx.ult", "ultimate", [taunt(4), shield(25, "self", source="self.max_hp"), stun(2, "highest_atk_n", n=2)], vfx="ult_sphinx_riddle"),
     line="sphinx")
unit("anubis", "egyptian", 4, ["support"], "abyss", {"atk": 0.10},
     skill("anubis.basic", "basic", [dmg(100, "lowest_hp")], vfx="proj_anubis_claw"),
     [skill("anubis.weigher", "passive", [pstat("lifesteal", 6, target="ally.all")], ALWAYS)],
     skill("anubis.ult", "ultimate", [dmg(250, "lowest_hp"), dict(type="execute", target="same", pct=20), dict(type="heal_from_damage", target="ally.all_split", pct=30)], vfx="ult_judgment"))
unit("ra", "egyptian", 4, ["mystic"], "divine", {"atk": 0.05, "crit_points": 0.05},
     skill("ra.basic", "basic", [dmg(110, "front"), dict(type="burn", target="same", pct=5, s=3)], vfx="proj_ra_chakram"),
     [skill("ra.sun_barque", "passive", [heal(3, "ally.all", stat="target.max_hp")], {"on": "every_s", "s": 10}, vfx="proc_sun_barque")],
     skill("ra.ult", "ultimate", [dmg(320, "all"), dict(type="burn", target="all", pct=10, s=4)], vfx="ult_solar_flare"))
unit("apep", "egyptian", 5, ["striker"], "tide", {"atk": 0.15, "def": -0.10},
     skill("apep.basic", "basic", [dmg(130, "front"), dict(type="poison", target="same", pct=4, s=4)], vfx="melee_apep"),
     [skill("apep.coils", "passive", [scripted("same_target_stack", "skill.apep.coils.desc", pct_per_stack=6, max_stacks=5)], ALWAYS)],
     skill("apep.ult", "ultimate", [dmg(600, "highest_atk"), dict(type="dispel_buffs", target="same"), heal(20, "self", stat="self.max_hp")], vfx="ult_swallow_light"),
     unlock={"boss": "apep_boss"})

# ---- Mesopotamian §9.4
unit("priestess", "mesopotamian", 1, ["support"], "tide", {"hp": 0.05},
     skill("priestess.basic", "basic", [dmg(70, "front")], vfx="proj_priestess_drop"),
     [skill("priestess.rites", "passive", [heal(120, "ally.lowest_hp")], {"on": "every_s", "s": 8}, vfx="fx_heal")],
     skill("priestess.ult", "ultimate", [heal(180, "ally.all")], vfx="ult_hymn_star"),
     line="priestess")
unit("enkidu", "mesopotamian", 2, ["guardian", "striker"], "flame", {"atk": 0.10},
     skill("enkidu.basic", "basic", [dmg(110, "front")], vfx="melee_enkidu"),
     [skill("enkidu.wild", "passive", [pstat("atk", 15, condition={"self_hp_above": 0.5}), pstat("def", 15, condition={"self_hp_below": 0.5})], ALWAYS)],
     skill("enkidu.ult", "ultimate", [dmg(260, "front"), taunt(3)], vfx="ult_bull_wrestle"))
unit("gilgamesh", "mesopotamian", 3, ["striker"], "tide", {"crit_dmg_points": 0.15},
     skill("gilgamesh.basic", "basic", [dmg(120, "front")], vfx="melee_gilgamesh"),
     [skill("gilgamesh.divine", "passive", [pstat("atk", 10, condition={"per_ally": {"any_of": {"pantheon": "mesopotamian"}}, "max_pct": 20})], ALWAYS)],
     skill("gilgamesh.ult", "ultimate", [dict(type="damage_ignore_shield", target="front", pct=420)], vfx="ult_fall_humbaba"),
     line="gilgamesh")
unit("ishtar", "mesopotamian", 4, ["mystic"], "divine", {"crit_points": 0.05},
     skill("ishtar.basic", "basic", [dmg(105, "random")], vfx="proj_ishtar_star"),
     [skill("ishtar.morning_star", "passive", [pstat("crit", 10, target="ally.all")], ALWAYS)],
     skill("ishtar.ult", "ultimate", [dmg(280, "all"), buff("atk", 20, 5, "ally.all")], vfx="ult_star_rain"))
unit("marduk", "mesopotamian", 4, ["guardian", "support"], "storm", {"def": 0.10},
     skill("marduk.basic", "basic", [dmg(100, "front")], vfx="melee_marduk"),
     [skill("marduk.fifty_names", "passive", [pstat("shield_received", 20, target="ally.all")], ALWAYS)],
     skill("marduk.ult", "ultimate", [taunt(3), shield(18, "ally.all", source="self.max_hp"), stun(1.5, "all")], vfx="ult_four_winds"))
unit("tiamat", "mesopotamian", 5, ["mystic"], "abyss", {"hp": 0.10, "atk": 0.05},
     skill("tiamat.basic", "basic", [dmg(120, "random_n", n=2)], vfx="proj_tiamat_serpent"),
     [skill("tiamat.mother", "passive", [dict(type="summon", target="ally.slot_minion", unit="chaos_spawn", s=10, stat_pct=20, max_alive=1)], {"on": "every_s", "s": 15}, vfx="proc_spawn_pool")],
     skill("tiamat.ult", "ultimate", [dmg(350, "all"), debuff("def", 30, 5, "all")], vfx="ult_primordial_flood"),
     unlock={"boss": "tiamat_boss"})

# ---- Event §9.5 and season §9.6
unit("perseus", "greek", 3, ["striker"], "divine", {"spd": 0.10},
     skill("perseus.basic", "basic", [dmg(115, "lowest_hp")], vfx="melee_perseus"),
     [skill("perseus.mirror", "passive", [dict(type="block_control", target="self", statuses=["stun", "freeze", "petrify"], n=1, per="wave")], ALWAYS, vfx="proc_mirror_block")],
     skill("perseus.ult", "ultimate", [dmg(360, "lowest_hp"), dict(type="overflow", target="next_lowest_hp", pct=50, condition={"target_dies": True})], vfx="ult_wings_hermes"),
     pool="event", line="perseus", event="trials_of_olympus")
unit("volva", "norse", 3, ["support"], "abyss", {"energy_gain": 0.10},
     skill("volva.basic", "basic", [dmg(90, "front")], vfx="proj_volva_rune"),
     [skill("volva.seidr", "passive", [dict(type="mark", target="highest_atk")], {"on": "wave_start"}, vfx="st_volva_mark")],
     skill("volva.ult", "ultimate", [energy(25, "ally.all"), debuff("def", 20, 5, "all"), dict(type="silence", target="marked", s=2)], vfx="ult_prophecy_ragnarok"),
     pool="season", season=1)

# ---------------------------------------------------------------- attack speed spread (owner Q57, 2026-12-14)
# Every unit (all 39 forms) gets its own SPD; no two share one. The builder turns each
# value into the unit's SPD tweak and compensates in the same tweak:
#   ATK         × old SPD / new SPD  -> basic-attack damage per second unchanged
#   Energy gain × old SPD / new SPD  -> Energy per second from basic hits unchanged (§3.4 gives
#                                       Energy per attack landed), so ultimates come at the same pace
# "Old SPD" is the role template (60/40 hybrid blend) × (1 + the §9 SPD tweak). Q57 lets these
# three tweaks go past the §2.1 ±15% cap (to ±SPEED_TWEAK_LIMIT); every other stat keeps ±15%.
# Zeus (95) and Heracles (102) keep their old SPD so the §2.4 worked example (T-STAT-1) and
# the hybrid fixture stay as written.
SPEED_TWEAK_LIMIT = 0.30
SPEED = {
    # Greek
    "hoplite":              (84,  "spear wall: steady, a little slower than the template"),
    "hoplite_champion":     (81,  "heavier Spartan panoply"),
    "hoplite_colossus":     (77,  "bronze colossus: slow, heavy blows"),
    "odysseus":             (116, "quick archer, one of the fastest Supports"),
    "heracles":             (102, "unchanged (hybrid fixture, §2.1 blend)"),
    "heracles_ascended":    (105, "the god is a touch quicker than the hero"),
    "athena":               (89,  "war goddess: the quickest of the God-tier Guardians"),
    "zeus":                 (95,  "unchanged (T-STAT-1, §2.4)"),
    "kronos":               (85,  "the Titan of time takes his time: slow, heavy sand"),
    # Norse
    "shieldmaiden":         (91,  "light shield: the fastest pure Guardian"),
    "shieldmaiden_jarl":    (87,  "jarl's heavier kit"),
    "shieldmaiden_warlord": (79,  "einherjar warlord: slow, crushing"),
    "sigurd":               (124, "dragon-slayer's quick sword"),
    "valkyrie":             (118, "rider: fast for a Support"),
    "valkyrie_queen":       (122, "the queen rides faster"),
    "thor":                 (112, "big hammer: the slowest God Striker, hardest hits"),
    "loki":                 (110, "trickster: the fastest Mystic"),
    "ymir":                 (70,  "frost giant: the slowest unit, the hardest single blows"),
    # Egyptian
    "medjay":               (130, "desert archer: fast, light arrows"),
    "medjay_captain":       (134, "captain looses faster"),
    "medjay_sunblessed":    (138, "sun-blessed volleys"),
    "setne":                (97,  "scholar reading from the book"),
    "sphinx":               (75,  "the sphinx waits, then strikes"),
    "sphinx_great":         (72,  "the Great Sphinx: slower still"),
    "anubis":               (92,  "the judge weighs each blow"),
    "ra":                   (90,  "the sun barque moves slowly"),
    "apep":                 (127, "striking serpent"),
    # Mesopotamian
    "priestess":            (98,  "temple rites"),
    "priestess_high":       (96,  "longer hymns"),
    "priestess_oracle":     (94,  "the oracle's slow, heavy orb"),
    "enkidu":               (99,  "wild man, quicker than a Guardian"),
    "gilgamesh":            (117, "the hero-king's sword"),
    "gilgamesh_king":       (114, "the king's greater blade, a little slower"),
    "ishtar":               (106, "the morning star: a quick Mystic"),
    "marduk":               (93,  "storm lord holding the line"),
    "tiamat":               (83,  "the primordial sea: slow, vast"),
    # Event and season
    "perseus":              (132, "winged sandals"),
    "perseus_slayer":       (140, "Gorgon slayer: the fastest unit, the lightest hits"),
    "volva":                (101, "seeress chanting runes"),
}


def apply_speed_spread(units):
    """Q57: rewrite each unit's spd/atk/energy_gain tweaks from SPEED (see above)."""
    roles = COMBAT["roles"]
    blend = COMBAT["hybrid_blend"]
    assert set(SPEED) == set(units), f"SPEED must list every unit: {sorted(set(units) ^ set(SPEED))}"
    assert len({v[0] for v in SPEED.values()}) == len(SPEED), "two units share an SPD"
    for uid, u in units.items():
        r = u["roles"]
        tpl = (lambda s: roles[r[0]][s] if len(r) == 1 else roles[r[0]][s] * blend["primary"] + roles[r[1]][s] * blend["secondary"])
        tw = u["tweak"]
        old_spd = tpl("spd") * (1 + tw.get("spd", 0))
        new_spd = SPEED[uid][0]
        k = old_spd / new_spd
        new = dict(tw)
        new["spd"] = round(new_spd / tpl("spd") - 1, 6)
        new["atk"] = round((1 + tw.get("atk", 0)) * k - 1, 4)
        new["energy_gain"] = round((1 + tw.get("energy_gain", 0)) * k - 1, 4)
        for s in ("spd", "atk", "energy_gain"):
            if abs(new[s]) < 1e-9:
                new.pop(s)
            assert abs(new.get(s, 0)) <= SPEED_TWEAK_LIMIT, f"{uid}: {s} tweak {new.get(s)} past the Q57 limit"
        u["tweak"] = new


# Tiamat's minion (§9.4), not collectible
MINIONS = {
    "chaos_spawn": {"id": "chaos_spawn", "name_key": "unit.chaos_spawn.name", "archetype": "grunt", "row": "front",
                    "attack_interval_s": 1.6, "basic_pct": 80, "counts_for_wipe": False, "element": "abyss"},
}

# ---------------------------------------------------------------- evolutions (GDD §5.5, combat §9)
# upgrade: changes to the base ultimate's effects (index -> new fields) and the new passive.
EVOLUTIONS = [
    # line, from, to, to_tier, cost_step, ultimate upgrade, new passive, vfx, crest id
    ("hoplite", "hoplite", "hoplite_champion", 2, "t1_t2",
        {"ult_set": {1: {"pct": 20}, 0: {"s": 5}}, "ult_vfx": "ult_shield_wall_champion"},
        skill("hoplite_champion.hold_line", "passive", [shield(25, "self", source="self.max_hp")], {"on": "self_hp_below", "threshold": 0.30, "once_per": "run"}),
        "evo_spartan_champion"),
    ("hoplite", "hoplite_champion", "hoplite_colossus", 3, "t2_t3",
        {"ult_add": [stun(1.5, "front")], "ult_vfx": "ult_shield_wall_colossus"},
        skill("hoplite_colossus.bronze_body", "passive", [pstat("damage_taken_reduction", 10, condition={"attacker_is": "boss"})], ALWAYS),
        "evo_bronze_colossus"),
    ("shieldmaiden", "shieldmaiden", "shieldmaiden_jarl", 2, "t1_t2",
        {"ult_set": {1: {"s": 1.5}, 2: {"pct": 20}}},
        skill("shieldmaiden_jarl.brothers", "passive", [pstat("def", 10, target="ally.adjacent")], ALWAYS),
        "evo_shield_jarl"),
    ("shieldmaiden", "shieldmaiden_jarl", "shieldmaiden_warlord", 3, "t2_t3",
        {"ult_set": {0: {"target": "front_row"}}, "ult_vfx": "ult_einherjar_charge"},
        skill("shieldmaiden_warlord.valhalla", "passive", [dict(type="revive", target="self", pct=40)], {"on": "self_death", "once_per": "run"}),
        "evo_einherjar_warlord"),
    ("medjay", "medjay", "medjay_captain", 2, "t1_t2",
        {"ult_set": {0: {"n": 7}}, "ult_vfx": "ult_arrow_rain_captain", "basic_vfx": "proj_medjay_captain"},
        skill("medjay_captain.patrol", "passive", [pstat("crit", 8, target="ally.role.striker")], ALWAYS),
        None),
    ("medjay", "medjay_captain", "medjay_sunblessed", 3, "t2_t3",
        {"ult_add": [dict(type="burn", target="same", pct=5, s=4)], "ult_vfx": "ult_arrow_rain_sun", "basic_vfx": "proj_medjay_sun"},
        skill("medjay_sunblessed.blessed_aim", "passive", [energy(3, "self")], {"on": "crit"}),
        None),
    ("priestess", "priestess", "priestess_high", 2, "t1_t2",
        {"ult_add": [dict(type="cleanse", target="ally.all", n=1)], "basic_vfx": "proj_high_priestess"},
        skill("priestess_high.grove", "passive", [pstat("healing", 15)], ALWAYS),
        None),
    ("priestess", "priestess_high", "priestess_oracle", 3, "t2_t3",
        {"ult_add": [shield(10, "ally.all", source="self.max_hp")], "basic_vfx": "proj_oracle_orb"},
        skill("priestess_oracle.foresight", "passive", [dict(type="survive_lethal", target="ally.any", hp=1)], {"on": "ally_lethal_hit", "once_per": "run"}),
        None),
    ("heracles", "heracles", "heracles_ascended", 4, "t3_t4",
        {"ult_set": {0: {"pct": 450}}, "ult_add": [dict(type="splash", target="adjacent", pct=50)], "ult_vfx": "ult_club_nemea_ascended"},
        skill("heracles_ascended.apotheosis", "passive", [dict(type="immune", target="self", statuses=["stun"]), pstat("hp", 10)], ALWAYS),
        "evo_heracles_ascended"),
    ("valkyrie", "valkyrie", "valkyrie_queen", 4, "t3_t4",
        {"ult_set": {1: {"pct": 12}}, "ult_add": [buff("atk", 10, 5, "ally.all")], "ult_vfx": "ult_ride_valkyries_queen",
         "passive_set": {"valkyrie.chooser": {0: {"pct": 50}}}},
        skill("valkyrie_queen.einherjar_call", "passive", [buff("atk", 20, 6, "ally.revived")], {"on": "ally_revived"}),
        "evo_valkyrie_queen"),
    ("sphinx", "sphinx", "sphinx_great", 4, "t3_t4",
        {"ult_set": {2: {"n": 3}}, "ult_vfx": "ult_sphinx_riddle_great"},
        skill("sphinx_great.plateau", "passive", [pstat("def", 15, target="ally.back_row")], ALWAYS),
        "evo_great_sphinx"),
    ("gilgamesh", "gilgamesh", "gilgamesh_king", 4, "t3_t4",
        {"ult_set": {0: {"pct": 500}}, "ult_add": [dmg(150, "all")], "ult_vfx": "ult_walls_uruk"},
        skill("gilgamesh_king.walls", "passive", [pstat("def", 8, target="ally.all")], ALWAYS),
        "evo_gilgamesh_king"),
    ("perseus", "perseus", "perseus_slayer", 4, "t3_t4_event",
        {"ult_replace": [dmg(300, "all"), dict(type="petrify", target="front_row", s=2, boss_s=1)], "ult_vfx": "ult_medusa_gaze", "ult_name": "perseus_slayer.ult"},
        skill("perseus_slayer.stone_stare", "passive", [pstat("damage_dealt", 20, condition={"target_status_any": ["stun", "petrify"]})], ALWAYS),
        "evo_gorgon_slayer"),
]

EVOLUTION_COSTS = {  # GDD §5.5, economy §6.1
    "t1_t2": {"sigils": 20, "crests": 5,  "dust": 30,  "cores": 0, "gold": 10000},
    "t2_t3": {"sigils": 40, "crests": 15, "dust": 80,  "cores": 0, "gold": 40000},
    "t3_t4": {"sigils": 80, "crests": 30, "dust": 150, "cores": 5, "gold": 100000},
    "t3_t4_event": {"sigils": 80, "event_relics": 30, "dust": 150, "cores": 5, "gold": 100000},   # combat §9.5
}
EVOLUTION_REQUIREMENTS = {"at_level_cap": True, "min_ascension": 3}   # GDD §5.5

# ---------------------------------------------------------------- face points (portrait crops, UI spec §5.4)
FACE = {
    "anubis": (66, 47), "apep": (65, 52), "athena": (67, 49), "enkidu": (80, 46), "gilgamesh": (77, 46),
    "gilgamesh_king": (77, 51), "heracles": (74, 50), "heracles_ascended": (73, 55), "hoplite": (73, 49),
    "hoplite_champion": (72, 46), "hoplite_colossus": (71, 46), "ishtar": (74, 55), "kronos": (71, 48),
    "loki": (71, 50), "marduk": (67, 50), "medjay": (70, 50), "medjay_captain": (63, 53), "medjay_sunblessed": (68, 57),
    "odysseus": (68, 45), "perseus": (70, 51), "perseus_slayer": (68, 52), "priestess": (70, 52), "priestess_high": (71, 52),
    "priestess_oracle": (73, 51), "ra": (70, 50), "setne": (70, 41), "shieldmaiden": (70, 52), "shieldmaiden_jarl": (72, 50),
    "shieldmaiden_warlord": (70, 56), "sigurd": (79, 49), "sphinx": (75, 50), "sphinx_great": (69, 50), "thor": (73, 46),
    "tiamat": (69, 49), "valkyrie": (71, 52), "valkyrie_queen": (72, 52), "volva": (71, 43), "ymir": (80, 47), "zeus": (72, 48),
}

# Rare-pull cutscenes (GDD §6.1); the eye bands are the ones art/tools/cutscenes.py uses.
# GAP: only Zeus and Kronos have measured eye bands; the other 10 are measured when their
# cutscenes are rendered (C3 doc §9). Realm backgrounds and signature effects are set here.
CUTSCENES = {   # GDD §6.1; coordinates in the 256 px showcase. Measured on a grid for Zeus, Kronos, Loki, Ishtar, Marduk, Apep and Tiamat; the rest derived from FACE and checked by eye (2026-12-13).
    "zeus":    {"template": "god", "eye_band": [108, 86, 208, 114], "eye_glint": [150, 103], "bg": "bg_othrys_b", "signature_vfx": "ult_aegis_storm"},
    "athena":  {"template": "god", "bg": "bg_othrys_a", "signature_vfx": "ult_gorgoneion"},
    "thor":    {"template": "god", "bg": "bg_ginnungagap_b", "signature_vfx": "ult_thunderstrike"},
    "loki":    {"template": "god", "eye_band": [101, 66, 201, 94], "eye_glint": [143, 83], "bg": "bg_ginnungagap_a", "signature_vfx": "ult_loki_mischief"},
    "anubis":  {"template": "god", "bg": "bg_amduat_a", "signature_vfx": "ult_judgment"},
    "ra":      {"template": "god", "bg": "bg_amduat_b", "signature_vfx": "ult_solar_flare"},
    "ishtar":  {"template": "god", "eye_band": [78, 94, 178, 122], "eye_glint": [120, 111], "bg": "bg_apsu_a", "signature_vfx": "ult_star_rain"},
    "marduk":  {"template": "god", "eye_band": [98, 86, 198, 114], "eye_glint": [140, 103], "bg": "bg_apsu_b", "signature_vfx": "ult_four_winds"},
    "kronos":  {"template": "primordial", "eye_band": [95, 84, 205, 108], "eye_glow": [128, 91, 170, 102], "bg": "bg_othrys_boss", "signature_vfx": "ult_scythe_ages"},
    "ymir":    {"template": "primordial", "bg": "bg_ginnungagap_boss", "signature_vfx": "ult_rime_wrath"},
    "apep":    {"template": "primordial", "eye_band": [84, 69, 194, 93], "eye_glow": [117, 76, 159, 87], "bg": "bg_amduat_boss", "signature_vfx": "ult_swallow_light"},
    "tiamat":  {"template": "primordial", "eye_band": [87, 95, 197, 119], "eye_glow": [120, 102, 162, 113], "bg": "bg_apsu_boss", "signature_vfx": "ult_primordial_flood"},
}
for _u, _c in CUTSCENES.items():   # derive the eye coordinates from the sprite face point (offsets taken from Zeus and Kronos)
    if "eye_band" in _c: _c["eyes_source"] = "measured"; continue
    fx, fy = FACE[_u][0] * 2, FACE[_u][1] * 2
    if _c["template"] == "god":
        gx, gy = fx + 6, fy + 7
        _c.update(eye_band=[gx - 42, gy - 17, gx + 58, gy + 11], eye_glint=[gx, gy])
    else:
        cx, cy = fx + 7, fy
        _c.update(eye_band=[cx - 54, cy - 12, cx + 56, cy + 12], eye_glow=[cx - 21, cy - 5, cx + 21, cy + 6])
    _c["eyes_source"] = "derived_from_face"   # check each in the cutscene preview (art/tools/cutscenes.py) during M5

# ---------------------------------------------------------------- pets (combat §10, GDD §5.7)
PETS = {
    "scarab":   {"tier": 2, "element": "flame",  "myth": "egyptian", "passive": pstat("def", 5, target="ally.all"),
                 "active": [shield(10, "ally.front_row", source="target.max_hp")], "vfx": "pet_scarab_sunball"},
    "ravens":   {"tier": 2, "element": "abyss",  "myth": "norse",    "passive": pstat("energy_gain", 8, target="ally.all"),
                 "active": [energy(25, "ally.least_energy")], "vfx": "pet_ravens_swoop"},
    "pegasus":  {"tier": 3, "element": "divine", "myth": "greek",    "passive": pstat("hp", 5, target="ally.all"),
                 "active": [heal(15, "ally.lowest_hp", stat="target.max_hp")], "vfx": "pet_pegasus_feather"},
    "cerberus": {"tier": 3, "element": "abyss",  "myth": "greek",    "passive": pstat("atk", 5, target="ally.all"),
                 "active": [dict(type="multi_hit", target="random", n=3, pct=80, atk_source="squad_avg")], "vfx": "pet_cerberus_bite"},
    "sleipnir": {"tier": 3, "element": "storm",  "myth": "norse",    "passive": pstat("spd", 5, target="ally.all"),
                 "active": [buff("spd", 30, 4, "ally.all")], "vfx": "pet_sleipnir_gallop"},
    "bennu":    {"tier": 4, "element": "flame",  "myth": "egyptian", "passive": pstat("healing", 5, target="ally.all"),
                 "active": [heal(6, "ally.all", stat="target.max_hp"), dict(type="cleanse", target="ally.all", n=1)], "vfx": "pet_bennu_flame"},
}
PET_RULES = {
    "level_max": 60, "level_scale_at_max": 2.0,                       # L1 value to double at L60
    "ascension_mult": {"0": 1.0, "1": 1.05, "2": 1.10, "3": 1.20, "4": 1.35, "5": 1.50},
    "shiny_mult": 1.20,
    "first_cast_s": 6, "cooldown_s": 12, "can_crit": False,
    "storage_slots": 100,
}
EGGS = {
    "amduat": {"chapter": 3, "pets": {"scarab": 0.35, "ravens": 0.35, "pegasus": 0.09, "cerberus": 0.09, "sleipnir": 0.09, "bennu": 0.03},
               "shiny_chance": 0.01},
}

# ---------------------------------------------------------------- synergies (combat §5)
SYNERGIES = {
    "pantheon": {
        "greek":        {"stat": "atk",       "pct": {"2": 8, "3": 15, "4": 25},
                         "passive": {"3": {"id": "glory", "effects": [pstat("ult_damage", 15, target="ally.all", condition={"first_ult_in_wave": True})]},
                                     "4": {"id": "glory", "effects": [pstat("ult_damage", 30, target="ally.all", condition={"first_ult_in_wave": True})]}}},
        "norse":        {"stat": "hp",        "pct": {"2": 8, "3": 15, "4": 25},
                         "passive": {"3": {"id": "berserk", "effects": [pstat("atk", 15, target="ally.all", condition={"self_hp_below": 0.5})]},
                                     "4": {"id": "berserk", "effects": [pstat("atk", 25, target="ally.all", condition={"self_hp_below": 0.5}), pstat("lifesteal", 5, target="ally.all", condition={"self_hp_below": 0.5})]}}},
        "egyptian":     {"stat": "lifesteal", "pct": {"2": 3, "3": 5, "4": 8},
                         "passive": {"3": {"id": "rebirth", "effects": [dict(type="revive", target="ally.first_fallen", pct=20, once_per="run")]},
                                     "4": {"id": "rebirth", "effects": [dict(type="revive", target="ally.first_fallen", pct=40, once_per="run")]}}},
        "mesopotamian": {"stat": "tablet",    "pct": {"2": 8, "3": 15, "4": 25},
                         "passive": {"3": {"id": "decree", "effects": [energy(10, "ally.least_energy", trigger="ally_ult_cast")]},
                                     "4": {"id": "decree", "effects": [energy(20, "ally.least_energy", trigger="ally_ult_cast")]}}},
    },
    "tablet_by_role": {"striker": ["atk"], "mystic": ["atk"], "guardian": ["hp", "def"], "support": ["healing", "shield_given"]},
    "balanced_court": {"pct_all_stats": 10, "requires_roles": ["striker", "mystic", "guardian", "support"], "hybrid_counts_as": "primary"},
    "counts": "squad_only",   # helper and pet never count
}

# ---------------------------------------------------------------- Blessings (GDD §7.4, combat §8)
BLESSINGS = [
    ("fierce", "common", ["striker"], [pstat("atk", 6), pstat("crit", 3)]),
    ("arcane", "common", ["mystic"], [pstat("atk", 5), pstat("energy_gain", 5)]),
    ("sturdy", "common", ["guardian"], [pstat("hp", 6), pstat("def", 4)]),
    ("gentle", "common", ["support"], [pstat("healing", 6), pstat("hp", 4)]),
    ("hawk_eyed", "rare", ["striker"], [pstat("atk", 8), pstat("crit", 6), pstat("crit_dmg", 10)]),
    ("battle_hardened", "rare", ["guardian"], [pstat("hp", 10), pstat("def", 8)]),
    ("zealous", "rare", ["tempo"], [pstat("spd", 8), pstat("energy_gain", 10)]),
    ("warden", "rare", ["guardian", "support"], [pstat("def", 8), pstat("shield_given", 10), pstat("shield_received", 10)]),
    ("bloodthirsty", "epic", ["striker"], [pstat("atk", 15), pstat("crit_dmg", 10), pstat("lifesteal", 5)]),
    ("battle_priest", "epic", ["support", "striker"], [pstat("atk", 12), pstat("healing", 12),
        dict(type="heal", target="ally.lowest_hp_pct", pct=2, stat="target.max_hp", trigger="basic_hit")]),
    ("storm_sage", "epic", ["mystic", "tempo"], [pstat("ult_damage", 12), pstat("spd", 8), pstat("energy_gain", 10)]),
    ("aegis_born", "legendary", ["guardian"], [pstat("hp", 30), pstat("def", 15), pstat("taunt_duration", 15), pstat("shield_given", 15)]),
    ("oracles_sight", "legendary", ["mystic"], [dict(type="energy_start", target="self", n=50, scales=False), pstat("energy_gain", 20), pstat("ult_damage", 20)]),
    ("chosen_fates", "mythic", ["striker"], [pstat("atk", 50), pstat("crit_dmg", 30), pstat("ult_damage", 25)]),
    ("voice_gods", "mythic", ["support"], [pstat("healing", 50), pstat("shield_given", 50), pstat("energy_gain", 25),
        dict(type="buff", target="ally.all", stat="all", pct=10, s=None, while_holder_alive=True)]),
]
BLESSING_RULES = {
    "rarity_odds": {"common": 0.50, "rare": 0.30, "epic": 0.15, "legendary": 0.045, "mythic": 0.005},
    "cost": {"normal": 1, "focused": 3},
    "attunement": {"single": 1.2, "hybrid_both": 1.3, "tempo_attunes": False},
    "unscaled": ["energy_start", "s", "cooldown_s"],
    "parked": ["undying", "heart_titan", "warlord", "brawler"],
}

# ---------------------------------------------------------------- gear (combat §7, GDD §7.1, economy §8)
GEAR = {
    "slots": {"head": ["hp_pct", "crit"], "body": ["def_pct", "hp_pct"], "arm": ["atk_pct", "spd_pct"]},
    "main_value": {   # at +0
        "common":    {"hp_pct": 8,  "atk_pct": 8,  "def_pct": 8,  "spd_pct": 4,  "crit": 4},
        "rare":      {"hp_pct": 12, "atk_pct": 12, "def_pct": 12, "spd_pct": 6,  "crit": 6},
        "epic":      {"hp_pct": 16, "atk_pct": 16, "def_pct": 16, "spd_pct": 8,  "crit": 8},
        "legendary": {"hp_pct": 20, "atk_pct": 20, "def_pct": 20, "spd_pct": 10, "crit": 10},
    },
    "enhance": {"max": 10, "per_level_of_base": 0.10,
                "ore": [10, 15, 20, 30, 40, 55, 70, 90, 110, 140],
                "ore_rarity_mult": {"common": 1, "rare": 1.5, "epic": 2.5, "legendary": 4},
                "gold_per_ore": 200, "sigils_from": 6, "sigils": [2, 3, 4, 6, 8]},
    "ascension": {"max": 5, "main_mult": {"0": 1.0, "1": 1.06, "2": 1.12, "3": 1.18, "4": 1.26, "5": 1.35},
                  "extra_substat_at": 3, "set_bonus_per_5star_piece": 0.10, "ore_refund": 0.5,
                  "copy_rule": "same_set_slot_rarity"},
    "substat_count": {"common": 1, "rare": 2, "epic": 3, "legendary": 3},
    "substat_max": 4,
    "substats": {   # ranges, inclusive; percent points
        "hp_pct":      {"common": [2, 3], "rare": [3, 4], "epic": [4, 5], "legendary": [5, 6]},
        "atk_pct":     {"common": [2, 3], "rare": [3, 4], "epic": [4, 5], "legendary": [5, 6]},
        "def_pct":     {"common": [2, 3], "rare": [3, 4], "epic": [4, 5], "legendary": [5, 6]},
        "spd_pct":     {"common": [1, 2], "rare": [2, 3], "epic": [3, 3], "legendary": [3, 4]},
        "crit":        {"common": [1, 2], "rare": [2, 3], "epic": [3, 3], "legendary": [3, 4]},
        "crit_dmg":    {"common": [3, 4], "rare": [4, 6], "epic": [6, 7], "legendary": [7, 8]},
        "energy_gain": {"common": [2, 3], "rare": [3, 4], "epic": [4, 5], "legendary": [5, 6]},
    },
    "reforge": {"ore": 40, "lock_extra": 1.0},
    "salvage_ore": {"common": 10, "rare": 25, "epic": 60, "legendary": 150, "enhance_refund": 0.5},
    "inventory_slots": 200,
    "legendary_skill_chance": 0.25,
    # GAP: economy §8.1 says "list in data/gear.json"; only one example exists (GDD §7.1:
    # "a helm whose wearer starts each battle with 30 Energy"). Four starting skills:
    "legendary_skills": {
        "head": [{"id": "dawn_helm", "effects": [dict(type="energy_start", target="self", n=30)]}],
        "body": [{"id": "stone_heart", "effects": [shield(15, "self", source="self.max_hp", trigger="wave_start")]}],
        "arm":  [{"id": "keen_edge", "effects": [pstat("crit_dmg", 15)]},
                 {"id": "swift_hand", "effects": [pstat("energy_gain", 10)]}],
    },
    "sets": {
        "titanbane": {"raid": "raid_1", "myth": "greek", "two_piece": [pstat("atk", 12)],
                      "three_piece": [pstat("ult_damage_vs_boss", 25)], "piece_names": "gear.piece.{slot}"},
        "lion_gate": {"raid": "raid_2", "myth": "mesopotamian", "two_piece": [pstat("hp", 8), pstat("atk", 8), pstat("def", 8)],
                      "three_piece": [energy(20, "self", chance=15, trigger="basic_hit")], "piece_names": "gear.piece.{slot}"},
    },
    "parked_sets": ["jotun_hide", "sun_barque"],
}
